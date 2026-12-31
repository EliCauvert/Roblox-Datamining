local ParentModule = require(script.Parent)
local MessageSpecModule = require(script.Parent.messageSpec)
local WireTypes = ParentModule.wireTypes
local Varint = WireTypes.varint
local LengthDelimited = WireTypes.lengthDelimited
local I32 = WireTypes.i32
local I64 = WireTypes.i64
local config = {
	message = LengthDelimited,
	string = LengthDelimited,
	bytes = LengthDelimited,
	bool = Varint,
	enum = Varint,
	int32 = Varint,
	int64 = Varint,
	uint32 = Varint,
	float = I32,
	double = I64
}
local config1 = {
	message = ParentModule.readBuffer,
	string = ParentModule.readBuffer,
	bytes = ParentModule.readBuffer,
	bool = ParentModule.readVarInt,
	enum = ParentModule.readVarIntI32,
	int32 = ParentModule.readVarIntI32,
	int64 = ParentModule.readVarIntI64,
	uint32 = ParentModule.readVarIntU32,
	float = ParentModule.readFloat,
	double = ParentModule.readDouble
}
local config2 = {
	bool = true,
	int32 = true,
	int64 = true,
	uint32 = true,
	float = true,
	double = true
}
local config3 = {
	string = "",
	bool = false,
	int32 = 0,
	int64 = 0,
	uint32 = 0,
	float = 0,
	double = 0
}
local MessageRuntimeModule = {}

