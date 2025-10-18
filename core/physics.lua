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

Physics.debug = false

function Physics.drawRect(rect, color)
	if not Physics.debug then
		return
	end
	love.graphics.setColor(color or { 0, 1, 0, 0.4 })
	love.graphics.rectangle("line", rect.x, rect.y, rect.w, rect.h)
end

function Physics.drawRects(list, size, color)
	if not Physics.debug then
		return
	end
	for _, obj in ipairs(list) do
		local rect = Physics.rect(obj.x * size, obj.y * size, size)
		Physics.drawRect(rect, color)
	end
end

return Physics
