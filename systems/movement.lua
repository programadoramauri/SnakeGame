local System = require("core.ecs.system")

local MovementSystem = System.new({ "position", "velocity" })

function MovementSystem:update(entities, dt)
	for _, e in ipairs(entities) do
		if self:matches(e) and e.id == "snake" then
			local pos = e:get("position")
			local vel = e:get("velocity")

			vel.timer = (vel.timer or 0) + dt
			local stepTime = vel.stepTime or 0.15

			if vel.timer >= stepTime then
				vel.timer = 0
				pos.x = pos.x + vel.dx
				pos.y = pos.y + vel.dy
				print("Snake moved to:", pos.x, pos.y)
			end
		end
	end
end

return MovementSystem
