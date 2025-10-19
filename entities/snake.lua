local Collision = require("core.collision")
local Physics = require("core.physics")
local Entity = require("core.ecs.entity")

local Snake = {}
Snake.__index = Snake

function Snake.create(cellSize, gridWidth, gridHeight)
	local e = Entity.new("snake")

	e:addComponent("position", { x = 10, y = 10 })
	e:addComponent("velocity", { dx = 1, dy = 0, stepTime = 0.15, timer = 0 })
	e:addComponent("render", { color = { 1, 1, 1 }, size = cellSize })
	e:addComponent("physics", {
		size = cellSize,
		worldW = gridWidth * cellSize,
		worldH = gridHeight * cellSize,
	})
	e:addComponent("segments", {
		list = { { x = 10, y = 10 } },
		grow = 0,
	})

	return e
end

function Snake.new(gridWidth, gridHeight, eventBus, cellSize)
	local self = setmetatable({}, Snake)

	self.gridWidth = gridWidth
	self.gridHeight = gridHeight
	self.body = { { x = 10, y = 10 } }
	self.dir = "right"
	self.cellSize = cellSize or 20
	self.speed = 10
	self.timer = 0
	self.alive = true
	self.event = eventBus

	return self
end

function Snake:update(dt)
	self.timer = self.timer + dt

	if self.timer >= 1 / self.speed then
		self.timer = 0

		local head = self.body[1]
		local newHead = { x = head.x, y = head.y }

		if self.dir == "up" then
			newHead.y = newHead.y - 1
		elseif self.dir == "down" then
			newHead.y = newHead.y + 1
		elseif self.dir == "left" then
			newHead.x = newHead.x - 1
		elseif self.dir == "right" then
			newHead.x = newHead.x + 1
		end

		table.insert(self.body, 1, newHead)

		local headBox = Physics.rect(newHead.x * self.cellSize, newHead.y * self.cellSize, self.cellSize)

		if self:checkSelfCollision() then
			self.alive = false
			if self.event then
				self.event:emit("snake_died")
			end
		end

		if Physics.outOfBounds(headBox, self.gridWidth * self.cellSize, self.gridHeight * self.cellSize) then
			self.alive = false
			if self.event then
				self.event:emit("snake_died")
			end
		end

		if self.alive then
			table.remove(self.body)
		end
	end
end

function Snake:keypressed(key)
	if key == "up" and self.dir ~= "down" then
		self.dir = "up"
	elseif key == "down" and self.dir ~= "up" then
		self.dir = "down"
	elseif key == "left" and self.dir ~= "right" then
		self.dir = "left"
	elseif key == "right" and self.dir ~= "left" then
		self.dir = "right"
	end
end

function Snake:draw()
	for _, segment in ipairs(self.body) do
		love.graphics.rectangle(
			"fill",
			segment.x * self.cellSize,
			segment.y * self.cellSize,
			self.cellSize,
			self.cellSize
		)
	end
	for _, seg in ipairs(self.body) do
		love.graphics.rectangle("line", seg.x * self.cellSize, seg.y * self.cellSize, self.cellSize, self.cellSize)
	end

	Physics.drawRects(self.body, self.cellSize, { 1, 0, 0, 0.3 })
	love.graphics.setColor(1, 1, 1)
	if Physics.debug then
		local head = self.body[1]
		local cx = head.x * self.cellSize + self.cellSize / 2
		local cy = head.y * self.cellSize + self.cellSize / 2
		local dx, dy = 0, 0
		if self.dir == "up" then
			dy = -1
		end
		if self.dir == "down" then
			dy = 1
		end
		if self.dir == "left" then
			dx = -1
		end
		if self.dir == "right" then
			dx = 1
		end
		love.graphics.setColor(0, 1, 1)
		love.graphics.line(cx, cy, cx + dx * 20, cy + dy * 20)
	end
end

function Snake:grow()
	local tail = self.body[#self.body]
	table.insert(self.body, { x = tail.x, y = tail.y })
end

function Snake:checkSelfCollision()
	if #self.body < 4 then
		return false
	end

	local head = self.body[1]
	local headBox = Physics.rect(head.x * self.cellSize, head.y * self.cellSize, self.cellSize)

	for i = 2, #self.body do
		local seg = self.body[i]
		local segBox = Physics.rect(seg.x * self.cellSize, seg.y * self.cellSize, self.cellSize)
		if Physics.overlaps(headBox, segBox) then
			return true
		end
	end

	return false
end

function Snake:reset()
	self.body = { { x = 10, y = 10 } }
	self.dir = "right"
	self.speed = 10
	self.timer = 0
	self.alive = true
end

return Snake
