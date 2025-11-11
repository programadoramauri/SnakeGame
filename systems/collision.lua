local System = require("core.ecs.system")
local Physics = require("core.physics")

local CollisionSystem = System.new({ "position", "physics" })

function CollisionSystem:update(game, entities)
	local snake, food

	for _, e in ipairs(entities) do
		if e.id == "snake" then
			snake = e
		end
		if e.id == "food" then
			food = e
		end
	end

	if not snake or not food then
		return
	end

	local head = snake:get("position")
	local sphy = snake:get("physics")
	local segs = snake:get("segments")
	local fpos = food:get("position")
	local frend = food:get("render")

	local cell = sphy.size or frend.size

	local headBox = Physics.rect(head.x * cell, head.y * cell, cell)
	local foodBox = Physics.rect(fpos.x * cell, fpos.y * cell, cell)

	if Physics.outOfBounds(headBox, sphy.worldW, sphy.worldH) then
		if game.event then
			game.event.emit("snake_died")
		end
		return
	end

	if Physics.overlaps(headBox, foodBox) then
		if game.event then
			game.event.emit("food_eaten")
		end
	end

	if segs and #segs.list > 4 then
		for i = 2, #segs.list do
			local part = segs.list[i]
			if part.x == head.x and part.y == head.y then
				if game.event then
					game.event.emit("snake_died")
				end
			end
		end
	end
end

return CollisionSystem