local function _(Text: string, Segment): boolean
	return Text ~= nil and string.sub(Text, 1, #Segment) == Segment
end

local function writeOf(p1)
	-- upvalues: ParentModule (copy)
	return if p1 == "message" then function(p2, p3, p4)
		-- upvalues: ParentModule (upval)
		local EncodeResult = p4:encode()
		
		return ParentModule.writeBuffer(p2, p3, EncodeResult, buffer.len(EncodeResult))
	end elseif p1 == "bytes" then function(p2, p3, Buf)
		-- upvalues: ParentModule (upval)
		return ParentModule.writeBuffer(p2, p3, Buf, buffer.len(Buf))
	end elseif p1 == "bool" then function(p2, p3, p4)
		-- upvalues: ParentModule (upval)
		return ParentModule.writeVarInt(p2, p3, if p4 then 1 else 0)
	end elseif p1 == "string" then ParentModule.writeString elseif p1 == "float" then ParentModule.writeFloat elseif p1 == "double" then ParentModule.writeDouble else ParentModule.writeVarInt
end

local t = {}

for i in config1 do
	t[i] = writeOf(i)
end
local function present(p1, p2, Buf): boolean
	return if p2 == 4 then Buf ~= nil and #Buf > 0 elseif p2 == 5 then Buf ~= nil and next(Buf) ~= nil elseif p2 == 2 or p1 == "message" or p1 == "enum" then Buf ~= nil elseif p1 == "string" then Buf ~= nil and Buf ~= "" elseif p1 == "bytes" then Buf ~= nil and buffer.len(Buf) > 0 elseif p1 == "bool" then not not Buf else Buf ~= nil and Buf ~= 0
end

local function fromBinary(p1, p2, p3, Buf)
	return if p2 == "message" then p1.resolve(p3).decode(Buf) elseif p2 == "enum" then p1.resolve(p3).fromNumber(Buf) or Buf elseif p2 == "string" then buffer.tostring(Buf) elseif p2 == "bool" then Buf ~= 0 else Buf
end

local function fromJson(p1, p2, p3, p4)
	-- upvalues: ParentModule (copy)
	if p2 == "message" then
		return p1.resolve(p3).jsonDecode(p4)
	elseif p2 == "enum" then
		local ResolveResult = p1.resolve(p3)
		
		return (if typeof(p4) == "number" then ResolveResult.fromNumber(p4) else ResolveResult.fromName(p4)) or p4
	else
		return if p2 == "float" or p2 == "double" then ParentModule.json.deserializeNumber(p4) elseif p2 == "bytes" then ParentModule.json.deserializeBuffer(p4) else p4
	end
end

local function toJson(p1, p2, p3, p4)
	-- upvalues: ParentModule (copy)
	return if p2 == "message" then p4:jsonEncode() elseif p2 == "enum" then if typeof(p4) == "number" then p4 else p1.resolve(p3).toNumber(p4) elseif p2 == "float" or p2 == "double" then ParentModule.json.serializeNumber(p4) elseif p2 == "bytes" then ParentModule.json.serializeBuffer(p4) else p4
end

local _ = function(p1, p2, p3, p4, p5, p6)
	-- upvalues: ParentModule (copy), t (copy)
	return if p2 == "enum" then ParentModule.writeVarInt(p4, p5, (p1.resolve(p3).toNumber(p6))) else t[p2](p4, p5, p6)
end

local function makePlan(Impl, List, Resolve)
	-- upvalues: config1 (copy)
	local Buffer1 = table.create(#List * 7)
	
	for i, value in List do
		local Kind = value.kind
		local Label: string = value.label
		
		if config1[Kind] == nil then
			error(`unknown field kind {Kind}`)
		end
		local v1 = 1
		local Segment: string? = nil
		
		if Label ~= nil and string.sub(Label, 1, 6) == "oneof:" then
			v1 = 3
			Segment = string.sub(Label, 7)
		elseif Label == "repeated" then
			v1 = 4
		elseif Label ~= nil and string.sub(Label, 1, 4) == "map:" then
			v1 = 5
			Segment = string.sub(Label, 5)
		elseif Label == "optional" then
			v1 = 2
		end
		local NewI = (i - 1) * 7 + 1
		local NewNewI = NewI + 1
		local NewNewI1 = NewI + 2
		local NewNewI2 = NewI + 3
		local Number = value.number
		Buffer1[NewI + 0] = value.name
		Buffer1[NewNewI] = Number
		Buffer1[NewNewI1] = Kind
		Buffer1[NewNewI2] = v1
		local NewNewI3 = NewI + 5
		local NewNewI31 = NewI + 6
		local JsonName = value.jsonName
		Buffer1[NewI + 4] = value.typeName
		Buffer1[NewNewI3] = JsonName
		Buffer1[NewNewI31] = Segment
	end
	Buffer1.count = #List
	Buffer1.impl = Impl
	Buffer1.resolve = Resolve
	
	return Buffer1
end

local function templateOf(p1)
	-- upvalues: config3 (copy)
	local Template = p1.template
	
	if Template ~= nil then
		return Template
	end
	local Fresh = {}
	local Template1 = {}
	
	for i = 1, p1.count * 7, 7 do
		local v2 = p1[i + 3]
		local v3 = p1[i + 2]
		local v4 = p1[i + 0]
		
		if v2 ~= 3 and v2 ~= 2 then
			if v2 == 4 or v2 == 5 or v3 == "bytes" then
				table.insert(Fresh, i)
			elseif v3 == "enum" then
				Template1[v4] = assert(p1.resolve(p1[i + 4]).fromNumber(0), "Enum has no 0 default")
			elseif v3 ~= "message" then
				Template1[v4] = config3[v3]
			end
		end
	end
	p1.fresh = Fresh
	p1.template = Template1
	
	return Template1
end

local function sharedNew(p2, p3)
	-- upvalues: templateOf (copy)
	local Copy = table.clone((templateOf(p2)))
	
	for _, value in p2.fresh do
		local v5 = p2[value + 3]
		Copy[p2[value + 0]] = if p2[value + 2] == "bytes" and v5 ~= 4 and v5 ~= 5 then buffer.create(0) else {}
	end
	if p3 ~= nil then
		for i = 1, p2.count * 7, 7 do
			if p2[i + 3] == 3 then
				local v6 = p2[i + 6]
				Copy[v6] = p3[v6]
			else
				local v7 = p2[i + 0]
				local v8 = p3[v7]
				
				if v8 ~= nil then
					Copy[v7] = v8
				end
			end
		end
	end
	return (setmetatable(Copy, p2.impl))
end

local function byNumberOf(p4)
	local ByNumber = p4.byNumber
	
	if ByNumber ~= nil then
		return ByNumber
	end
	local ByNumber1 = {}
	
	for i = 1, p4.count * 7, 7 do
		ByNumber1[p4[i + 1]] = i
	end
	p4.byNumber = ByNumber1
	
	return ByNumber1
end

local function sharedDecode(p5, Buf)
	-- upvalues: sharedNew (copy), byNumberOf (copy), ParentModule (copy), LengthDelimited (copy), config (copy), config1 (copy), fromBinary (copy), config2 (copy), Varint (copy), I32 (copy), I64 (copy)
	local SharedNewResult = sharedNew(p5, nil)
	local ByNumberOfResult = byNumberOf(p5)
	local v9 = 0
	local Length = buffer.len(Buf)
	while v9 < Length do
		local Tag, Tag2
		Tag, Tag2, v74 = ParentModule.readTag(Buf, v9)
		local ByNumberOfResultEntry: number = ByNumberOfResult[Tag]
		local v10 = if ByNumberOfResultEntry then p5[ByNumberOfResultEntry + 2] else nil
		local v11 = if ByNumberOfResultEntry then p5[ByNumberOfResultEntry + 3] else nil
		
		if ByNumberOfResultEntry and v10 and Tag2 == (if v11 == 5 then LengthDelimited else config[v10]) then
			local Value
			Value, v74 = (if v11 == 5 then ParentModule.readBuffer else config1[v10])(Buf, v9)
			local v12 = p5[ByNumberOfResultEntry + 0]
			
			if v11 == 5 then
				local DecodeResult = p5.resolve(p5[ByNumberOfResultEntry + 6]).decode(Value)
				local NewResult = if v10 == "message" then p5.resolve(p5[ByNumberOfResultEntry + 4]).new() elseif v10 == "bytes" then buffer.create(0) elseif v10 == "string" then "" else v10 ~= "bool" and 0
				SharedNewResult[v12][DecodeResult.key or ""] = DecodeResult.value or NewResult
			else
				if v10 == "message" then
					Value = p5.resolve(p5[ByNumberOfResultEntry + 4]).decode(Value)
				elseif v10 ~= "int32" and v10 ~= "int64" and v10 ~= "uint32" then
					Value = fromBinary(p5, v10, p5[ByNumberOfResultEntry + 4], Value)
				end
				if v11 == 4 then
					table.insert(SharedNewResult[v12], Value)
				elseif v11 == 3 then
					SharedNewResult[p5[ByNumberOfResultEntry + 6]] = { type = v12, value = Value }
				else
					SharedNewResult[v12] = Value
				end
			end
		elseif ByNumberOfResultEntry and v10 and Tag2 == LengthDelimited and v11 == 4 and config2[v10] == true then
			local VarInt
			VarInt, v74 = ParentModule.readVarInt(Buf, v9)
			local NewVarInt = v9 + VarInt
			local List = SharedNewResult[p5[ByNumberOfResultEntry + 0]]
			local Entry = config1[v10]
			while v9 < NewVarInt do
				local EntryResult
				EntryResult, v74 = Entry(Buf, v9)
				table.insert(List, if v10 == "bool" then EntryResult ~= 0 else EntryResult)
			end
		elseif Tag2 == Varint then
			local _
			_, v74 = ParentModule.readVarInt(Buf, v9)
		elseif Tag2 == LengthDelimited then
			local VarInt1, VarInt2 = ParentModule.readVarInt(Buf, v9)
			v9 = VarInt2 + VarInt1
		elseif Tag2 == I32 then
			local _
			_, v74 = ParentModule.readFixed32(Buf, v9)
		elseif Tag2 == I64 then
			local _
			_, v74 = ParentModule.readFixed64(Buf, v9)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return SharedNewResult
end

local function memberOf(p6, p7, Type): number?
	for i = 1, p6.count * 7, 7 do
		if p6[i + 3] == 3 and p6[i + 6] == p7 and p6[i + 0] == Type then
			return i
		end
	end
	return nil
end

local function eachWritten(p8, p9, p10, Callback: (any, any, any, any) -> ())
	-- upvalues: memberOf (copy), present (copy)
	local v13 = nil
	
	for i = 1, p8.count * 7, 7 do
		local v14 = p8[i + 3]
		
		if v14 == 3 then
			local v15 = p8[i + 6]
			local V94 = v13 or {}
			v13 = V94
			
			if not V94[v15] then
				V94[v15] = true
				local v16 = p9[v15]
				local MemberOfResult = v16 and memberOf(p8, v15, v16.type)
				
				if v16 and MemberOfResult then
					Callback(p8, p10, MemberOfResult, v16.value)
				end
			end
		else
			local v17 = p9[p8[i + 0]]
			
			if present(p8[i + 2], v14, v17) then
				Callback(p8, p10, i, v17)
			end
		end
	end
end

local function encodeField(p11, Entry, p12: number, List)
	-- upvalues: config2 (copy), ParentModule (copy), t (copy), LengthDelimited (copy), config (copy)
	local Entry1 = Entry[1]
	local Entry2 = Entry[2]
	local v18 = p11[p12 + 2]
	local v19 = p11[p12 + 3]
	local v20 = p11[p12 + 4]
	local v21 = p11[p12 + 1]
	
	if v19 == 4 and config2[v18] == true then
		local Buf = buffer.create(0)
		local v22 = 0
		
		for _, value in List do
			local WriteVarIntResult = nil
			local WriteVarIntResult2 = nil
			if v18 == "enum" then
				WriteVarIntResult, WriteVarIntResult2 = ParentModule.writeVarInt(Buf, v22, (p11.resolve(v20).toNumber(value)))
			else
				WriteVarIntResult, WriteVarIntResult2 = t[v18](Buf, v22, value)
			end
			Buf = WriteVarIntResult
			v22 = WriteVarIntResult2
		end
		local WriteTagResult, WriteTagResult2 = ParentModule.writeTag(Entry1, Entry2, v21, LengthDelimited)
		Entry1, Entry2 = ParentModule.writeBuffer(WriteTagResult, WriteTagResult2, Buf, v22)
	elseif v19 == 4 then
		for _, value1 in List do
			local WriteTagResult1, WriteTagResult2_1 = ParentModule.writeTag(Entry1, Entry2, v21, config[v18])
			local WriteVarIntResult1 = nil
			local WriteVarIntResult2_1 = nil
			
			if v18 == "enum" then
				WriteVarIntResult1, WriteVarIntResult2_1 = ParentModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, (p11.resolve(v20).toNumber(value1)))
			else
				WriteVarIntResult1, WriteVarIntResult2_1 = t[v18](WriteTagResult1, WriteTagResult2_1, value1)
			end
			Entry1 = WriteVarIntResult1
			Entry2 = WriteVarIntResult2_1
		end
	elseif v19 == 5 then
		for i, value2 in List do
			local WriteTagResult4, WriteTagResult2_3 = ParentModule.writeTag(buffer.create(0), 0, 1, LengthDelimited)
			local WriteStringResult, WriteStringResult2 = ParentModule.writeString(WriteTagResult4, WriteTagResult2_3, i)
			local WriteTagResult5, WriteTagResult2_4 = ParentModule.writeTag(WriteStringResult, WriteStringResult2, 2, config[v18])
			local WriteVarIntResult4 = nil
			local WriteVarIntResult2_3 = nil
			
			if v18 == "enum" then
				WriteVarIntResult4, WriteVarIntResult2_3 = ParentModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, (p11.resolve(v20).toNumber(value2)))
			else
				WriteVarIntResult4, WriteVarIntResult2_3 = t[v18](WriteTagResult5, WriteTagResult2_4, value2)
			end
			local WriteTagResult6, WriteTagResult2_5 = ParentModule.writeTag(Entry1, Entry2, v21, LengthDelimited)
			Entry1, Entry2 = ParentModule.writeBuffer(WriteTagResult6, WriteTagResult2_5, WriteVarIntResult4, WriteVarIntResult2_3)
		end
	else
		local WriteTagResult3, WriteTagResult2_2 = ParentModule.writeTag(Entry1, Entry2, v21, config[v18])
		local WriteVarIntResult3 = nil
		local WriteVarIntResult2_2 = nil
		
		if v18 == "enum" then
			WriteVarIntResult3, WriteVarIntResult2_2 = ParentModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, (p11.resolve(v20).toNumber(List)))
		else
			WriteVarIntResult3, WriteVarIntResult2_2 = t[v18](WriteTagResult3, WriteTagResult2_2, List)
		end
		Entry1 = WriteVarIntResult3
		Entry2 = WriteVarIntResult2_2
	end
	Entry[1] = Entry1
	Entry[2] = Entry2
