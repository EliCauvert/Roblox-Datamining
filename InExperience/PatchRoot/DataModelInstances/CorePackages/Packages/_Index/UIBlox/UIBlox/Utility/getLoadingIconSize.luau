-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local IconSize = require(script.Parent.Parent.Parent.Foundation).Enums.IconSize

return function(Vector, p1)
	-- upvalues: IconSize (copy)
	if Vector == nil then
		return nil
	end
	local Offset: number = Vector.Y.Offset
	
	if Vector.Y.Scale > 0 and Offset <= 0 then
		return IconSize.Large
	end
	local List = {
		{ IconSize.XSmall, p1.Size.Size_200 },
		{ IconSize.Small, p1.Size.Size_400 },
		{ IconSize.Medium, p1.Size.Size_900 },
		{ IconSize.Large, p1.Size.Size_1200 }
	}
	local ItemEntry = List[1][1]
	local AbsoluteOffset = math.abs(Offset - List[1][2])
	
	for i = 2, #List do
		local AbsoluteOffset1 = math.abs(Offset - List[i][2])
		
		if AbsoluteOffset1 < AbsoluteOffset then
			ItemEntry = List[i][1]
			AbsoluteOffset = AbsoluteOffset1
		end
	end
	return ItemEntry
end