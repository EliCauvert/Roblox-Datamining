return function(Tbl, p1, p2): Rect
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		return A.position.X < B.position.X
	end)
	local _Rect: Rect? = nil
	
	local function _(p3, p4)
		-- upvalues: _Rect (ref), p2 (copy)
		if _Rect == nil or _Rect.Width < p4 then
			_Rect = Rect.new(p3, 0, p3 + p4, p2)
		end
	end
	
	local X = 0
	local X1 = 0
	
	for _, value in Copy do
		local NewX = X + X1
		local XDelta = value.position.X - NewX
		
		if _Rect == nil or _Rect.Width < XDelta then
			_Rect = Rect.new(NewX, 0, NewX + XDelta, p2)
		end
		X = value.position.X
		X1 = value.size.X
	end
	local NewX = X + X1
	local v1 = p1 - (X + X1)
	
	if _Rect == nil or _Rect.Width < v1 then
		_Rect = Rect.new(NewX, 0, NewX + v1, p2)
	end
	return _Rect
end