local System = require("core.ecs.system")

local BodySystem = System.new({ "position", "segments", "velocity" })

function BodySystem:update(entities, dt)
	for _, e in ipairs(entities) do
		if self:matches(e) and e.id == "snake" then
			local segs = e:get("segments")
			local pos = e:get("position")
			local vel = e:get("velocity")

			vel.timer = (vel.timer or 0) + dt
			local stepTime = vel.stepTime or 0.1

			if vel.timer >= stepTime then
				vel.timer = 0

				local newHead = {
					x = pos.x + vel.dx,
					y = pos.y + vel.dy,
				}
				table.insert(segs.list, 1, newHead)

				if segs.grow > 0 then
					segs.grow = segs.grow - 1
				else
					table.remove(segs.list)
				end

				pos.x = newHead.x
				pos.y = newHead.y
			end
		end
	end
end

return BodySystem
