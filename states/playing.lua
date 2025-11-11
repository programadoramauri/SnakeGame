local Snake = require("entities.snake")
local Food = require("entities.food")
local PhysicsSystem = require("systems.physics")
local RenderSystem = require("systems.render")
local CollisionSystem = require("systems.collision")
local GameOver = require("states.gameover")
local Physics = require("core.physics")
local DebugPanel = require("core.debugpanel")
local InputSystem = require("systems.input")
local BodySystem = require("systems.body")
local HUD = require("ui.hud")
local Toasts = require("ui.panels.toast")
local ScorePanel = require("ui.panels.score")
local PauseBadge = require("ui.panels.pause")
local Event = require("core.event")

local Playing = {}

function Playing:enter(game)
	local cellSize = game.cellSize
	local gw, gh = game.gridWidth, game.gridHeight

	game.hud = HUD
	game.hud.register("score", ScorePanel)
	game.hud.register("toast", Toasts)
	game.hud.register("pause", PauseBadge)

	Event.publish("game:restart")

	game.entities = {
		Snake.create(cellSize, gw, gh),
		Food.create(cellSize, gw, gh),
	}

	game.systems = {
		input = InputSystem,
		body = BodySystem,
		physics = PhysicsSystem,
		render = RenderSystem,
		collision = CollisionSystem,
	}

	game.debug = DebugPanel.new()
	game.score = 0

	game.event.on("food_eaten", function()
		game.score = game.score + 1
		Event.publish("score:add", 10)
		local gridW, gridH = game.gridWidth, game.gridHeight
		for _, e in ipairs(game.entities) do
			if e.id == "snake" then
				local segs = e:get("segments")
				segs.grow = segs.grow + 2
			end
			if e.id == "food" then
				local pos = e:get("position")
				pos.x = math.random(0, gridW - 1)
				pos.y = math.random(0, gridH - 1)
			end
		end
	end)

	game.event.on("snake_died", function()
		Event.publish("game:over")
		love.timer.sleep(0.2)
		game.state:switch(GameOver, game)
	end)
end

function Playing:update(game, dt)
	local entities = game.entities
	game.systems.input:update(entities)
	game.systems.body:update(entities, dt)
	game.systems.physics:update(entities)
	game.systems.collision:update(game, entities)
	game.hud.update(dt)

	if game.debug and game.debug.visible then
		local fps = love.timer.getFPS()
		game.debug:addLine("FPS", fps)
		local snake = entities[1]
		local pos = snake:get("position")
		local vel = snake:get("velocity")
		local food = game.entities[2]
		game.debug:addLine("Posição", string.format("%d, %d", pos.x, pos.y))
		game.debug:addLine("Velocidade", string.format("%d, %d", vel.dx, vel.dy))
		if food then
			local fpos = food:get("position")
			game.debug:addLine("Food Pos", string.format("%d, %d", fpos.x, fpos.y))
		end
	end
end

function Playing:draw(game)
	local entities = game.entities
	game.systems.render:draw(entities)
	if game.debug then
		game.debug:draw()
	end
	if game.hud then
		game.hud.draw()
	end
end

function Playing:keypressed(game, key)
	if key == "f3" then
		Physics.debug = not Physics.debug
		game.debug:toggle()
	else
		if game.systems and game.systems.input and game.systems.input.keypressed then
			game.systems.input:keypressed(game.entities, key)
		end
	end
end

return Playing
