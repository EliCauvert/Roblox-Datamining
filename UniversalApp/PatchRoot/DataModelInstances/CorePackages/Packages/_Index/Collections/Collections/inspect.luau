-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local Parent1 = Parent.Parent
local IsArrayModule = require(Parent.Array.isArray)
local _ = require(Parent1.ES7Types)
local Callback = nil
local Callback1 = nil
local Callback3 = nil
local Callback2 = nil
local Callback4 = nil

local function inspect(p1, p2)
	-- upvalues: Callback (ref)
	local p3 = p2 or { depth = 2 }
	local Depth = p3.depth or 2
	p3.depth = if Depth >= 0 then Depth else 2
	
	return Callback(p1, {}, p3)
end

local function isIndexKey(Value: number, p1): boolean
	return type(Value) == "number" and (Value <= p1 and Value >= 1) and math.floor(Value) == Value
end

local function getTableLength(p1): number --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
	local Count = 1
	local RawValue = rawget(p1, Count)
	while RawValue ~= nil do
		Count += 1
		RawValue = rawget(p1, Count)
	end
	return Count - 1
end

local function sortKeysForPrinting(A, B): boolean
	local ValueType = type(A)
	local ValueType1 = type(B)
	
	return if ValueType == ValueType1 and (ValueType == "number" or ValueType == "string") then A < B else ValueType < ValueType1
end

local function rawpairs(p2)
	return next, p2, nil
end

local function getFragmentedKeys(p2)
	-- upvalues: sortKeysForPrinting (copy), getTableLength (copy)
	local List = {}
	local Index = 0
	local TableLength: number = getTableLength(p2)
	
	for i, _ in next, p2 do
		if not (type(i) == "number" and (i <= TableLength and (i >= 1 and math.floor(i) == i))) then
			Index += 1
			List[Index] = i
		end
	end
	table.sort(List, sortKeysForPrinting)
	
	return List, Index, TableLength
end

Callback = function(JSON, p3, p4)
	-- upvalues: HttpService (copy), Callback1 (ref)
	local ValueType = typeof(JSON)
	
	if ValueType == "string" then
		return HttpService:JSONEncode(JSON)
	end
	if ValueType == "number" then
		return if JSON == JSON then if JSON == math.huge then "Infinity" elseif JSON == -math.huge then "-Infinity" else tostring(JSON) else "NaN"
	end
	if ValueType == "function" then
		local Text = "[function"
		local DebugInfo = debug.info(JSON, "n")
		
		if DebugInfo ~= nil and DebugInfo ~= "" then
			Text ..= " " .. DebugInfo
		end
		return Text .. "]"
	elseif ValueType == "table" then
		return Callback1(JSON, p3, p4)
	else
		return (tostring(JSON))
	end
end

Callback1 = function(Value, List, p3)
	-- upvalues: Callback (ref), IsArrayModule (copy), Callback3 (ref), Callback2 (ref)
	if table.find(List, Value) ~= nil then
		return "[Circular]"
	end
	local List1 = { unpack(List) }
	table.insert(List1, Value)
	
	if typeof(Value.toJSON) == "function" then
		local JSON = Value:toJSON(Value)
		
		if JSON ~= Value then
			if typeof(JSON) == "string" then
				return JSON
			else
				return Callback(JSON, List1, p3)
			end
		end
	elseif IsArrayModule(Value) then
		return Callback3(Value, List1, p3)
	end
	return Callback2(Value, List1, p3)
end

Callback2 = function(p3, p4, p5): string
	-- upvalues: getFragmentedKeys (copy), Callback4 (ref), Callback (ref)
	local Text = ""
	local Meta = getmetatable(p3)
	
	if Meta and rawget(Meta, "__tostring") then
		return (tostring(p3))
	end
	local FragmentedKeys, FragmentedKeys2, FragmentedKeys3 = getFragmentedKeys(p3)
	
	if FragmentedKeys3 == 0 and FragmentedKeys2 == 0 then
		Text ..= "{}"
		
		return Text
	end
	if p5.depth < #p4 then
		Text ..= "[" .. Callback4(p3) .. "]"
		
		return Text
	end
	local List = {}
	
	for i = 1, FragmentedKeys3 do
		table.insert(List, (Callback(p3[i], p4, p5)))
	end
	for i = 1, FragmentedKeys2 do
		local FragmentedKey = FragmentedKeys[i]
		table.insert(List, FragmentedKey .. ": " .. Callback(p3[FragmentedKey], p4, p5))
	end
	return Text .. "{ " .. table.concat(List, ", ") .. " }"
end

Callback3 = function(p6, p7, p8): string
	-- upvalues: Callback (ref)
	local CountP15 = #p6
	
	if CountP15 == 0 then
		return "[]"
	end
	if p8.depth < #p7 then
		return "[Array]"
	end
	local Smallest = math.min(10, CountP15)
	local CountPDelta = CountP15 - Smallest
	local List = {}
	
	for i = 1, Smallest do
		List[i] = Callback(p6[i], p7, p8)
	end
	if CountPDelta == 1 then
		table.insert(List, "... 1 more item")
	elseif CountPDelta > 1 then
		table.insert(List, ("... %s more items"):format((tostring(CountPDelta))))
	end
	return "[" .. table.concat(List, ", ") .. "]"
end

Callback4 = function(_): string
	return "Object"
end

return inspect