end

local function sharedEncode(p13, p14)
	-- upvalues: eachWritten (copy), encodeField (copy)
	local list = { buffer.create(0), 0 }
	eachWritten(p13, p14, list, encodeField)
	local Source = list[1]
	local Count = list[2]
	local Buf = buffer.create(Count)
	buffer.copy(Buf, 0, Source, 0, Count)
	
	return Buf
end

local function jsonEncodeField(p13, p14, p15: number, List)
	-- upvalues: toJson (copy)
	local v23 = p13[p15 + 2]
	local v24 = p13[p15 + 3]
	local v25 = p13[p15 + 4]
	local v26 = p13[p15 + 5]
	
	if v24 == 4 then
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, toJson(p13, v23, v25, value))
		end
		p14[v26] = List1
		
		return
	else
		if v24 ~= 5 then
			p14[v26] = toJson(p13, v23, v25, List)
			
			return
		end
		local t = {}
		
		for i, value1 in List do
			t[i] = toJson(p13, v23, v25, value1)
		end
		p14[v26] = t
	end
end

local _ = function(p16, p17)
	-- upvalues: eachWritten (copy), jsonEncodeField (copy)
	local t = {}
	eachWritten(p16, p17, t, jsonEncodeField)
	
	return t
end

local function applyJson(p16, p17, p18: number, List)
	-- upvalues: fromJson (copy)
	local v27 = p16[p18 + 2]
	local v28 = p16[p18 + 3]
	local v29 = p16[p18 + 4]
	local v30 = p16[p18 + 0]
	
	if v28 == 3 then
		p17[p16[p18 + 6]] = { type = v30, value = fromJson(p16, v27, v29, List) }
		
		return
	end
	if v28 == 4 then
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, fromJson(p16, v27, v29, value))
		end
		p17[v30] = List1
		
		return
	else
		if v28 ~= 5 then
			p17[v30] = fromJson(p16, v27, v29, List)
			
			return
		end
		local t = {}
		
		for i, value1 in List do
			t[i] = fromJson(p16, v27, v29, value1)
		end
		p17[v30] = t
	end
