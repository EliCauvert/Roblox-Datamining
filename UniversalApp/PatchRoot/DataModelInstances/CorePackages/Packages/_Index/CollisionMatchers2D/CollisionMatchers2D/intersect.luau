-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ToRectModule = require(script.Parent.toRect)
local ReturnValueModule = require(script.Parent.returnValue)

return function(p1, p2)
	-- upvalues: ToRectModule (copy), ReturnValueModule (copy)
	local RectModule = ToRectModule(p1)
	local RectModule1 = ToRectModule(p2)
	
	return ReturnValueModule(math.abs(RectModule.Min.X - RectModule1.Min.X) * 2 < RectModule.Width + RectModule1.Width and math.abs(RectModule.Min.Y - RectModule1.Min.Y) * 2 < RectModule.Height + RectModule1.Height, "Intersects the element", "Does not intersect the element")
end