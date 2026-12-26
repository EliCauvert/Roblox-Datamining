-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local List = { "-inf", "-inf", "inf", "inf" }
local List1 = { 0, 0 }
local List2 = { 0, 0, 0, 0 }

local function roundToDecimalPrecision(A: number): number --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	return if A >= 0 then math.floor(A * 100000 + 0.5) / 100000 else math.ceil(A * 100000 - 0.5) / 100000
end

local function applyNumericPrecision(List: number)
	-- upvalues: applyNumericPrecision (copy), roundToDecimalPrecision (copy)
	if typeof(List) == "number" then
		return roundToDecimalPrecision(List)
	end
	if typeof(List) ~= "table" then
		return List
	end
	local T = {}
	
	for i, Value in List do
		T[i] = applyNumericPrecision(Value)
	end
	return T
end

local function toVectorCode(Entry): number?
	local CountEntry = #Entry
	
	if CountEntry ~= 2 and CountEntry ~= 4 then
		return nil
	end
	if CountEntry == 4 and Entry[1] == "-inf" and Entry[2] == "-inf" and Entry[3] == "inf" and Entry[4] == "inf" then
		return 0
	end
	for _, Value in Entry do
		if typeof(Value) ~= "number" or Value ~= 0 then
			return nil
		end
	end
	return if CountEntry == 2 then 1 else 2
end

local function getSchemaName(Text, p1: number): string --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	local I = "s_"
	local ValueType = typeof(p1)
	
	if ValueType == "boolean" then
		I = "b_"
	end
	if ValueType == "number" then
		I = if p1 % 1 == 0 then "i_" else "n_"
	end
	if ValueType == "table" then
		I = "v_"
	end
	return I .. Text
end

local function compressPackedProperties(List): string
	local A = 0
	
	for i, Value in List do
		if Value ~= "" then
			A = i
		end
	end
	if A == 0 then
		return ""
	end
	local List1 = {}
	local B = 1
	while B <= A do
		if List[B] ~= "" then
			table.insert(List1, List[B])
			B += 1
			continue
		end
		local C: number = B
		while C <= A and List[C] == "" do
			C += 1
		end
		local D = C - B
		
		if D > 2 then
			table.insert(List1, "-" .. tostring(D))
		else
			for _ = 1, D do
				table.insert(List1, "")
			end
		end
		B = C
	end
	return table.concat(List1, ",")
end

local function collectSchema(p1)
	local T = {}
	
	local function collectProperties(p2)
		-- upvalues: T (copy), collectProperties (copy)
		for i, Property in p2.Properties do
			if Property ~= nil then
				local I = "s_"
				local ValueType = typeof(Property)
				
				if ValueType == "boolean" then
					I = "b_"
				end
				if ValueType == "number" then
					I = if Property % 1 == 0 then "i_" else "n_"
				end
				if ValueType == "table" then
					I = "v_"
				end
				T[I .. i] = true
			end
		end
		for _, Child in p2.Children do
			collectProperties(Child)
		end
	end
	
	collectProperties(p1)
	local List = {}
	
	for i, _ in T do
		table.insert(List, i)
	end
	table.sort(List)
	local T1 = {}
	
	for i1, Value in List do
		T1[Value] = i1
	end
	return List, T1
end

return function(p3)
	-- upvalues: collectSchema (copy), List (copy), List1 (copy), List2 (copy), toVectorCode (copy), applyNumericPrecision (copy), compressPackedProperties (copy), getSchemaName (copy)
	local CollectSchemaResult, CollectSchemaResult2 = collectSchema(p3)
	local Indexes = {}
	local Map = { [0] = List, [1] = List1, [2] = List2 }
	local Index = 3
	
	local function serializeMappingValue(List): string
		-- upvalues: serializeMappingValue (copy)
		local ValueType = typeof(List)
		
		if ValueType == "nil" then
			return "nil"
		end
		if ValueType == "boolean" then
			return if List then "b:1" else "b:0"
		end
		if ValueType == "number" then
			return "n:" .. tostring(List)
		end
		if ValueType == "string" then
			return "s:" .. List
		end
		if ValueType ~= "table" then
			return ValueType .. ":" .. tostring(List)
		end
		local CountList = #List
		local Buffer = table.create(CountList)
		
		for i = 1, CountList do
			Buffer[i] = serializeMappingValue(List[i])
		end
		local List1 = {}
		
		for i, Value in List do
			if typeof(i) ~= "number" or i < 1 or CountList < i or i % 1 ~= 0 then
				table.insert(List1, serializeMappingValue(i) .. "=" .. serializeMappingValue(Value))
			end
		end
		table.sort(List1)
		
		return "t:[" .. table.concat(Buffer, ",") .. "]{" .. table.concat(List1, ",") .. "}"
	end
	
	local function mapValue(p4)
		-- upvalues: toVectorCode (upval), serializeMappingValue (copy), Indexes (copy), Map (copy), Index (ref)
		if typeof(p4) == "table" then
			local VectorCode = toVectorCode(p4)
			
			if VectorCode ~= nil then
				return VectorCode
			end
		end
		local SerializeMappingValueResult = serializeMappingValue(p4)
		local Index1 = Indexes[SerializeMappingValueResult]
		
		if Index1 ~= nil then
			return Index1
		end
		while Map[Index] ~= nil do
			Index += 1
		end
		local Index2: number = Index
		Index += 1
		Indexes[SerializeMappingValueResult] = Index2
		Map[Index2] = p4
		
		return Index2
	end
	
	local function encodeProperties(List)
		-- upvalues: CollectSchemaResult (copy), CollectSchemaResult2 (copy), mapValue (copy), applyNumericPrecision (upval), compressPackedProperties (upval), getSchemaName (upval)
		local T = {}
		
		for i = 1, #CollectSchemaResult do
			T[i] = ""
		end
		for i, Value in List do
			if Value ~= nil then
				local CollectSchemaResultEntry = CollectSchemaResult2[getSchemaName(i, Value)]
				
				if CollectSchemaResultEntry ~= nil then
					T[CollectSchemaResultEntry] = tostring((mapValue((applyNumericPrecision(Value)))))
				end
			end
		end
		return compressPackedProperties(T)
	end
	
	local List3 = {}
	local Count = 1
	
	local function appendNode(p5, ParentId)
		-- upvalues: Count (ref), encodeProperties (copy), List3 (copy), appendNode (copy)
		local Id: number = Count
		Count += 1
		local Data = {
			id = Id,
			parentId = ParentId,
			p = encodeProperties(p5.Properties)
		}
		local Text: string = `{Data.id},{Data.parentId}`
		
		if Data.p ~= "" then
			Text ..= `,{Data.p}`
		end
		table.insert(List3, Text)
		
		for _, Child in p5.Children do
			appendNode(Child, Id)
		end
	end
	
	local EncodePropertiesResult = encodeProperties(p3.Properties)
	local Text = "0,-1"
	
	if EncodePropertiesResult ~= "" then
		Text ..= `,{EncodePropertiesResult}`
	end
	table.insert(List3, Text)
	
	for _, Child in p3.Children do
		appendNode(Child, 0)
	end
	return {
		mappings = Map,
		root = table.concat(List3, "\n"),
		schema = CollectSchemaResult
	}
end