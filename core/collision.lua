local Collision = {}

function Collision.check(a, b)
	return a.x == b.x and a.y == b.y
end

function Collision.checklist(point, list)
	for i = 2, #list do
		local obj = list[i]
		if point.x == obj.x and point.y == obj.y then
			return true, i
		end
	end
	return false
end

return Collision
