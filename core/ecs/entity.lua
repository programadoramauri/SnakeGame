local Entity = {}
Entity.__index = Entity

function Entity.new(id)
	local self = setmetatable({}, Entity)
	self.id = id or tostring(math.random(1000000))
	self.components = {}
	return self
end

function Entity:addComponent(name, data)
	self.components[name] = data
end

function Entity:get(name)
	return self.components[name]
end

function Entity:has(name)
	return self.components[name] ~= nil
end

return Entity
