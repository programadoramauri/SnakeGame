local Food = {}
Food.__index = Food

function Food.new(gridWidth, gridHeight, cellSize)
	local self = setmetatable({}, Food)
	self.gridWidth = gridWidth
	self.gridHeight = gridHeight
	self.cellSize = cellSize
	self:respawn()
	return self
end

function Food:draw()
	love.graphics.setColor(1, 0, 0)
	love.graphics.rectangle("fill", self.x * self.cellSize, self.y * self.cellSize, self.cellSize, self.cellSize)
end

function Food:respawn()
	self.x = math.random(0, self.gridWidth - 1)
	self.y = math.random(0, self.gridHeight - 1)
end

return Food
