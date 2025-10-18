local Physics = {}

function Physics.rect(x, y, size)
	return { x = x, y = y, w = size, h = size }
end

function Physics.overlaps(a, b)
	return not (a.x + a.w <= b.x or b.x + b.w <= a.x or a.y + a.h <= b.y or b.y + b.h <= a.y)
end

function Physics.outOfBounds(rect, worldW, worldH)
	return rect.x < 0 or rect.y < 0 or rect.x + rect.w > worldW or rect.y + rect.h > worldH
end
return Physics