end

local function sharedJsonDecode(p19, p20)
	-- upvalues: sharedNew (copy), applyJson (copy)
	local SharedNewResult = sharedNew(p19, nil)
	
	for i = 1, p19.count * 7, 7 do
		local v31 = p19[i + 0]
		local v32 = p19[i + 5]
		local v33 = p20[v31]
		
		if v33 ~= nil then
			applyJson(p19, SharedNewResult, i, v33)
		end
		local v34 = v32 == v31
		local v35 = nil
		
		if not v34 then
			v35 = p20[v32]
			v34 = v35 == nil
		end
		if not v34 then
			applyJson(p19, SharedNewResult, i, v35)
		end
	end
	return SharedNewResult
end

local function build(Impl, ParseFieldsResult, Resolve)
	-- upvalues: makePlan (copy), sharedNew (copy), sharedDecode (copy), sharedJsonDecode (copy), sharedEncode (copy), eachWritten (copy), jsonEncodeField (copy)
	local Plan = makePlan(Impl, ParseFieldsResult, Resolve)
	
	function Impl.new(p21)
		-- upvalues: sharedNew (upval), Plan (copy)
		return (sharedNew(Plan, p21))
	end
	
	function Impl.decode(p21)
		-- upvalues: sharedDecode (upval), Plan (copy)
		return (sharedDecode(Plan, p21))
	end
	
	function Impl.jsonDecode(p21)
		-- upvalues: sharedJsonDecode (upval), Plan (copy)
		return (sharedJsonDecode(Plan, p21))
	end
	
	function Impl.encode(p21)
		-- upvalues: sharedEncode (upval), Plan (copy)
		return (sharedEncode(Plan, p21))
	end
	
	function Impl.jsonEncode(p21)
		-- upvalues: Plan (copy), eachWritten (upval), jsonEncodeField (upval)
		local t = {}
		eachWritten(Plan, p21, t, jsonEncodeField)
		
		return t
	end
