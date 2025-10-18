local Game = require("core.game")

function love.load()
	game = Game.new()
end

function love.update(dt)
	game:update(dt)
end

function love.draw()
	game:draw()
end

function love.keypressed(key)
	game:keypressed(key)
end
