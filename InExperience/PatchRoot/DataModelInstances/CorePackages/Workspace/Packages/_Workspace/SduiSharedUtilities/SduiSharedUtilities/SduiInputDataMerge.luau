-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local FFlagLuaAppEnableSduiHomePage = require(SduiSharedUtilities.Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)

local function isArrayLike(p1): boolean --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	return typeof(p1) == "table" and #p1 > 0
end

local function shallowAssignFromNew(p1, List) --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	for i, Value in List do
		p1[i] = Value
	end
end

local function appendArray(List, List1) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	for _, Value in List1 do
		table.insert(List, Value)
	end
end

local function mergeInto(p2, List1, Callback, List)
	-- upvalues: FFlagLuaAppEnableSduiHomePage (copy), mergeInto (copy), shallowAssignFromNew (copy), appendArray (copy), isArrayLike (copy)
	for i, Value in List1 do
		if typeof(Value) ~= "table" then
			p2[i] = Value
			continue
		end
		table.insert(List, (tostring(i)))
		local CallbackResult = if Callback then Callback(List, Value, p2[i]) else nil
		
		if FFlagLuaAppEnableSduiHomePage and CallbackResult == "preserve" then
			table.remove(List)
		else
			if CallbackResult == "replace" then
				p2[i] = Value
			elseif CallbackResult == "merge" then
				if p2[i] == nil then
					p2[i] = Value
				else
					local v1 = p2[i]
					shallowAssignFromNew(v1, Value)
				end
			elseif CallbackResult == "append" then
				if p2[i] == nil then
					p2[i] = Value
				elseif isArrayLike(Value) then
					local v2 = p2[i]
					appendArray(v2, Value)
				else
					local v3 = p2[i]
					shallowAssignFromNew(v3, Value)
				end
			else
				if p2[i] == nil then
					p2[i] = {}
				end
				if isArrayLike(Value) then
					local v4 = p2[i]
					appendArray(v4, Value)
				else
					mergeInto(p2[i], Value, Callback, List)
				end
			end
			table.remove(List)
		end
	end
end

return {
	merge = function(Tbl, p3, p4)
		-- upvalues: mergeInto (copy)
		local Copy = table.clone(Tbl)
		mergeInto(Copy, p3, p4, {})
		
		return Copy
	end
}