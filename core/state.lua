local State = {}
State.__index = State

function State.new()
	local self = setmetatable({}, State)
	self.current = nil
	return self
end

function State:switch(newState, game)
	if self.current and self.current.exit then
		self.current:exit(game)
	end
	self.current = newState
	if self.current.enter then
		self.current:enter(game)
	end
end

function State:update(game, dt)
	if self.current and self.current.update then
		self.current:update(game, dt)
	end
end

function State:draw(game)
	if self.current and self.current.draw then
		self.current:draw(game)
	end
end

function State:keypressed(game, key)
	if self.current and self.current.keypressed then
		self.current:keypressed(game, key)
	end
end

return State
