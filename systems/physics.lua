local System = require("core.ecs.system")
local Physics = require("core.physics")

local PhysicsSystem = System.new({ "position", "physics" })

function PhysicsSystem:update(entities)
	for _, e in ipairs(entities) do
		if self:matches(e) then
			local pos = e:get("position")
			local phy = e:get("physics")
			local rect = Physics.rect(pos.x, pos.y, phy.size)
			phy.outOfBounds = Physics.outOfBounds(rect, phy.worldW, phy.worldH)
		end
	end
end

return PhysicsSystem
