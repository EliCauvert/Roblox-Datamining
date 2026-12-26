-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Vector, Frame: Frame): boolean
	if Frame then
		local AbsolutePosition = Frame.AbsolutePosition
		local _Rect = Rect.new(AbsolutePosition, AbsolutePosition + Frame.AbsoluteSize)
		
		return _Rect.Min.X <= Vector.X and (_Rect.Min.Y <= Vector.Y and Vector.X <= _Rect.Max.X) and Vector.Y <= _Rect.Max.Y
	else
		return false
	end
end