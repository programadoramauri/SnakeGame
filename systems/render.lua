local System = require("core.ecs.system")
local Physics = require("core.physics")

local RenderSystem = System.new({ "position", "render" })

function RenderSystem:draw(entities)
	for _, e in ipairs(entities) do
		if self:matches(e) then
			local pos = e:get("position")
			local rend = e:get("render")

			love.graphics.setColor(rend.color)
			love.graphics.rectangle("fill", pos.x * rend.size, pos.y * rend.size, rend.size, rend.size)

			if Physics.debug then
				local rect = Physics.rect(pos.x, pos.y, rend.size)
				Physics.drawRect(rect)
			end
		end
	end
end

return RenderSystem
