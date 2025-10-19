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
	local fpos = food:get("position")
	local frend = food:get("render")

	local cell = sphy.size or frend.size

	local headBox = Physics.rect(head.x * cell, head.y * cell, cell)
	if Physics.outOfBounds(headBox, sphy.worldW, sphy.worldH) then
		if game.event then
			game.event:emit("snake_died")
		end
		return
	end

	local foodBox = Physics.rect(fpos.x * cell, fpos.y * cell, cell)
	if Physics.overlaps(headBox, foodBox) then
		if game.event then
			game.event:emit("food_eaten")
		end
	end

	if snake.segments then
		for i = 2, #snake.segments do
			local seg = snake.segments[i]
			if head.x == seg.x and head.y == seg.y then
				game.event:emit("snake_died")
				break
			end
		end
	end
end

return CollisionSystem
