-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PageLoadConfigModule = require(script.Parent.PageLoadConfig)

function isElementInScreenBounds(Frame: Frame, Vector, A: number): boolean
	-- upvalues: PageLoadConfigModule (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	
	if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
		return false
	else
		local IsXBelow = AbsoluteSize.X * PageLoadConfigModule.SCREEN_BOUNDS.MIN_VISIBILITY_RATIO <= math.max(0, math.min(AbsolutePosition.X + AbsoluteSize.X, Vector.X) - math.max(AbsolutePosition.X, 0))
		local IsYBelow = AbsoluteSize.Y * PageLoadConfigModule.SCREEN_BOUNDS.MIN_VISIBILITY_RATIO <= math.max(0, math.min(AbsolutePosition.Y + AbsoluteSize.Y, Vector.Y) - math.max(AbsolutePosition.Y, A))
		
		return IsXBelow and IsYBelow
	end
end

return isElementInScreenBounds