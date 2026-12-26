-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(Frame: Frame, Vector): boolean
	if Frame then
		local AbsolutePosition = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		local Y = AbsolutePosition.Y
		local NewX = AbsolutePosition.X + AbsoluteSize.X
		local NewY = AbsolutePosition.Y + AbsoluteSize.Y
		
		return AbsolutePosition.X <= Vector.X and (Vector.X <= NewX and Y <= Vector.Y) and Vector.Y <= NewY
	else
		return false
	end
end