end

local config4 = {
	new = true,
	decode = true,
	jsonDecode = true,
	encode = true,
	jsonEncode = true
}

local function makeEnum(ParseEnumResult)
	local Names = {}
	local Numbers = {}
	
	for _, value in ParseEnumResult do
		local Name = value.name
		local Number = value.number
		Numbers[Name] = Number
		
		if Names[Number] == nil then
			Names[Number] = Name
		end
	end
	return {
		fromNumber = function(p21)
			-- upvalues: Names (copy)
			return Names[p21]
		end,
		toNumber = function(p21)
			-- upvalues: Numbers (copy)
			local Number = Numbers[p21]
			
			return if Number == nil then p21 else Number
		end,
		fromName = function(p21)
			-- upvalues: Numbers (copy)
			return if Numbers[p21] == nil then nil else p21
		end
	}
end

local self = setmetatable({}, { __mode = "k" })
local self1 = setmetatable({}, { __mode = "k" })

local _ = function(p21)
	local Specs = p21.specs
	
	if Specs == nil then
		local LoadResult = p21.load()
		p21.specs = LoadResult
		p21.load = nil
		
		return LoadResult
	else
		return Specs
	end
end

local _ = function(p21, p22)
	local Resolve = p22.resolve
	
	if Resolve == nil then
		local Aliases = p22.aliases
		local t = {}
		
		local function Resolve1(Text: string)
			-- upvalues: t (copy), Aliases (copy), p21 (copy)
			local v36 = t[Text]
			
			if v36 == nil then
				local Match, Match2 = string.match(Text, "^(.-)%.([^.]+)$")
				v36 = if Match then Aliases[Match][Match2] else p21[Text]
				t[Text] = v36
			end
			return v36
		end
		
		p22.resolve = Resolve1
		
		return Resolve1
	else
		return Resolve
	end
