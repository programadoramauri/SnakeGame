local Event = { listeners = {} }

function Event.subscribe(eventName, callback)
	if not Event.listeners[eventName] then
		Event.listeners[eventName] = {}
	end
	table.insert(Event.listeners[eventName], callback)
end

function Event.publish(eventName, data)
	print("[EVENT]", eventName, data)
	local list = Event.listeners[eventName]
	if not list then
		return
	end
	for _, callback in ipairs(list) do
		callback(data)
	end
end

function Event.clear(eventName)
	if eventName then
		Event.listeners[eventName] = nil
	else
		Event.listeners = {}
	end
end

Event.on = Event.subscribe
Event.emit = Event.publish
Event.off = Event.clear

return Event
