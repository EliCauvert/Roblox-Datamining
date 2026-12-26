-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.7ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local String1 = LuauPolyfillModule.String
local Number = LuauPolyfillModule.Number
local RegExpModule = require(Parent1.RegExp)

local function TypeError(p1)
	return p1
end

local function encodeURIComponent(Input)
	-- upvalues: HttpService (copy)
	return HttpService:UrlEncode(Input)
end

local function strictUriEncode(Input)
	-- upvalues: HttpService (copy)
	return HttpService:UrlEncode(Input):gsub("[!'%(%)%*]", function(Text: string)
		return ("%%%x"):format(Text:byte()):upper()
	end)
end

local DecodeURIComponentModule = require(Parent.decodeURIComponent)
local SplitOnFirstModule = require(Parent.splitOnFirst)
local Callback = nil
local Callback1 = nil

local function newNumber(p1): number --[[ Line: 51 | Recovered 4 calls inlined by the compiler ]]
	return tonumber(p1) or -math.nan
end

local function encoderForArrayFormat(AssignResult)
	-- upvalues: Array (copy), Callback (ref)
	local ArrayFormat = AssignResult.arrayFormat
	
	return if ArrayFormat == "index" then function(p1)
		-- upvalues: AssignResult (copy), Array (upval), Callback (upval)
		return function(p2, p3)
			-- upvalues: AssignResult (upval), Array (upval), Callback (upval), p1 (copy)
			local CountP7 = #p2
			
			if AssignResult.skipNull and p3 == nil then
				return p2
			elseif p3 == nil then
				return Array.concat(p2, {
					table.concat({ Callback(p1, AssignResult), "[", CountP7, "]" }, "")
				})
			else
				return Array.concat(p2, {
					table.concat({
						Callback(p1, AssignResult),
						"[",
						Callback(CountP7, AssignResult),
						"]=",
						Callback(p3, AssignResult)
					}, "")
				})
			end
		end
	end elseif ArrayFormat == "bracket" then function(p1)
		-- upvalues: AssignResult (copy), Array (upval), Callback (upval)
		return function(p2, p3)
			-- upvalues: AssignResult (upval), Array (upval), Callback (upval), p1 (copy)
			if AssignResult.skipNull and p3 == nil then
				return p2
			elseif p3 == nil then
				return Array.concat(p2, { table.concat({ Callback(p1, AssignResult), "[]" }, "") })
			else
				return Array.concat(p2, {
					table.concat({
						Callback(p1, AssignResult),
						"[]=",
						Callback(p3, AssignResult)
					}, "")
				})
			end
		end
	end elseif ArrayFormat == "comma" or ArrayFormat == "separator" then function(p1)
		-- upvalues: Callback (upval), AssignResult (copy)
		return function(p2, p3)
			-- upvalues: Callback (upval), p1 (copy), AssignResult (upval)
			return if p3 == nil or #p3 == 0 then p2 elseif #p2 == 0 then {
				table.concat({
					Callback(p1, AssignResult),
					"=",
					Callback(p1, AssignResult)
				}, "")
			} else {
				table.concat({ p2, Callback(p1, AssignResult) }, AssignResult.arrayFormatSeparator)
			}
		end
	end else function(p1)
		-- upvalues: AssignResult (copy), Array (upval), Callback (upval)
		return function(p2, p3)
			-- upvalues: AssignResult (upval), Array (upval), Callback (upval), p1 (copy)
			if AssignResult.skipNull and p3 == nil then
				return p2
			elseif p3 == nil then
				return Array.concat(p2, { Callback(p1, AssignResult) })
			else
				return Array.concat(p2, {
					table.concat({
						Callback(p1, AssignResult),
						"=",
						Callback(p3, AssignResult)
					}, "")
				})
			end
		end
	end
end

