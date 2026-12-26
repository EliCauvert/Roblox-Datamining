-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Radius = require(script.Parent.Parent.Parent.Parent.Foundation).Enums.Radius

return function(p1, p2)
	-- upvalues: Radius (copy)
	if not p2 or p2 == UDim.new(0, 0) then
		return Radius.None
	end
	if p2.Scale >= 0.5 then
		return Radius.Circle
	end
	local BestKey = nil
	local BestabsoluteOffset = math.huge
	
	for i, Value in {
		[Radius.None] = 0,
		[Radius.XSmall] = 2,
		[Radius.Small] = p1.Small,
		[Radius.Medium] = p1.Medium,
		[Radius.Large] = p1.XLarge,
		[Radius.Circle] = p1.Circle
	} do
		local AbsoluteOffset = math.abs(p2.Offset - Value)
		
		if AbsoluteOffset < BestabsoluteOffset then
			BestabsoluteOffset = AbsoluteOffset
			BestKey = i
		end
	end
	return BestKey
end