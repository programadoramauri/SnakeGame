local System = {}
System.__index = System

function System.new(requiredComponents)
	local self = setmetatable({}, System)
	self.required = requiredComponents or {}
	return self
end

function System:matches(entity)
	for _, compName in ipairs(self.required) do
		if not entity:has(compName) then
			return false
		end
	end
	return true
end

return System
