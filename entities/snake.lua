local Collision = require("core.collision")

local Snake = {}
Snake.__index = Snake

function Snake.new(gridWidth, gridHeight, eventBus)
	local self = setmetatable({}, Snake)

	self.gridWidth = gridWidth
	self.gridHeight = gridHeight
	self.body = { { x = 10, y = 10 } }
	self.dir = "right"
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

		if newHead.x < 0 or newHead.x >= self.gridWidth or newHead.y < 0 or newHead.y >= self.gridHeight then
			self.alive = false
			if self.event then
				self.event:emit("snake_died")
			end
		end

		local hitSelf = Collision.checklist(newHead, self.body)
		if hitSelf then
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
		love.graphics.rectangle("fill", segment.x * 20, segment.y * 20, 20, 20)
	end
end

function Snake:grow()
	local tail = self.body[#self.body]
	table.insert(self.body, { x = tail.x, y = tail.y })
end

function Snake:checkSelfCollision()
	local head = self.body[1]
	for i = 2, #self.body do
		local segment = self.body[i]
		if head.x == segment.x and head.y == segment.y then
			self.alive = false
			break
		end
	end
end

function Snake:reset()
	self.body = { { x = 10, y = 10 } }
	self.dir = "right"
	self.speed = 10
	self.timer = 0
	self.alive = true
end

return Snake
