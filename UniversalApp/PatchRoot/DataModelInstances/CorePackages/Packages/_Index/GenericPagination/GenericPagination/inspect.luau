-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.4ms ]]

local Callback = tostring
local Data = {
	_VERSION = "inspect.lua 3.1.0",
	_URL = "http://github.com/kikito/inspect.lua",
	_DESCRIPTION = "human-readable representations of tables",
	_LICENSE = "\t  MIT LICENSE\n\n\t  Copyright (c) 2013 Enrique García Cota\n\n\t  Permission is hereby granted, free of charge, to any person obtaining a\n\t  copy of this software and associated documentation files (the\n\t  \"Software\"), to deal in the Software without restriction, including\n\t  without limitation the rights to use, copy, modify, merge, publish,\n\t  distribute, sublicense, and/or sell copies of the Software, and to\n\t  permit persons to whom the Software is furnished to do so, subject to\n\t  the following conditions:\n\n\t  The above copyright notice and this permission notice shall be included\n\t  in all copies or substantial portions of the Software.\n\n\t  THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS\n\t  OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF\n\t  MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.\n\t  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY\n\t  CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,\n\t  TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE\n\t  SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.\n\t",
	KEY = setmetatable({}, {
		__tostring = function(): string
			return "inspect.KEY"
		end
	}),
	METATABLE = setmetatable({}, {
		__tostring = function(): string
			return "inspect.METATABLE"
		end
	})
}

local function rawpairs(p1)
	return next, p1, nil
end

local function smartQuote(Text: string): string --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	return if Text:match("\"") and not Text:match("'") then "'" .. Text .. "'" else "\"" .. Text:gsub("\"", "\\\"") .. "\""
end

local Map = {
	["\a"] = "\\a",
	["\b"] = "\\b",
	["\f"] = "\\f",
	["\n"] = "\\n",
	["\r"] = "\\r",
	["\t"] = "\\t",
	["\11"] = "\\v"
}
local T = {}

for i = 0, 31 do
	local Character = string.char(i)
	
	if not Map[Character] then
		Map[Character] = "\\" .. i
		T[Character] = string.format("\\%03d", i)
	end
end
local function escape(Text: string) --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), Map (copy)
	return (Text:gsub("\\", "\\\\"):gsub("(%c)%f[0-9]", T):gsub("%c", Map))
end

local function isIdentifier(p1) --[[ Line: 80 | Recovered 1 call inlined by the compiler ]]
	return type(p1) == "string" and p1:match("^[_%a][_%a%d]*$")
end

local function isSequenceKey(Value: number, p1): boolean
	return type(Value) == "number" and (Value >= 1 and Value <= p1) and math.floor(Value) == Value
end

local Config = {
	number = 1,
	boolean = 2,
	string = 3,
	table = 4,
	["function"] = 5,
	userdata = 6,
	thread = 7
}

local function sortKeys(A, B): boolean
	-- upvalues: Config (copy)
	local ValueType = type(A)
	local ValueType1 = type(B)
	
	if ValueType == ValueType1 and (ValueType == "string" or ValueType == "number") then
		return A < B
	else
		local Setting = Config[ValueType]
		local Setting1 = Config[ValueType1]
		
		return if Setting and Setting1 then Config[ValueType] < Config[ValueType1] elseif Setting then true else not Setting1 and ValueType < ValueType1
	end
end

local function getSequenceLength(p1): number --[[ Line: 122 | Recovered 1 call inlined by the compiler ]]
	local Count = 1
	local RawValue = rawget(p1, Count)
	while RawValue ~= nil do
		Count += 1
		RawValue = rawget(p1, Count)
	end
	return Count - 1
end

local function getNonSequentialKeys(Key)
	-- upvalues: sortKeys (copy), getSequenceLength (copy)
	local List = {}
	local Index = 0
	local SequenceLength: number = getSequenceLength(Key)
	
	for i, _ in next, Key do
		if not (type(i) == "number" and (i >= 1 and (i <= SequenceLength and math.floor(i) == i))) then
			Index += 1
			List[Index] = i
		end
	end
	table.sort(List, sortKeys)
	
	return List, Index, SequenceLength
end

local function countTableAppearances(Key, p2)
	-- upvalues: countTableAppearances (copy)
	local p3 = p2 or {}
	
	if type(Key) == "table" then
		if p3[Key] then
			p3[Key] += 1
		else
			p3[Key] = 1
			
			for i, Value in next, Key do
				countTableAppearances(i, p3)
				countTableAppearances(Value, p3)
			end
			countTableAppearances(getmetatable(Key), p3)
			
			return p3
		end
	end
	return p3
end

local function _(p4)
	local T = {}
	local CountP11 = #p4
	
	for i = 1, CountP11 do
		T[i] = p4[i]
	end
	return T, CountP11
end

local function makePath(p5, ...)
	local List = { ... }
	local T = {}
	local CountP12 = #p5
	
	for i = 1, CountP12 do
		T[i] = p5[i]
	end
	for i = 1, #List do
		T[CountP12 + i] = List[i]
	end
	return T
end

