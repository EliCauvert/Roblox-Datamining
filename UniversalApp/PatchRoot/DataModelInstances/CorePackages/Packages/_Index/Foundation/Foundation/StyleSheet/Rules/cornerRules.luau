-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CornerPropertyModule = require(script:FindFirstAncestor("Foundation").Enums.CornerProperty)
local _ = require(script.Parent.Types)
local _UDim = UDim.new(0, 0)
local List = {
	CornerPropertyModule.TopLeft,
	CornerPropertyModule.TopRight,
	CornerPropertyModule.BottomRight,
	CornerPropertyModule.BottomLeft
}
local Map = {
	["top-left"] = CornerPropertyModule.TopLeft,
	["top-right"] = CornerPropertyModule.TopRight,
	["bottom-right"] = CornerPropertyModule.BottomRight,
	["bottom-left"] = CornerPropertyModule.BottomLeft
}
local Data = {
	top = {
		CornerPropertyModule.TopLeft,
		CornerPropertyModule.TopRight
	},
	bottom = {
		CornerPropertyModule.BottomLeft,
		CornerPropertyModule.BottomRight
	},
	left = {
		CornerPropertyModule.TopLeft,
		CornerPropertyModule.BottomLeft
	},
	right = {
		CornerPropertyModule.TopRight,
		CornerPropertyModule.BottomRight
	}
}

local function cornerProperties(CornerValue, List) --[[ Line: 44 | Recovered 6 calls inlined by the compiler ]]
	local T = {}
	
	for _, Value in List do
		T[Value] = CornerValue
	end
	return T
end

local function zeroedBaseline(Tag)
	-- upvalues: _UDim (copy), List (copy), cornerProperties (copy)
	local Data = { pseudo = "UICorner", priority = 0, tag = Tag }
	Data.properties = cornerProperties(_UDim, List)
	
	return Data
end

return function(List1, Callback)
	-- upvalues: List (copy), Data (copy), _UDim (copy), Map (copy), cornerProperties (copy)
	local List2 = {}
	
	for _, Value in List1 do
		local CallbackResult = Callback(Value)
		local CornerValue = CallbackResult.cornerValue
		local Attributes = CallbackResult.attributes
		local Data1 = {
			pseudo = "UICorner",
			priority = 1,
			tag = `radius-{Value.name}`
		}
		Data1.properties = cornerProperties(CornerValue, List)
		Data1.attributes = Attributes
		table.insert(List2, Data1)
		
		for i, Entry in Data do
			local RadiusName: string = `radius-{i}-{Value.name}`
			local Data2 = { pseudo = "UICorner", priority = 2, tag = RadiusName }
			Data2.properties = cornerProperties(CornerValue, Entry)
			Data2.attributes = Attributes
			local Children = {}
			local Data3 = { pseudo = "UICorner", priority = 0, tag = RadiusName }
			Data3.properties = cornerProperties(_UDim, List)
			Children[1] = Data3
			Data2.children = Children
			table.insert(List2, Data2)
		end
		for i1, Value1 in Map do
			local RadiusName: string = `radius-{i1}-{Value.name}`
			local Data4 = { pseudo = "UICorner", priority = 3, tag = RadiusName }
			Data4.properties = cornerProperties(CornerValue, { Value1 })
			Data4.attributes = Attributes
			local Children = {}
			local Data5 = { pseudo = "UICorner", priority = 0, tag = RadiusName }
			Data5.properties = cornerProperties(_UDim, List)
			Children[1] = Data5
			Data4.children = Children
			table.insert(List2, Data4)
		end
	end
	return List2
end