local Parent = script.Parent.Parent
local GetTypeFunction = require(Parent.JestGetType).getType
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ToJSBooleanFunction = LuauPolyfillModule.Boolean.toJSBoolean
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object

local function hasKey(p1, p2): boolean
	return rawget(p1, p2) ~= nil
end

local function hasDefinedKey(p1, p2): boolean
	return rawget(p1, p2) ~= nil
end

local function keys(List, _)
	local List1 = {}
	
	for i in pairs(List) do
		if List[i] ~= nil then
			table.insert(List1, i)
		end
	end
	return List1
end

local function isAsymmetric(p1): boolean
	-- upvalues: ToJSBooleanFunction (copy), GetTypeFunction (copy)
	if ToJSBooleanFunction(p1) and typeof(p1) == "table" then
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy)
			return p1.asymmetricMatch
		end)
		
		if Success and GetTypeFunction(Result) == "function" then
			return true
		end
	end
	return false
end

local function _(p1, p2)
	-- upvalues: isAsymmetric (copy)
	local IsAsymmetric = isAsymmetric(p1)
	local IsAsymmetric1 = isAsymmetric(p2)
	
	return if IsAsymmetric and IsAsymmetric1 then nil elseif IsAsymmetric then p1:asymmetricMatch(p2) elseif IsAsymmetric1 then p2:asymmetricMatch(p1) else nil
end

local function eq(p1, p2, List, List1, List2, p3)
	-- upvalues: isAsymmetric (copy), Object (copy), GetTypeFunction (copy), Array (copy), keys (copy), eq (copy)
	local v1 = true
	local IsAsymmetric = isAsymmetric(p1)
	local IsAsymmetric1 = isAsymmetric(p2)
	local AsymmetricMatchResult = if IsAsymmetric and IsAsymmetric1 then nil elseif IsAsymmetric then p1:asymmetricMatch(p2) elseif IsAsymmetric1 then p2:asymmetricMatch(p1) else nil
	
	if AsymmetricMatchResult ~= nil then
		return AsymmetricMatchResult
	end
	local v2 = nil
	for _, value in ipairs(List2) do
		v2 = value(p1, p2)
		
		if v2 ~= nil then
			return v2
		end
	end
	if Object.is(p1, p2) then
		return true
	end
	local Type = GetTypeFunction(p1)
	
	if Type ~= GetTypeFunction(p2) then
		return false
	end
	if Array.isArray(p1) ~= Array.isArray(p2) then
		return false
	end
	if Type == "boolean" or Type == "string" or Type == "number" or Type == "userdata" then
		return Object.is(p1, p2)
	end
	if Type == "DateTime" then
		return p1 == p2
	end
	if Type == "regexp" then
		return tostring(p1) == tostring(p2)
	end
	if typeof(p1) ~= "table" or typeof(p2) ~= "table" then
		return false
	end
	local CountList = #List
	while CountList > 0 do
		if List[CountList] == p1 then
			return List1[CountList] == p2
		end
		if List1[CountList] == p2 then
			return false
		end
		CountList -= 1
	end
	table.insert(List, p1)
	table.insert(List1, p2)
	
	if Array.isArray(p1) and #p1 ~= #p2 then
		return false
	end
	local KeysResult = keys(p1, p3)
	local CountKeysResult = #KeysResult
	
	if #keys(p2, p3) ~= CountKeysResult then
		return false
	end
	while CountKeysResult > 0 do
		local KeysResultEntry = KeysResult[CountKeysResult]
		v1 = rawget(p2, KeysResultEntry) ~= nil and eq(p1[KeysResultEntry], p2[KeysResultEntry], List, List1, List2, p3)
		
		if not v1 then
			return false
		end
		CountKeysResult -= 1
	end
	table.remove(List)
	table.remove(List1)
	
	return v1
end

local function equals(Key, p4, p5, p6)
	-- upvalues: eq (copy), hasKey (copy), hasDefinedKey (copy)
	return eq(Key, p4, {}, {}, p5 or {}, (p6 or false) and hasKey or hasDefinedKey)
end

local _ = function(p4): boolean
	-- upvalues: GetTypeFunction (copy)
	return p4 ~= nil and GetTypeFunction(p4) == "table"
end

local function iterableEquality(p4, p5, p6, p7): boolean?
	-- upvalues: GetTypeFunction (copy), iterableEquality (copy), equals (copy)
	local List = p6 or {}
	local List1 = p7 or {}
	
	if GetTypeFunction(p4) ~= "set" or GetTypeFunction(p5) ~= "set" then
		return nil
	end
	local CountList = #List
	while CountList > 0 do
		if List[CountList] == p4 then
			return List1[CountList] == p5
		end
		CountList -= 1
	end
	table.insert(List, p4)
	table.insert(List1, p5)
	
	local function iterableEqualityWithStack(p8, p9)
		-- upvalues: iterableEquality (upval), List (copy), List1 (copy)
		return iterableEquality(p8, p9, { unpack(List) }, { unpack(List1) })
	end
	
	if p4.size ~= nil then
		if p4.size ~= p5.size then
			return false
		end
		if GetTypeFunction(p4) == "set" then
			local Flag = true
			
			for _, value in p4:ipairs() do
				if not p5:has(value) then
					local Enabled = false
					
					for _, value1 in p5:ipairs() do
						if equals(value, value1, { iterableEqualityWithStack }) == true then
							Enabled = true
						end
					end
					if Enabled == false then
						Flag = false
						break
					end
				end
			end
			table.remove(List)
			table.remove(List1)
			
			return Flag
		end
	end
	return nil
