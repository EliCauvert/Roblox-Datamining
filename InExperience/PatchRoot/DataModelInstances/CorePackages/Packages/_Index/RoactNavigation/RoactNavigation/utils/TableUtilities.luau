-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local T = {}

local function makeKeyString(p1): string
	if type(p1) == "string" then
		return string.format("%s", p1)
	else
		return string.format("[%s]", (tostring(p1)))
	end
end

local function makeValueString(Key): string
	local ValueType = type(Key)
	
	if ValueType == "string" then
		return string.format("%q", Key)
	elseif ValueType == "function" or ValueType == "table" then
		return string.format("<%s>", (tostring(Key)))
	else
		return string.format("%s", (tostring(Key)))
	end
end

local function printKeypair(p1, p2, Repeated, p3)
	-- upvalues: makeValueString (copy)
	print(string.format("%s%s = %s,%s", Repeated, if type(p1) == "string" then string.format("%s", p1) else string.format("[%s]", (tostring(p1))), makeValueString(p2), if p3 then string.format(" -- %s", p3) else ""))
end

local Module = {
	ShallowEqual = function(List, List1, p1): boolean
		-- upvalues: T (copy)
		if not List or not List1 then
			return false
		end
		if List == List1 then
			return true
		end
		if not p1 then
			p1 = T
		end
		for i, Value in List do
			if List1[i] ~= Value and not p1[i] then
				return false
			end
		end
		for i1, Value1 in List1 do
			if List[i1] ~= Value1 and not p1[i1] then
				return false
			end
		end
		return true
	end
}

local function formatDeepEqualMessage(Text: string, p2)
	if p2 == 0 then
		return Text:gsub("{1}", "first"):gsub("{2}", "second")
	else
		return Text
	end
end

function Module.DeepEqual(List, List1, p2)
	-- upvalues: formatDeepEqualMessage (copy), Module (copy)
	local p3 = p2 or 0
	
	if List == List1 then
		return true
	end
	if typeof(List) ~= typeof(List1) then
		return false, formatDeepEqualMessage(("{1} is of type %s, but {2} is of type %s"):format(typeof(List), (typeof(List1))), p3)
	end
	if typeof(List) ~= "table" then
		return false, formatDeepEqualMessage("{1} ~= {2}", p3)
	end
	local T = {}
	local DeepEqualResult2 = nil
	
	for i, Value in List do
		T[i] = true
		local DeepEqualResult
		DeepEqualResult, DeepEqualResult2 = Module.DeepEqual(Value, List1[i], p3 + 1)
		
		if not DeepEqualResult then
			return false, formatDeepEqualMessage(DeepEqualResult2:gsub("{1}", ("{1}[%s]"):format((tostring(i)))):gsub("{2}", ("{2}[%s]"):format((tostring(i)))), p3)
		end
	end
	local DeepEqualResult2_1 = nil
	for i, Value1 in List1 do
		if not T[i] then
			local DeepEqualResult1
			DeepEqualResult1, DeepEqualResult2_1 = Module.DeepEqual(List[i], Value1, p3 + 1)
			
			if not DeepEqualResult1 then
				return false, formatDeepEqualMessage(DeepEqualResult2_1:gsub("{1}", ("{1}[%s]"):format((tostring(i)))):gsub("{2}", ("{2}[%s]"):format((tostring(i)))), p3)
			end
		end
	end
	return true
end

function Module.EqualKey(p4, p5, p6): boolean
	return p4 and p5 and p6 and p6 ~= "" and p4[p6] and p5[p6] and p4[p6] == p5[p6] or false
end

function Module.TableDifference(List, p4)
	local T = {}
	
	for i, Value in List do
		if p4[i] ~= List[i] then
			T[i] = Value
		end
	end
	return T
end

local function membershipTable(p5) --[[ Line: 155 | Recovered 2 calls inlined by the compiler ]]
	local T = {}
	
	for i = 1, #p5 do
		T[p5[i]] = true
	end
	return T
end

local function listOfKeys(List) --[[ Line: 166 | Recovered 1 call inlined by the compiler ]]
	local List1 = {}
	
	for i, _ in List do
		table.insert(List1, i)
	end
	return List1
end

function Module.ListDifference(p6, p7)
	-- upvalues: Module (copy), listOfKeys (copy), membershipTable (copy)
	local TableDifferenceFunction = Module.TableDifference
	return listOfKeys(TableDifferenceFunction(membershipTable(p6), membershipTable(p7)))
end

function Module.CheckListConsistency(List): boolean
	local Flag = false
	local Flag1 = false
	local Flag2 = true
	local Count = 1
	
	for i, _ in List do
		if type(i) == "string" then
			Flag1 = true
		else
			if type(i) ~= "number" then
				return false
			end
			if Count ~= i then
				Flag2 = false
			end
			Flag = true
		end
		if Flag1 and Flag then
			return false
		end
		Count += 1
	end
	return not Flag or Flag2
end

function Module.RecursiveToString(List, p6): string
	-- upvalues: Module (copy)
	local p7 = p6 or ""
	
	if type(List) ~= "table" then
		return (tostring(List))
	end
	local Text = ""
	
	if not Module.CheckListConsistency(List) then
		Text ..= "-- WARNING: this table fails the list consistency test\n"
	end
	local Text1 = Text .. "{\n"
	
	for i, Value in List do
		if type(i) == "string" then
			Text1 ..= "  " .. p7 .. tostring(i) .. " = " .. Module.RecursiveToString(Value, "  " .. p7) .. ";\n"
		end
		if type(i) == "number" then
			Text1 ..= "  " .. p7 .. Module.RecursiveToString(Value, "  " .. p7) .. ",\n"
		end
	end
	return Text1 .. p7 .. "}"
end

function Module.Print(p8, p9)
	-- upvalues: makeValueString (copy), printKeypair (copy)
	local Text = p9 or "  "
	
	if type(p8) ~= "table" then
		error("TableUtilities.Print must be passed a table", 2)
	end
	local T = {}
	
	local function recurse(Key, p10, Count: number)
		-- upvalues: T (copy), Text (ref), makeValueString (upval), printKeypair (upval), recurse (copy)
		T[Key] = true
		local Repeated = string.rep(Text, Count)
		local Repeated1 = string.rep(Text, Count + 1)
		
		if p10 then
			print(string.format("%s%s = %s {", Repeated, if type(p10) == "string" then string.format("%s", p10) else string.format("[%s]", (tostring(p10))), makeValueString(Key)))
		else
			print(string.format("%s%s {", Repeated, makeValueString(Key)))
		end
		for i, Value in Key do
			if type(Value) ~= "table" then
				print(string.format("%s%s = %s,%s", Repeated1, if type(i) == "string" then string.format("%s", i) else string.format("[%s]", (tostring(i))), makeValueString(Value), ""))
				continue
			end
			if T[Value] then
				printKeypair(i, Value, Repeated1, "Possible cycle")
			else
				recurse(Value, i, Count + 1)
			end
		end
		print(string.format("%s}%s", Repeated, if Count > 0 then "," else ""))
	end
	
	recurse(p8, nil, 0)
end

function Module.FieldCount(List): number
	local Count = 0
	
	for _ in List do
		Count += 1
	end
	return Count
end

return Module