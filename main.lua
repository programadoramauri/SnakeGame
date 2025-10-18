local Snake = require("snake")
local Food = require("food")

function love.load()
	love.window.setMode(800, 600)
	cellSize = 20
	gridWidth = love.graphics.getWidth() / cellSize
	gridHeight = love.graphics.getHeight() / cellSize

	snake = Snake.new(gridWidth, gridHeight)
	food = Food.new(gridWidth, gridHeight, cellSize)
end

function love.update(dt)
	if snake.alive then
		snake:update(dt)

		local head = snake.body[1]
		if head.x == food.x and head.y == food.y then
			snake:grow()
			food:respawn()
		end
	end
end

function love.draw()
	snake:draw()
	food:draw()

	love.graphics.setColor(1, 1, 1)
	love.graphics.print("Dir: " .. snake.dir, 10, 10)
	love.graphics.print("x: " .. snake.body[1].x, 10, 30)
	love.graphics.print("y: " .. snake.body[1].y, 10, 50)
	love.graphics.print("Timer: " .. string.format("%.2f", snake.timer), 10, 70)

	if not snake.alive then
		love.graphics.setColor(1, 0, 0)
		love.graphics.print("GAME OVER", 350, 300)
	end
end

function love.keypressed(key)
	if key == "r" then
		snake:reset()
		food:respawn()
	else
		snake:keypressed(key)
	end
end