end

local config5 = {
	__index = function(Key, p21)
		-- upvalues: self1 (copy), config4 (copy), MessageSpecModule (copy), build (copy)
		local SelfEntry = self1[Key]
		
		if SelfEntry == nil or not config4[p21] then
			return nil
		end
		local State = SelfEntry.state
		local Name = SelfEntry.name
		local SplitMessageFunction = MessageSpecModule.splitMessage
		local Specs = State.specs
		local LoadResult1 = nil
		
		if Specs == nil then
			local LoadResult = State.load()
			State.specs = LoadResult
			State.load = nil
			LoadResult1 = LoadResult
		else
			LoadResult1 = Specs
		end
		local _, SplitMessageResult2 = SplitMessageFunction(LoadResult1.messages[Name])
		build(Key, MessageSpecModule.parseFields(SplitMessageResult2), State.resolve)
		self1[Key] = nil
		setmetatable(Key, nil)
		
		return Key[p21]
	end
}
local config6 = {
	__index = function(p21, Name)
		-- upvalues: self (copy), MessageSpecModule (copy), self1 (copy), config5 (copy), makeEnum (copy)
		local SelfEntry = self[p21]
		local Specs = SelfEntry.specs
		local LoadResult1 = nil
		
		if Specs == nil then
			local LoadResult = SelfEntry.load()
			SelfEntry.specs = LoadResult
			SelfEntry.load = nil
			LoadResult1 = LoadResult
		else
			LoadResult1 = Specs
		end
		local Message = LoadResult1.messages[Name]
		
		if Message == nil then
			local EnumsEntry = LoadResult1.enums[Name]
			
			if EnumsEntry == nil then
				return nil
			else
				local MakeEnumResult = makeEnum(MessageSpecModule.parseEnum(EnumsEntry))
				rawset(p21, Name, MakeEnumResult)
				
				return MakeEnumResult
			end
		else
			if SelfEntry.resolve == nil then
				local Aliases = SelfEntry.aliases
				local t = {}
				
				function SelfEntry.resolve(Text: string)
					-- upvalues: t (copy), Aliases (copy), p21 (copy)
					local v36 = t[Text]
					
					if v36 == nil then
						local Match, Match2 = string.match(Text, "^(.-)%.([^.]+)$")
						v36 = if Match then Aliases[Match][Match2] else p21[Text]
						t[Text] = v36
					end
					return v36
				end
			end
			local Module = {}
			Module.__index = Module
			Module.descriptor = {
				name = Name,
				fullName = SelfEntry.prefix .. MessageSpecModule.splitMessage(Message)
			}
			self1[Module] = { state = SelfEntry, name = Name }
			setmetatable(Module, config5)
			rawset(p21, Name, Module)
			SelfEntry.typeRegistry.default:register(Module)
			
			return Module
		end
	end
}
local self2 = setmetatable({}, { __mode = "k" })

