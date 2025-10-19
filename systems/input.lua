local System = require("core.ecs.system")

local InputSystem = System.new({ "velocity" })

function InputSystem:update(entities)
	for _, e in ipairs(entities) do
		if self:matches(e) and e.id == "snake" then
			local vel = e:get("velocity")

			local prevDx, prevDy = vel.dx, vel.dy

			if love.keyboard.isDown("up") and prevDy == 0 then
				vel.dx, vel.dy = 0, -math.abs(prevDx or vel.speed or 1)
			elseif love.keyboard.isDown("down") and prevDy == 0 then
				vel.dx, vel.dy = 0, math.abs(prevDx or vel.speed or 1)
			elseif love.keyboard.isDown("left") and prevDx == 0 then
				vel.dx, vel.dy = -math.abs(prevDy or vel.speed or 1), 0
			elseif love.keyboard.isDown("right") and prevDx == 0 then
				vel.dx, vel.dy = math.abs(prevDy or vel.speed or 1), 0
			end
		end
	end
end

return InputSystem
