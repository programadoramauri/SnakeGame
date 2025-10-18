local Snake = require("snake")
local Food = require("food")

function love.load()
	snake = Snake.new()
	food = Food.new()
end

function love.update(dt)
	snake:update(dt)
	-- snake:checkColision(food)
end

function love.draw()
	snake:draw()
	food:draw()

	love.graphics.setColor(1, 1, 1)
	love.graphics.print("Dir: " .. snake.dir, 10, 10)
	love.graphics.print("x: " .. snake.body[1].x, 10, 30)
	love.graphics.print("y: " .. snake.body[1].y, 10, 50)
end

function love.keypressed(key)
	snake:keypressed(key)
end
