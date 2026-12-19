local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local GetTypeFunction = require(Parent1.JestGetType).getType
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local Array = LuauPolyfillModule.Array
local InstanceofFunction = LuauPolyfillModule.instanceof
local RobloxInstance = require(Parent1.RobloxShared).RobloxInstance
local InstanceSubset = RobloxInstance.InstanceSubset
local PrintTableEntriesFunction = require(Parent.Collections).printTableEntries
local _ = require(Parent.Types)

local function printInstance(Object1, p1, Text, p2, p3, Callback): string
	-- upvalues: RobloxInstance (copy), Object (copy), Array (copy), GetTypeFunction (copy)
	local v1 = ""
	local Children = Object1:GetChildren()
	table.sort(Children, function(A, B): boolean
		return A.Name < B.Name
	end)
	local ListPropsResult = RobloxInstance.listProps(Object1, { useStyledProperties = p1.useStyledProperties })
	local KeysResult = Object.keys(ListPropsResult)
	
	if not p1.printInstanceDefaults then
		local ListDefaultPropsResult = RobloxInstance.listDefaultProps(Object1.ClassName, p1.useStyledProperties)
		KeysResult = Array.filter(KeysResult, function(p4): boolean
			-- upvalues: ListPropsResult (copy), ListDefaultPropsResult (copy)
			return ListPropsResult[p4] ~= ListDefaultPropsResult[p4]
		end)
	end
	table.sort(KeysResult)
	local Tags = if p1.printInstanceTags then RobloxInstance.getTags(Object1) else {}
	table.sort(Tags)
	local v2 = #KeysResult > 0
	local v3 = #Children > 0
	local v4 = #Tags > 0
	
	if v2 or v3 or v4 then
		local Text1 = v1 .. p1.spacingOuter
		local Text2 = Text .. p1.indent
		
		if v4 then
			Text1 = string.format("%s%s%s: %s", Text1, Text2, "\"Tags\"", (Callback(Tags, p1, Text2, p2, p3)))
			
			if v2 or v3 then
				Text1 ..= "," .. p1.spacingInner
			elseif not p1.min then
				Text1 ..= ","
			end
		end
		for i, value in ipairs(KeysResult) do
			local ListPropsResultEntry = ListPropsResult[value]
			
			if ListPropsResultEntry == Object.None then
				ListPropsResultEntry = nil
			end
			Text1 = string.format("%s%s%s: %s", Text1, Text2, Callback(value, p1, Text2, p2, p3), (Callback(ListPropsResultEntry, p1, Text2, if GetTypeFunction(ListPropsResultEntry) == "Instance" then 1e999 else p2, p3)))
			
			if i ~= #KeysResult or v3 then
				Text1 ..= "," .. p1.spacingInner
			elseif not p1.min then
				Text1 ..= ","
			end
		end
		for i1, child in ipairs(Children) do
			Text1 = string.format("%s%s%s: %s", Text1, Text2, Callback(child.Name, p1, Text2, p2, p3), (Callback(child, p1, Text2, p2, p3)))
			
			if i1 ~= #Children then
				Text1 ..= "," .. p1.spacingInner
			elseif not p1.min then
				Text1 ..= ","
			end
		end
		v1 = Text1 .. p1.spacingOuter .. Text
	end
	return v1
end

return {
	serialize = function(p4, p5, p6, p7: number, p8, p9): string
		-- upvalues: InstanceofFunction (copy), InstanceSubset (copy), PrintTableEntriesFunction (copy), printInstance (copy)
		local v5 = p7 + 1
		
		return if p5.maxDepth <= v5 then string.format("\"%s\" [%s]", p4.Name, p4.ClassName) elseif InstanceofFunction(p4, InstanceSubset) then p4.ClassName .. " {" .. PrintTableEntriesFunction(p4.subset, p5, p6, v5, p8, p9) .. "}" else p4.ClassName .. " {" .. printInstance(p4, p5, p6, v5, p8, p9) .. "}"
	end,
	test = function(p4)
		-- upvalues: GetTypeFunction (copy), InstanceofFunction (copy), InstanceSubset (copy)
		return GetTypeFunction(p4) == "Instance" or InstanceofFunction(p4, InstanceSubset)
	end
}