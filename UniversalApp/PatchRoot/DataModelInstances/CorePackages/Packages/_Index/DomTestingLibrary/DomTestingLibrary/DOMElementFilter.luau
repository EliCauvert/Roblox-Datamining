local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local InstanceofFunction = LuauPolyfillModule.instanceof
local GetTypeFunction = require(Parent.JestGetType).getType
local RobloxInstance = require(Parent.RobloxShared).RobloxInstance
local InstanceSubset = RobloxInstance.InstanceSubset

local function printTableEntries(Subset, p1, Text, p2, p3, Callback, p4): string
	-- upvalues: Array (copy), Object (copy)
	local P5 = p4 or ": "
	local v1 = ""
	local SortResult = Array.sort(Object.keys(Subset), if p1.compareKeys == nil or p1.compareKeys == Object.None then function(p5, p6): number
		return if type(p5) .. tostring(p5) < type(p6) .. tostring(p6) then -1 elseif type(p5) .. tostring(p5) == type(p6) .. tostring(p6) then 0 else 1
	end else p1.compareKeys)
	
	if #SortResult > 0 then
		local Text1 = v1 .. p1.spacingOuter
		local Text2 = Text .. p1.indent
		
		for i = 1, #SortResult do
			local SortResultEntry = SortResult[i]
			Text1 ..= Text2 .. Callback(SortResultEntry, p1, Text2, p2, p3) .. P5 .. Callback(Subset[SortResultEntry], p1, Text2, p2, p3)
			
			if i < #SortResult then
				Text1 ..= "," .. p1.spacingInner
			elseif not p1.min then
				Text1 ..= ","
			end
		end
		v1 = Text1 .. p1.spacingOuter .. Text
	end
	return v1
end

local function printInstance(Object1, p5, Text, p6, p7, Callback, p8): string
	-- upvalues: Array (copy), RobloxInstance (copy), Object (copy), GetTypeFunction (copy)
	local v2 = ""
	local FilterResult = Array.filter(Object1:GetChildren(), p8)
	table.sort(FilterResult, function(A, B): boolean
		return A.Name < B.Name
	end)
	RobloxInstance.listProps(Object1)
	local ListPropsResult = RobloxInstance.listProps(Object1)
	local KeysResult = Object.keys(ListPropsResult)
	table.sort(KeysResult)
	local v3 = #FilterResult > 0
	
	if #KeysResult > 0 or v3 then
		local Text1 = v2 .. p5.spacingOuter
		local Text2 = Text .. p5.indent
		
		for i, value in ipairs(KeysResult) do
			local ListPropsResultEntry = ListPropsResult[value]
			
			if ListPropsResultEntry == Object.None then
				ListPropsResultEntry = nil
			end
			Text1 = string.format("%s%s%s: %s", Text1, Text2, Callback(value, p5, Text2, p6, p7), (Callback(ListPropsResultEntry, p5, Text2, if GetTypeFunction(ListPropsResultEntry) == "Instance" then 1e999 else p6, p7)))
			
			if i ~= #KeysResult or v3 then
				Text1 ..= "," .. p5.spacingInner
			elseif not p5.min then
				Text1 ..= ","
			end
		end
		for i1, value1 in ipairs(FilterResult) do
			Text1 = string.format("%s%s%s: %s", Text1, Text2, Callback(value1.Name, p5, Text2, p6, p7), (Callback(value1, p5, Text2, p6, p7)))
			
			if i1 ~= #FilterResult then
				Text1 ..= "," .. p5.spacingInner
			elseif not p5.min then
				Text1 ..= ","
			end
		end
		v2 = Text1 .. p5.spacingOuter .. Text
	end
	return v2
end

local function _(p9)
	-- upvalues: InstanceofFunction (copy), InstanceSubset (copy), printTableEntries (copy), printInstance (copy)
	return function(p10, p11, p12, p13: number, p14, p15): string
		-- upvalues: InstanceofFunction (upval), InstanceSubset (upval), printTableEntries (upval), printInstance (upval), p9 (copy)
		local v4 = p13 + 1
		
		return if p11.maxDepth <= v4 then string.format("\"%s\" [%s]", p10.Name, p10.ClassName) elseif InstanceofFunction(p10, InstanceSubset) then p10.ClassName .. " {" .. printTableEntries(p10.subset, p11, p12, v4, p14, p15) .. "}" else p10.ClassName .. " {" .. printInstance(p10, p11, p12, v4, p14, p15, p9) .. "}"
	end
end

local function test(p9)
	-- upvalues: GetTypeFunction (copy), InstanceofFunction (copy), InstanceSubset (copy)
	return GetTypeFunction(p9) == "Instance" or InstanceofFunction(p9, InstanceSubset)
end

return {
	default = function(p9)
		-- upvalues: test (copy), InstanceofFunction (copy), InstanceSubset (copy), printTableEntries (copy), printInstance (copy)
		return {
			test = test,
			serialize = function(p10, p11, p12, p13: number, p14, p15): string
				-- upvalues: InstanceofFunction (upval), InstanceSubset (upval), printTableEntries (upval), printInstance (upval), p9 (copy)
				local v4 = p13 + 1
				
				return if p11.maxDepth <= v4 then string.format("\"%s\" [%s]", p10.Name, p10.ClassName) elseif InstanceofFunction(p10, InstanceSubset) then p10.ClassName .. " {" .. printTableEntries(p10.subset, p11, p12, v4, p14, p15) .. "}" else p10.ClassName .. " {" .. printInstance(p10, p11, p12, v4, p14, p15, p9) .. "}"
			end
		}
	end
}