local function parserForArrayFormat(AssignResult)
	-- upvalues: RegExpModule (copy), Array (copy), Callback1 (ref)
	local Entry = nil
	local ArrayFormat = AssignResult.arrayFormat
	
	return if ArrayFormat == "index" then function(Text: string, p1, p2)
		-- upvalues: Entry (ref), RegExpModule (upval)
		Entry = RegExpModule("\\[(\\d*)\\]$"):exec(Text)
		local D = Text:gsub("%[%d*%]$", "")
		
		if not Entry then
			p2[D] = p1
			
			return
		end
		if p2[D] == nil then
			p2[D] = {}
		end
		p2[D][Entry[2]] = p1
	end elseif ArrayFormat == "bracket" then function(Text: string, p1, ConcatResults)
		-- upvalues: Entry (ref), RegExpModule (upval), Array (upval)
		Entry = RegExpModule("(\\[\\])$"):exec(Text)
		local v1 = Text:gsub("%[%]$", "")
		
		if not Entry then
			ConcatResults[v1] = p1
			
			return
		end
		if ConcatResults[v1] == nil then
			ConcatResults[v1] = { p1 }
		else
			ConcatResults[v1] = Array.concat({}, ConcatResults[v1], p1)
		end
	end elseif ArrayFormat == "comma" or ArrayFormat == "separator" then function(Key, Text: string, MapResults)
		-- upvalues: AssignResult (copy), Array (upval), Callback1 (upval)
		local HasFoundAt: boolean = type(Text) == "string" and string.find(Text, AssignResult.arrayFormatSeparator, 1, true) ~= nil
		MapResults[Key] = if HasFoundAt then Array.map(Text:split(AssignResult.arrayFormatSeparator), function(p1)
			-- upvalues: Callback1 (upval), AssignResult (upval)
			return Callback1(p1, AssignResult)
		end) elseif Text == nil then nil else Callback1(Text, AssignResult)
	end else function(Key, p1, ConcatResults)
		-- upvalues: Array (upval)
		if ConcatResults[Key] == nil then
			ConcatResults[Key] = p1
		else
			ConcatResults[Key] = Array.concat({}, ConcatResults[Key], p1)
		end
	end
end

local function validateArrayFormatSeparator(ArrayFormatSeparator: string) --[[ Line: 207 | Recovered 2 calls inlined by the compiler ]]
	if type(ArrayFormatSeparator) ~= "string" or #ArrayFormatSeparator ~= 1 then
		error("arrayFormatSeparator must be single character string")
	end
end

Callback = function(Count, AssignResult)
	-- upvalues: strictUriEncode (copy), encodeURIComponent (copy)
	if not AssignResult.encode then
		return Count
	elseif AssignResult.strict then
		return strictUriEncode(Count)
	else
		return encodeURIComponent(Count)
	end
end

Callback1 = function(p1, AssignResult)
	-- upvalues: DecodeURIComponentModule (copy)
	if AssignResult.decode then
		return DecodeURIComponentModule(p1)
	else
		return p1
	end
end

local function keysSorter(KeysResult)
	-- upvalues: Array (copy), keysSorter (copy), Object (copy), newNumber (copy)
	if Array.isArray(KeysResult) then
		return Array.sort(KeysResult)
	elseif type(KeysResult) == "table" then
		return Array.map(Array.sort(keysSorter(Object.keys(KeysResult)), function(p1, p2): number
			-- upvalues: newNumber (upval)
			return newNumber(p1) - newNumber(p2)
		end), function(p1)
			-- upvalues: KeysResult (copy)
			return KeysResult[p1]
		end)
	else
		return KeysResult
	end
end

local function removeHash(Text: string): string
	local A: number = Text:find("#")
	
	if A ~= nil then
		Text = Text:sub(1, A - 1)
	end
	return Text
end

local function getHash(Text: string): string
	local Segment = ""
	local A: number = Text:find("#")
	
	if A ~= nil then
		Segment = Text:sub(A)
	end
	return Segment
end

local function parseValue(Text, AssignResult)
	-- upvalues: Number (copy), String1 (copy), newNumber (copy)
	if AssignResult.parseNumbers and not Number.isNaN(newNumber(Text)) and type(Text) == "string" and String1.trim(Text) ~= "" then
		Text = newNumber(Text)
		
		return Text
	end
	if AssignResult.parseBooleans and Text ~= nil and (string.lower(Text) == "true" or string.lower(Text) == "false") then
		Text = string.lower(Text) == "true"
	end
	return Text
end