local _ = function(p21)
	local ExportSet = p21.exportSet
	
	if ExportSet ~= nil then
		return ExportSet
	end
	local ExportSet1 = {}
	local Specs = p21.specs
	local LoadResult1 = nil
	
	if Specs == nil then
		local LoadResult = p21.load()
		p21.specs = LoadResult
		p21.load = nil
		LoadResult1 = LoadResult
	else
		LoadResult1 = Specs
	end
	for _, _export in LoadResult1.exports do
		ExportSet1[_export] = true
	end
	p21.exportSet = ExportSet1
	
	return ExportSet1
end

local config7 = {
	__index = function(p22, p23)
		-- upvalues: self2 (copy)
		local SelfEntry = self2[p22]
		local ExportSet = SelfEntry.exportSet
		local ExportSet2 = nil
		
		if ExportSet == nil then
			local ExportSet1 = {}
			local Specs = SelfEntry.specs
			local LoadResult1 = nil
			
			if Specs == nil then
				local LoadResult = SelfEntry.load()
				SelfEntry.specs = LoadResult
				SelfEntry.load = nil
				LoadResult1 = LoadResult
			else
				LoadResult1 = Specs
			end
			for _, _export in LoadResult1.exports do
				ExportSet1[_export] = true
			end
			SelfEntry.exportSet = ExportSet1
			ExportSet2 = ExportSet1
		else
			ExportSet2 = ExportSet
		end
		if ExportSet2[p23] then
			local Message = SelfEntry.messages[p23]
			rawset(p22, p23, Message)
			
			return Message
		else
			return nil
		end
	end,
	__iter = function(p24)
		-- upvalues: self2 (copy)
		local SelfEntry = self2[p24]
		local Specs = SelfEntry.specs
		local LoadResult1 = nil
		
		if Specs == nil then
			local LoadResult = SelfEntry.load()
			SelfEntry.specs = LoadResult
			SelfEntry.load = nil
			LoadResult1 = LoadResult
		else
			LoadResult1 = Specs
		end
		for _, _export in LoadResult1.exports do
			local _ = p24[_export]
		end
		return next, p24
	end
}

function MessageRuntimeModule.module(Messages, TypeRegistry, Aliases, Prefix, Load)
	-- upvalues: self (copy), config6 (copy), config7 (copy), self2 (copy)
	local config = {
		typeRegistry = TypeRegistry,
		aliases = Aliases,
		prefix = Prefix,
		load = Load,
		messages = Messages
	}
	self[Messages] = config
	setmetatable(Messages, config6)
	local self1 = setmetatable({}, config7)
	self2[self1] = config
	
	return self1
end

return MessageRuntimeModule