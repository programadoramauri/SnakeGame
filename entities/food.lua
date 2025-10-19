local Physics = require("core.physics")
local Entity = require("core.ecs.entity")
local Food = {}
Food.__index = Food

function Food.create(cellSize, gridWidth, gridHeight)
	local e = Entity.new("food")
	e:addComponent("position", {
		x = math.random(0, gridWidth - 1),
		y = math.random(0, gridHeight - 1),
	})
	e:addComponent("render", { color = { 1, 0, 0 }, size = cellSize })
	e:addComponent("physics", {
		size = cellSize,
		worldW = gridWidth * cellSize,
		worldH = gridHeight * cellSize,
	})
	return e
end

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
	Physics.drawRect(Physics.rect(self.x * self.cellSize, self.y * self.cellSize, self.cellSize), { 0, 1, 0, 0.4 })
end

function Food:respawn()
	self.x = math.random(0, self.gridWidth - 1)
	self.y = math.random(0, self.gridHeight - 1)
end

return Food
