-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ToRectModule = require(script.Parent.toRect)
local ReturnValueModule = require(script.Parent.returnValue)

return function(p1, p2, HorizontalAlignment)
	-- upvalues: ToRectModule (copy), ReturnValueModule (copy)
	local RectModule = ToRectModule(p1)
	local RectModule1 = ToRectModule(p2)
	
	if HorizontalAlignment == Enum.HorizontalAlignment.Left then
		return ReturnValueModule(RectModule.Min.X == RectModule1.Min.X, "", "")
	elseif HorizontalAlignment == Enum.HorizontalAlignment.Center then
		return ReturnValueModule(((RectModule.Min + RectModule.Max) / 2).X == ((RectModule1.Min + RectModule1.Max) / 2).X, "", "")
	elseif HorizontalAlignment == Enum.HorizontalAlignment.Right then
		return ReturnValueModule(RectModule.Max.X == RectModule1.Max.X, "", "")
	else
		return ReturnValueModule(false, "Invalid horizontal alignment!")
	end
end