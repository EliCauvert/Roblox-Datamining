-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local ColorScopeKeepPrefixModule = require(script.Parent.colorScopeKeepPrefix)
local _ = require(script:FindFirstAncestor("Foundation").Providers.Style.Tokens)
local _ = require(script.Parent.Rules.Types)

local function pascalToKebab(Text: string): string
	local Replaced = string.gsub(Text:gsub("_", "-"), "(%u)", function(Match: string): string
		return "-" .. Match:lower()
	end)
	
	if Replaced:sub(1, 1) == "-" then
		Replaced = Replaced:sub(2, #Replaced)
	end
	return Replaced
end

return function(p1)
	-- upvalues: pascalToKebab (copy), ColorScopeKeepPrefixModule (copy)
	local Colors = {}
	local Variants = {}
	local List = {}
	local Gaps = {}
	local List1 = {}
	local List2 = {}
	local Typography = {}
	local List3 = {}
	local List4 = {}
	local Gutters = {}
	local Data = {
		colors = Colors,
		variants = Variants,
		strokes = List,
		gaps = Gaps,
		radii = List1,
		sizes = List2,
		typography = Typography,
		paddings = List3,
		margins = List4,
		gutters = Gutters
	}
	
	if p1 == nil or next(p1) == nil then
		return Data
	end
	for i1, Value1 in pairs(p1.Color) do
		if Value1.Background then
			Variants[pascalToKebab(i1)] = Value1
			continue
		end
		Colors[i1] = {}
		
		for i2, Value2 in Value1 do
			Colors[i1][pascalToKebab(if ColorScopeKeepPrefixModule[i1] then i1 .. i2 else i2)] = Value2
		end
	end
	for i3, Value3 in pairs(p1.Inverse) do
		if i3 == "Content" then
			for i4, Value4 in Value3 do
				Colors[i3][`inverse-{pascalToKebab(if ColorScopeKeepPrefixModule[i3] then i3 .. i4 else i4)}`] = Value4
			end
		end
	end
	for i5, Size in pairs(p1.Stroke) do
		table.insert(List, { name = pascalToKebab(i5), size = Size })
	end
	table.insert(List, { name = "none", size = 0 })
	table.sort(List, function(A, B): boolean
		return A.size < B.size
	end)
	
	for i6, Value5 in pairs(p1.Gap) do
		table.insert(Gaps, { name = string.lower(i6), size = UDim.new(0, Value5) })
	end
	table.sort(Gaps, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	for i8, Value7 in pairs(p1.Radius) do
		table.insert(List1, { name = string.lower(i8), size = UDim.new(0, Value7) })
	end
	table.sort(List1, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	for i9, Value8 in pairs(p1.Size) do
		table.insert(List2, {
			name = pascalToKebab(string.split(i9, "_")[2]),
			size = UDim.new(0, Value8)
		})
	end
	table.insert(List2, { name = "full", size = UDim.new(1, 0) })
	table.sort(List2, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	for i7, Value6 in pairs(p1.Typography) do
		Typography[pascalToKebab(i7)] = {
			Font = Value6.Font,
			TextSize = Value6.FontSize,
			LineHeight = Value6.LineHeight
		}
	end
	for i11, Value10 in pairs(p1.Padding) do
		table.insert(List3, { name = string.lower(i11), size = UDim.new(0, Value10) })
	end
	table.sort(List3, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	for i10, Value9 in pairs(p1.Margin) do
		table.insert(List4, { name = string.lower(i10), size = UDim.new(0, Value9) })
	end
	table.sort(List4, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	for i, Value in pairs(p1.Gutter) do
		table.insert(Gutters, { name = string.lower(i), size = UDim.new(0, Value) })
	end
	table.sort(Gutters, function(A, B): boolean
		return A.size.Offset < B.size.Offset
	end)
	
	return Data
end