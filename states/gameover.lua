local GameOver = {}

function GameOver:enter(game)
	game.finalScore = game.score
end

function GameOver:draw(game)
	love.graphics.setColor(1, 0, 0)
	love.graphics.printf("GAME OVER", 0, 200, love.graphics.getWidth(), "center")
	love.graphics.setColor(1, 1, 1)
	love.graphics.printf("Pontuação final: " .. game.finalScore, 0, 260, love.graphics.getWidth(), "center")
	love.graphics.printf("Pressione R para reiniciar ou M para menu", 0, 320, love.graphics.getWidth(), "center")
end

function GameOver:keypressed(game, key)
	if key == "r" then
		local Playing = require("states.playing")
		game.state:switch(Playing, game)
	elseif key == "m" then
		local Menu = require("states.menu")
		game.state:switch(Menu, game)
	end
end

return GameOver