end

local function subsetEquality(p8, p9)
	-- upvalues: GetTypeFunction (copy), Array (copy), Object (copy), equals (copy), iterableEquality (copy), ToJSBooleanFunction (copy)
	local function subsetEqualityWithContext(p10)
		-- upvalues: GetTypeFunction (upval), Array (upval), Object (upval), equals (upval), iterableEquality (upval), ToJSBooleanFunction (upval), subsetEqualityWithContext (copy)
		local P31 = p10 or {}
		
		return function(p11, p12)
			-- upvalues: GetTypeFunction (upval), Array (upval), Object (upval), P31 (copy), equals (upval), iterableEquality (upval), ToJSBooleanFunction (upval), subsetEqualityWithContext (upval)
			local NoNextEntry: boolean = p12 ~= nil and (GetTypeFunction(p12) == "table" and (next(p12) == nil or not Array.isArray(p12)))
			
			return if NoNextEntry then Array.every(Object.keys(p12), function(p13)
				-- upvalues: p12 (copy), GetTypeFunction (upval), Array (upval), P31 (upval), equals (upval), p11 (copy), iterableEquality (upval), ToJSBooleanFunction (upval), subsetEqualityWithContext (upval)
				local v3 = p12[p13]
				
				if v3 ~= nil and GetTypeFunction(v3) == "table" and (next(v3) == nil or not Array.isArray(v3)) then
					if P31[p12[p13]] then
						return equals(p11[p13], p12[p13], { iterableEquality })
					end
					P31[p12[p13]] = true
				end
				P31[p12[p13]] = nil
				
				return p11 ~= nil and (not (not ToJSBooleanFunction(p11) or typeof(p11) ~= "table") and (p11[p13] ~= nil and equals(p11[p13], p12[p13], { subsetEqualityWithContext(P31) })))
			end) else nil
		end
	end
	
	local t = {}
	
	return (function(p10, p11)
		-- upvalues: GetTypeFunction (upval), Array (upval), Object (upval), t (copy), equals (upval), iterableEquality (upval), ToJSBooleanFunction (upval), subsetEqualityWithContext (copy)
		local NoNextEntry: boolean = p11 ~= nil and (GetTypeFunction(p11) == "table" and (next(p11) == nil or not Array.isArray(p11)))
		
		return if NoNextEntry then Array.every(Object.keys(p11), function(p12)
			-- upvalues: p11 (copy), GetTypeFunction (upval), Array (upval), t (upval), equals (upval), p10 (copy), iterableEquality (upval), ToJSBooleanFunction (upval), subsetEqualityWithContext (upval)
			local v3 = p11[p12]
			
			if v3 ~= nil and GetTypeFunction(v3) == "table" and (next(v3) == nil or not Array.isArray(v3)) then
				if t[p11[p12]] then
					return equals(p10[p12], p11[p12], { iterableEquality })
				end
				t[p11[p12]] = true
			end
			t[p11[p12]] = nil
			
			return p10 ~= nil and (not (not ToJSBooleanFunction(p10) or typeof(p10) ~= "table") and (p10[p12] ~= nil and equals(p10[p12], p11[p12], { subsetEqualityWithContext(t) })))
		end) else nil
	end)(p8, p9)
end

local function getObjectSubset(Key, List, p8)
	-- upvalues: Array (copy), getObjectSubset (copy), GetTypeFunction (copy), equals (copy), iterableEquality (copy), subsetEquality (copy), Object (copy), ToJSBooleanFunction (copy)
	local T = if p8 then p8 else {}
	
	if Array.isArray(Key) then
		if Array.isArray(List) and #List == #Key then
			local List1 = {}
			
			for i, value in ipairs(List) do
				table.insert(List1, getObjectSubset(Key[i], value))
			end
			return List1
		end
	else
		if GetTypeFunction(Key) == "DateTime" then
			return Key
		end
		if Key ~= nil and GetTypeFunction(Key) == "table" and (List ~= nil and GetTypeFunction(List) == "table") then
			if equals(Key, List, { iterableEquality, subsetEquality }) then
				return List
			end
			local t = {}
			T[Key] = t
			
			for _, value1 in ipairs(Array.filter(Object.keys(Key), function(p9): boolean
				-- upvalues: List (copy), ToJSBooleanFunction (upval)
				return not (not ToJSBooleanFunction(List) or typeof(List) ~= "table") and List[p9] ~= nil
			end)) do
				if T[Key[value1]] == nil then
					t[value1] = getObjectSubset(Key[value1], List[value1], T)
				else
					t[value1] = T[Key[value1]]
				end
			end
			if #Object.keys(t) > 0 then
				return t
			end
		end
	end
	return Key
end

return {
	equals = equals,
	isA = function(p9, p10): boolean
		-- upvalues: GetTypeFunction (copy)
		return GetTypeFunction(p10) == p9
	end,
	isAsymmetric = isAsymmetric,
	getObjectSubset = getObjectSubset,
	iterableEquality = iterableEquality,
	subsetEquality = subsetEquality,
	isObjectWithKeys = function(p9): boolean
		-- upvalues: GetTypeFunction (copy), Array (copy)
		return p9 ~= nil and GetTypeFunction(p9) == "table" and (next(p9) == nil or not Array.isArray(p9))
	end,
	hasPropertyInObject = function(p9, p10): boolean
		-- upvalues: ToJSBooleanFunction (copy)
		return not (not ToJSBooleanFunction(p9) or typeof(p9) ~= "table") and p9[p10] ~= nil
	end
}