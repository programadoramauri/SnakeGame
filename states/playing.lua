local Snake = require("entities.snake")
local Food = require("entities.food")
local GameOver = require("states.gameover")
local Collision = require("core.collision")

local Playing = {}

function Playing:enter(game)
	game.snake = Snake.new(game.gridWidth, game.gridHeight, game.event)
	game.food = Food.new(game.gridWidth, game.gridHeight, game.cellSize)
	game.score = 0

	game.event:on("food_eaten", function()
		game.score = game.score + 1
		game.food:respawn()
	end)

	game.event:on("snake_died", function()
		game.state:switch(GameOver, game)
	end)
end

function Playing:update(game, dt)
	game.snake:update(dt)

	local head = game.snake.body[1]
	if Collision.check(head, game.food) then
		game.snake:grow()
		game.event:emit("food_eaten")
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
