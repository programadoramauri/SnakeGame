local Food = {}
Food.__index = Food

function Food.new()
	local self = setmetatable({}, Food)
	self.x = 15
	self.y = 10
	return self
end

function Food:draw()
	love.graphics.setColor(1, 0, 0)
	love.graphics.rectangle("fill", self.x * 20, self.y * 20, 20, 20)
end

return Food