local function parse(Segment, p1)
	-- upvalues: Object (copy), parserForArrayFormat (copy), String1 (copy), SplitOnFirstModule (copy), Callback1 (ref), parseValue (copy), Array (copy), Boolean (copy), keysSorter (copy), validateArrayFormatSeparator (copy)
	local AssignResult = Object.assign({
		decode = true,
		sort = true,
		arrayFormat = "none",
		arrayFormatSeparator = ",",
		parseNumbers = false,
		parseBooleans = false
	}, p1)
	local ArrayFormatSeparator = AssignResult.arrayFormatSeparator
	validateArrayFormatSeparator(ArrayFormatSeparator)
	local ParserForArrayFormatResult: (any, any, any) -> () = parserForArrayFormat(AssignResult)
	local T = {}
	
	if type(Segment) ~= "string" then
		return T
	end
	local Replaced = string.gsub(String1.trim(Segment), "^[%?#&]", "")
	
	if Replaced == "" then
		return T
	end
	for i, Value in Replaced:split("&") do
		local v1 = SplitOnFirstModule(if AssignResult.decode then string.gsub(Value, "%+", " ") else Value, "=")
		local v2 = v1[1]
		local v3 = v1[2]
		
		if v3 ~= nil and AssignResult.arrayFormat ~= "comma" then
			v3 = Callback1(v3, AssignResult)
		end
		ParserForArrayFormatResult(Callback1(v2, AssignResult), v3, T)
	end
	for i in T do
		local Entry = T[i]
		
		if type(Entry) ~= "table" then
			T[i] = parseValue(Entry, AssignResult)
			continue
		end
		for i1 in Entry do
			Entry[i1] = parseValue(Entry[i1], AssignResult)
		end
	end
	if AssignResult.sort == false then
		return T
	else
		local SortResult = if AssignResult.sort == true then Array.sort(Object.keys(T)) else Array.sort(Object.keys(T), AssignResult.sort)
		
		return Array.reduce(SortResult, function(p2, Key)
			-- upvalues: T (copy), Boolean (upval), Array (upval), keysSorter (upval)
			local Entry = T[Key]
			
			if Boolean.toJSBoolean(Entry) and type(Entry) == "table" and not Array.isArray(Entry) then
				p2[Key] = keysSorter(Entry)
				
				return p2
			else
				p2[Key] = Entry
				
				return p2
			end
		end, {})
	end
end

local Module = {
	extract = function(Text: string): string
		local A: number = Text:find("#")
		
		if A ~= nil then
			Text = Text:sub(1, A - 1)
		end
		local v4: number? = Text:find("?", 1, true)
		
		if v4 == nil then
			return ""
		else
			return Text:sub(v4 + 1)
		end
	end,
	parse = parse,
	stringify = function(Tbl, p2): string
		-- upvalues: Object (copy), encoderForArrayFormat (copy), Array (copy), Callback (ref), validateArrayFormatSeparator (copy)
		if not Tbl then
			return ""
		end
		local AssignResult = Object.assign({
			encode = true,
			strict = true,
			arrayFormat = "none",
			arrayFormatSeparator = ","
		}, p2)
		local ArrayFormatSeparator = AssignResult.arrayFormatSeparator
		validateArrayFormatSeparator(ArrayFormatSeparator)
		local EncoderForArrayFormatResult = encoderForArrayFormat(AssignResult)
		local KeysResult = Object.keys((table.clone(Tbl)))
		
		if AssignResult.sort ~= false then
			Array.sort(KeysResult, AssignResult.sort)
		end
		return table.concat(Array.filter(Array.map(KeysResult, function(p3)
			-- upvalues: Tbl (copy), Callback (upval), AssignResult (ref), Array (upval), EncoderForArrayFormatResult (copy)
			local Entry = Tbl[p3]
			
			if Entry == nil then
				return Callback(p3, AssignResult)
			elseif Array.isArray(Entry) then
				return table.concat(Array.reduce(Entry, EncoderForArrayFormatResult(p3), {}), "&")
			else
				return Callback(p3, AssignResult) + "=" + Callback(Entry, AssignResult)
			end
		end), function(p3): boolean
			return p3.length > 0
		end), "&")
	end,
	parseUrl = function(p2, p3)
		-- upvalues: parse (copy)
		local T = {}
		local Text: string = p2
		local A: number = Text:find("#")
		
		if A ~= nil then
			Text = Text:sub(1, A - 1)
		end
		T.url = Text:split("?")[1] or ""
		local Text1: string = p2
		local B: number = Text1:find("#")
		
		if B ~= nil then
			Text1 = Text1:sub(1, B - 1)
		end
		local v4: number? = Text1:find("?", 1, true)
		T.query = parse(if v4 == nil then "" else Text1:sub(v4 + 1), p3)
		
		return T
	end
}

function Module.stringifyUrl(p2, p3): string
	-- upvalues: Module (copy), Object (copy)
	local Url = p2.url
	local A: number = Url:find("#")
	
	if A ~= nil then
		Url = Url:sub(1, A - 1)
	end
	local v4 = Url:split("?")[1] or ""
	local ParseResult = Module.parse((Module.extract(p2.url)))
	local Url1: string = p2.url
	local Segment = ""
	local B: number = Url1:find("#")
	
	if B ~= nil then
		Segment = Url1:sub(B)
	end
	local StringifyResult = Module.stringify(Object.assign(ParseResult, p2.query), p3)
	
	if StringifyResult then
		StringifyResult = ("?%s"):format(StringifyResult)
	end
	return ("%s%s%s"):format(v4, StringifyResult, Segment)
end

return Module