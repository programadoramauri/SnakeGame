local Event = {}
Event.__index = Event

function Event.new()
	local self = setmetatable({}, Event)
	self.listeners = {}
	return self
end

function Event:on(eventName, callback)
	if not self.listeners[eventName] then
		self.listeners[eventName] = {}
	end
	table.insert(self.listeners[eventName], callback)
end

function Event:emit(eventName, data)
	local eventListeners = self.listeners[eventName]
	if not eventListeners then
		return
	end
	for _, callback in ipairs(eventListeners) do
		callback(data)
	end
end

return Event
