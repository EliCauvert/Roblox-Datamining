-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local LuauPolyfillModule = require(script:FindFirstAncestor("GraphQLServer").Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local Array = LuauPolyfillModule.Array

local function isObject(p1): boolean --[[ Line: 9 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Array (copy)
	return typeof(p1) == "table" and not (Array.isArray(p1) and #p1 > 0)
end

local function mergeDeep(Entry, p1)
	-- upvalues: Array (copy), Object (copy), mergeDeep (copy), isObject (copy)
	local Entry1 = Entry[1] or {}
	local T = {}
	
	for _, Value in Entry do
		if isObject(Entry1) and isObject(Value) then
			for i, Value1 in Value do
				if type(Value1) ~= "table" then
					Object.assign(T, { [i] = Value1 })
					continue
				end
				if T[i] == nil then
					Object.assign(T, { [i] = Value1 })
				else
					T[i] = mergeDeep({ T[i], Value1 }, p1)
				end
			end
		end
	end
	return T
end

return mergeDeep