local Snake = require("entities.snake")
local Food = require("entities.food")
local GameOver = require("states.gameover")
local Physics = require("core.physics")
local DebugPanel = require("core.debugpanel")

local Playing = {}

function Playing:enter(game)
	game.snake = Snake.new(game.gridWidth, game.gridHeight, game.event, game.cellSize)
	game.food = Food.new(game.gridWidth, game.gridHeight, game.cellSize)
	game.debug = DebugPanel.new()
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

	game.debug:addLine("FPS", love.timer.getFPS())
	game.debug:addLine("Posição da cabeça", string.format("%d, %d", head.x, head.y))
	game.debug:addLine("Direção", game.snake.dir)
	game.debug:addLine("Segmentos", #game.snake.body)
	game.debug:addLine("Pontuação", game.score)
	game.debug:addLine("Physics Debug", tostring(Physics.debug))

	local headBox = Physics.rect(head.x * game.cellSize, head.y * game.cellSize, game.cellSize)
	local foodBox = Physics.rect(game.food.x * game.cellSize, game.food.y * game.cellSize, game.cellSize)

	if Physics.overlaps(headBox, foodBox) then
		game.snake:grow()
		game.event:emit("food_eaten")
	end
end

function Playing:draw(game)
	game.snake:draw()
	game.food:draw()
	love.graphics.setColor(1, 1, 1)
	love.graphics.print("Pontuação: " .. game.score, 10, 10)
	game.debug:draw()
end

function Playing:keypressed(game, key)
	if key == "f3" then
		local Physics = require("core.physics")
		Physics.debug = not Physics.debug
		game.debug:toggle()
	else
		game.snake:keypressed(key)
	end
end

return Playing
