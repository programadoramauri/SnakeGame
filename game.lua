local Snake = require("snake")
local Food = require("food")

local Game = {}
Game.__index = Game

function Game.new()
	local self = setmetatable({}, Game)

	self.cellSize = 20
	love.window.setMode(800, 600)

	self.gridWidth = love.graphics.getWidth() / self.cellSize
	self.gridHeight = love.graphics.getHeight() / self.cellSize

	self.snake = Snake.new(self.gridWidth, self.gridHeight)
	self.food = Food.new(self.gridWidth, self.gridHeight, self.cellSize)

	self.state = "playing"
	self.score = 0

	return self
end

function Game:update(dt)
	if self.state == "playing" then
		self.snake:update(dt)

		local head = self.snake.body[1]
		if head.x == self.food.x and head.y == self.food.y then
			self.snake:grow()
			self.food:respawn()
			self.score = self.score + 1
		end

		if not self.snake.alive then
			self.state = "gameover"
		end
	end
end

function Game:draw()
	self.snake:draw()
	self.food:draw()

	love.graphics.setColor(1, 1, 1)
	love.graphics.print("Pontuação: " .. self.score, 10, 10)

	if self.state == "gameover" then
		love.graphics.setColor(1, 0, 0)
		love.graphics.print("GAME OVER - pressione R para reiniciar", 250, 300)
	end
end

function Game:keypressed(key)
	if self.state == "gameover" and key == "r" then
		self.snake:reset()
		self.food:respawn()
		self.score = 0
		self.state = "playing"
	elseif self.state == "playing" then
		self.snake:keypressed(key)
	end
end

return Game
