local function _(p1, p2, p3): boolean
	return if p3 == "inclusive" then p1 <= p2 else p1 < p2
end

local function intersect(p1, p2, p3)
	local MaxResult = p1.min:Max(p2.min)
	local MinResult = p1.max:Min(p2.max)
	local X = MaxResult.X
	local X1 = MinResult.X
	
	if if p3 == "inclusive" then X <= X1 else X < X1 then
		local Y = MaxResult.Y
		local Y1 = MinResult.Y
		
		if if p3 == "inclusive" then Y <= Y1 else Y < Y1 then
			return { min = MaxResult, max = MinResult }
		end
	end
	return nil
end

return table.freeze({
	EMPTY = table.freeze({ min = Vector2.zero, max = Vector2.zero }),
	intersect = intersect,
	intersects = function(p1, p2, p3): boolean
		-- upvalues: intersect (copy)
		return intersect(p1, p2, p3) ~= nil
	end,
	contains = function(p1, p2, p3): boolean
		return if p3 == "inclusive" then p1.min.X <= p2.min.X and (p1.min.Y <= p2.min.Y and p2.max.X <= p1.max.X) and p2.max.Y <= p1.max.Y else p1.min.X < p2.min.X and (p1.min.Y < p2.min.Y and p2.max.X < p1.max.X) and p2.max.Y < p1.max.Y
	end,
	fromPositionSize = function(Min, p1)
		return { min = Min, max = Min + p1 }
	end,
	fromRect = function(Vector)
		return {
			min = Vector2.new(Vector.x, Vector.y),
			max = Vector2.new(Vector.x + Vector.width, Vector.y + Vector.height)
		}
	end,
	toRect = function(p1)
		return {
			x = p1.min.X,
			y = p1.min.Y,
			width = p1.max.X - p1.min.X,
			height = p1.max.Y - p1.min.Y
		}
	end,
	equals = function(p1, p2): boolean
		return p1.min == p2.min and p1.max == p2.max
	end
})