local function processRecursive(Callback, Key, p6, p7)
	-- upvalues: processRecursive (copy), makePath (copy), Data (copy)
	if Key == nil then
		return nil
	end
	if p7[Key] then
		return p7[Key]
	end
	local CallbackResult = Callback(Key, p6)
	
	if type(CallbackResult) == "table" then
		local T = {}
		p7[Key] = T
		
		for i, Value in next, CallbackResult do
			local ProcessRecursiveResult = processRecursive(Callback, i, makePath(p6, i, Data.KEY), p7)
			
			if ProcessRecursiveResult ~= nil then
				T[ProcessRecursiveResult] = processRecursive(Callback, Value, makePath(p6, ProcessRecursiveResult), p7)
			end
		end
		local ProcessRecursiveResult = processRecursive(Callback, getmetatable(CallbackResult), makePath(p6, Data.METATABLE), p7)
		
		if type(ProcessRecursiveResult) ~= "table" then
			ProcessRecursiveResult = nil
		end
		setmetatable(T, ProcessRecursiveResult)
		CallbackResult = T
	end
	return CallbackResult
end

local T1 = {}
local Metatable = { __index = T1 }

function T1.puts(p8, ...)
	local List = { ... }
	local Buffer = p8.buffer
	local CountBuffer = #Buffer
	
	for i = 1, #List do
		CountBuffer += 1
		Buffer[CountBuffer] = List[i]
	end
end

function T1.down(p9, Callback: () -> ())
	p9.level += 1
	Callback()
	p9.level -= 1
end

function T1.tabify(p9)
	p9:puts(p9.newline, string.rep(p9.indent, p9.level))
end

function T1.alreadyVisited(p9, Key): boolean
	return p9.ids[Key] ~= nil
end

function T1.getId(p9, Key)
	-- upvalues: Callback (copy)
	local Id = p9.ids[Key]
	
	if not Id then
		local ValueType = type(Key)
		Id = (p9.maxIds[ValueType] or 0) + 1
		p9.maxIds[ValueType] = Id
		p9.ids[Key] = Id
	end
	return (Callback(Id))
end

function T1.putKey(p9, p10)
	-- upvalues: isIdentifier (copy)
	if isIdentifier(p10) then
		return p9:puts(p10)
	else
		p9:puts("[")
		p9:putValue(p10)
		p9:puts("]")
	end
end

function T1.putTable(p9, Key)
	-- upvalues: Data (copy), Callback (copy), getNonSequentialKeys (copy)
	if Key == Data.KEY or Key == Data.METATABLE then
		p9:puts((Callback(Key)))
		
		return
	end
	if p9:alreadyVisited(Key) then
		p9:puts("<table ", p9:getId(Key), ">")
		
		return
	end
	if p9.depth <= p9.level then
		p9:puts("{...}")
		
		return
	end
	if p9.tableAppearances[Key] > 1 then
		p9:puts("<", p9:getId(Key), ">")
	end
	local NonSequentialKeys, NonSequentialKeys2, NonSequentialKeys3 = getNonSequentialKeys(Key)
	local Meta = getmetatable(Key)
	p9:puts("{")
	p9:down(function()
		-- upvalues: NonSequentialKeys3 (copy), p9 (copy), Key (copy), NonSequentialKeys2 (copy), NonSequentialKeys (copy), Meta (copy)
		local Count = 0
		
		for i = 1, NonSequentialKeys3 do
			if Count > 0 then
				p9:puts(",")
			end
			p9:puts(" ")
			p9:putValue(Key[i])
			Count += 1
		end
		for i1 = 1, NonSequentialKeys2 do
			local NonSequentialKey = NonSequentialKeys[i1]
			
			if Count > 0 then
				p9:puts(",")
			end
			p9:tabify()
			p9:putKey(NonSequentialKey)
			p9:puts(" = ")
			p9:putValue(Key[NonSequentialKey])
			Count += 1
		end
		if type(Meta) == "table" then
			if Count > 0 then
				p9:puts(",")
			end
			p9:tabify()
			p9:puts("<metatable> = ")
			p9:putValue(Meta)
		end
	end)
	
	if NonSequentialKeys2 > 0 or type(Meta) == "table" then
		p9:tabify()
	elseif NonSequentialKeys3 > 0 then
		p9:puts(" ")
	end
	p9:puts("}")
end

function T1.putValue(p10, Key: string)
	-- upvalues: T (copy), Map (copy), Callback (copy), escape (copy), smartQuote (copy)
	local ValueType = type(Key)
	
	if ValueType == "string" then
		local EscapeResult: string = escape(Key)
		p10:puts(smartQuote(EscapeResult))
		
		return
	end
	if ValueType == "number" or ValueType == "boolean" or ValueType == "nil" or ValueType == "cdata" or ValueType == "ctype" then
		p10:puts((Callback(Key)))
		
		return
	end
	if ValueType == "table" then
		p10:putTable(Key)
	else
		p10:puts("<", ValueType, " ", p10:getId(Key), ">")
	end
end

function Data.inspect(Key, p10): string
	-- upvalues: processRecursive (copy), countTableAppearances (copy), Metatable (copy)
	local p11 = p10 or {}
	local Depth = p11.depth or math.huge
	local Newline = p11.newline or "\n"
	local Indent = p11.indent or "  "
	local Process = p11.process
	
	if Process then
		Key = processRecursive(Process, Key, {}, {})
	end
	local Meta = setmetatable({
		level = 0,
		depth = Depth,
		buffer = {},
		ids = {},
		maxIds = {},
		newline = Newline,
		indent = Indent,
		tableAppearances = countTableAppearances(Key)
	}, Metatable)
	Meta:putValue(Key)
	
	return table.concat(Meta.buffer)
end

setmetatable(Data, {
	__call = function(_, ...)
		-- upvalues: Data (copy)
		return Data.inspect(...)
	end
})

return Data