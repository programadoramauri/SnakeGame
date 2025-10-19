local DebugPanel = {}
DebugPanel.__index = DebugPanel

function DebugPanel.new()
	local self = setmetatable({}, DebugPanel)
	self.visible = false
	self.lines = {}
	self.font = love.graphics.newFont(12)
	return self
end

function DebugPanel:toggle()
	self.visible = not self.visible
end

function DebugPanel:addLine(label, value)
	table.insert(self.lines, { label = label, value = value })
end

function DebugPanel:draw()
	if not self.visible then
		return
	end
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.setFont(self.font)
	local x, y = 10, 10
	for _, line in ipairs(self.lines) do
		love.graphics.print(line.label .. ": " .. tostring(line.value), x, y)
		y = y + 18
	end
	self.lines = {}
end

return DebugPanel
