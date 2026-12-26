-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Frame: Frame, p1): boolean
	local MaxDelta = p1.max - p1.min
	
	if MaxDelta.X <= 0 or MaxDelta.Y <= 0 then
		return false
	else
		local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize / 2
		local IsYBelow: boolean = p1.min.Y < NewAbsolutePosition.Y and NewAbsolutePosition.Y < p1.max.Y
		
		return p1.min.X < NewAbsolutePosition.X and NewAbsolutePosition.X < p1.max.X and IsYBelow
	end
end