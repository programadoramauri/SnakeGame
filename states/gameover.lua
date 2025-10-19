local GameOver = {}

function GameOver:enter(game)
	game.overTimer = 0
end

function GameOver:update(game, dt)
	game.overTimer = game.overTimer + dt
end

function GameOver:draw(game)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.printf("GAME OVER", 0, love.graphics.getHeight() / 2 - 40, love.graphics.getWidth(), "center")
	love.graphics.printf("Press ENTER to Restart", 0, love.graphics.getHeight() / 2, love.graphics.getWidth(), "center")
end

function GameOver:keypressed(game, key)
	if key == "return" or key == "enter" then
		local Playing = require("states.playing")
		game.state:switch(Playing, game)
	end
end

return GameOver
