local Snake = require("entities.snake")
local Food = require("entities.food")

local Playing = {}

function Playing:enter(game)
	game.snake = Snake.new(game.gridWidth, game.gridHeight)
	game.food = Food.new(game.gridWidth, game.gridHeight, game.cellSize)
	game.score = 0
end

function Playing:update(game, dt)
	game.snake:update(dt)

	local head = game.snake.body[1]
	if head.x == game.food.x and head.y == game.food.y then
		game.snake:grow()
		game.food:respawn()
		game.score = game.score + 1
	end

	if not game.snake.alive then
		local GameOver = require("states.gameover")
		game.state:switch(GameOver, game)
	end
end

function Playing:draw(game)
	game.snake:draw()
	game.food:draw()
	love.graphics.setColor(1, 1, 1)
	love.graphics.print("Pontuação: " .. game.score, 10, 10)
end

function Playing:keypressed(game, key)
	game.snake:keypressed(key)
end

return Playing
