-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Frames = {}

return {
	register = function(Key)
		-- upvalues: Frames (copy)
		Frames[Key] = true
		
		return function()
			-- upvalues: Frames (upval), Key (copy)
			Frames[Key] = nil
		end
	end,
	isBlocked = function(Vector): boolean
		-- upvalues: Frames (copy)
		for Frame in Frames do
			local AbsolutePosition = Frame.AbsolutePosition
			local AbsoluteSize = Frame.AbsoluteSize
			
			if AbsolutePosition.X <= Vector.X and Vector.X <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y <= Vector.Y and Vector.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
				return true
			end
		end
		return false
	end
}