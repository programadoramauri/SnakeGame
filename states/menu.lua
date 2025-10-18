local Menu = {}

function Menu:enter(game)
	game.title = "SNAKE GAME"
end

function Menu:draw(game)
	love.graphics.setColor(1, 1, 1)
	love.graphics.printf(game.title, 0, 200, love.graphics.getWidth(), "center")
	love.graphics.printf("Pressione ENTER para começar", 0, 300, love.graphics.getWidth(), "center")
end

function Menu:keypressed(game, key)
	if key == "return" then
		local Playing = require("states.playing")
		game.state:switch(Playing, game)
	elseif key == "escape" then
		love.event.quit()
	end
end

return Menu
