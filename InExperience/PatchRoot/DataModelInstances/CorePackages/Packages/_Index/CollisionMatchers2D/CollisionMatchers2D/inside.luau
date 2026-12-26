-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ToRectModule = require(script.Parent.toRect)
local ReturnValueModule = require(script.Parent.returnValue)

local function isPointInside(Vector, p1): boolean --[[ Line: 4 | Recovered 1 call inlined by the compiler ]]
	return p1.Min.X <= Vector.X and (Vector.X <= p1.Max.X and p1.Min.Y <= Vector.Y) and Vector.Y <= p1.Max.Y
end

return function(p1, p2)
	-- upvalues: ToRectModule (copy), ReturnValueModule (copy), isPointInside (copy)
	local RectModule = ToRectModule(p1)
	local RectModule1 = ToRectModule(p2)
	local Min = RectModule.Min
	local IsYBelow: boolean = RectModule1.Min.X <= Min.X and (Min.X <= RectModule1.Max.X and (RectModule1.Min.Y <= Min.Y and Min.Y <= RectModule1.Max.Y))
	
	if IsYBelow then
		local Max = RectModule.Max
		IsYBelow = isPointInside(Max, RectModule1)
	end
	return ReturnValueModule(IsYBelow, "Is inside the element", "Is not inside the element")
end