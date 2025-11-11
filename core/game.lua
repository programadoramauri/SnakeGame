local State = require("core.state")
local Menu = require("states.menu")
local Event = require("core.event")

local Game = {}
Game.__index = Game

function Game.new()
	local self = setmetatable({}, Game)
	self.event = Event
	self.state = State.new()

	self.cellSize = 20
	love.window.setMode(800, 600)

	self.gridWidth = love.graphics.getWidth() / self.cellSize
	self.gridHeight = love.graphics.getHeight() / self.cellSize
	self.score = 0
	-- local TestHUD = require("states.test_hud")
	-- game.state:switch(TestHUD, game)

	self.state:switch(Menu, self)
	return self
end

function Game:update(dt)
	self.state:update(self, dt)
end

function Game:draw()
	self.state:draw(self)
end

function Game:keypressed(key)
	self.state:keypressed(self, key)
end

return Game
