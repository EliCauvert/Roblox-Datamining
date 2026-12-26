-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ToRectModule = require(script.Parent.toRect)
local ReturnValueModule = require(script.Parent.returnValue)

return function(p1, p2, VerticalAlignment)
	-- upvalues: ToRectModule (copy), ReturnValueModule (copy)
	local RectModule = ToRectModule(p1)
	local RectModule1 = ToRectModule(p2)
	
	if VerticalAlignment == Enum.VerticalAlignment.Top then
		return ReturnValueModule(RectModule.Min.Y == RectModule1.Min.Y, "", "")
	elseif VerticalAlignment == Enum.VerticalAlignment.Center then
		return ReturnValueModule(((RectModule.Min + RectModule.Max) / 2).Y == ((RectModule1.Min + RectModule1.Max) / 2).Y, "", "")
	elseif VerticalAlignment == Enum.VerticalAlignment.Bottom then
		return ReturnValueModule(RectModule.Max.Y == RectModule1.Max.Y, "", "")
	else
		return ReturnValueModule(false, "Invalid VerticalAlignment!")
	end
end