-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.4ms ]]

local Parent = script.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array
local RegExpModule = require(Parent.RegExp)

local function TypeError(p1)
	return p1
end

local Callback = nil
local Callback1 = nil

local function lexer(Text: string)
	local List = {}
	local Index1 = 1
	
	local function preIncrement_i(p1)
		-- upvalues: Index1 (ref)
		Index1 += 1
		
		return p1
	end
	
	local function getChar(StartIndex: number): string --[[ Line: 77 | Recovered 15 calls inlined by the compiler ]]
		-- upvalues: Text (copy)
		return (string.sub(Text, StartIndex, StartIndex))
	end
	
	local Length = string.len(Text)
	local NewIndex = nil
	while Index1 <= Length do
		local Char: string = getChar(Index1)
		
		if Char == "*" or Char == "+" or Char == "?" then
			local Index2: number = Index1
			Index1 += 1
			table.insert(List, {
				type = "MODIFIER",
				index = Index1,
				value = getChar(Index2)
			})
		elseif Char == "\\" then
			local Index3: number = Index1
			Index1 += 1
			local Index4: number = Index1
			Index1 += 1
			table.insert(List, {
				type = "ESCAPED_CHAR",
				index = Index3,
				value = getChar(Index4)
			})
		elseif Char == "{" then
			local Index5: number = Index1
			Index1 += 1
			table.insert(List, { type = "OPEN", index = Index1, value = getChar(Index5) })
		elseif Char == "}" then
			local Index6: number = Index1
			Index1 += 1
			table.insert(List, { type = "CLOSE", index = Index1, value = getChar(Index6) })
		elseif Char == ":" then
			local Text1 = ""
			local Index = Index1 + 1
			
			local function preIncrement_j(p1)
				-- upvalues: Index (ref)
				Index += 1
				
				return p1
			end
			while Index <= Length do
				local ByteValue = string.byte(Text, Index)
				
				if not (ByteValue >= 48 and ByteValue <= 57 or ByteValue >= 65 and ByteValue <= 90 or ByteValue >= 97 and ByteValue <= 122 or ByteValue == 95) then break end
				local Index7: number = Index
				Index += 1
				Text1 ..= getChar(Index7)
			end
			if Text1 == "" then
				error((("Missing parameter name at %d"):format(Index1)))
			end
			table.insert(List, { type = "NAME", index = Index1, value = Text1 })
			Index1 = Index
		elseif Char == "(" then
			local Count = 1
			local Text2 = ""
			NewIndex = Index1 + 1
			local NewIndex1: number = NewIndex
			
			if getChar(NewIndex1) == "?" then
				error((("Pattern cannot start with \"?\" at %d"):format(NewIndex)))
			end
			local function preIncrement_j1(p1)
				-- upvalues: NewIndex (ref)
				NewIndex += 1
				
				return p1
			end
			while NewIndex <= Length do
				local NewIndex2: number = NewIndex
				
				if getChar(NewIndex2) == "\\" then
					local NewIndex3: number = NewIndex
					NewIndex += 1
					local NewIndex4: number = NewIndex
					NewIndex += 1
					Text2 ..= getChar(NewIndex3) .. getChar(NewIndex4)
				end
				local NewIndex5: number = NewIndex
				
				if getChar(NewIndex5) == ")" then
					Count -= 1
					
					if Count == 0 then
						NewIndex += 1
						break
					end
				else
					local A: number = NewIndex
					
					if getChar(A) == "(" then
						Count += 1
						local NewNewIndex = NewIndex + 1
						
						if getChar(NewNewIndex) ~= "?" then
							error((("Capturing groups are not allowed at %d"):format(NewIndex)))
						end
					end
				end
				local NewIndex6: number = NewIndex
				NewIndex += 1
				Text2 ..= getChar(NewIndex6)
			end
			if Count ~= 0 then
				error((("Unbalanced pattern at %d"):format(Index1)))
			end
			if Text2 == "" then
				error((("Missing pattern at %d"):format(Index1)))
			end
			table.insert(List, { type = "PATTERN", index = Index1, value = Text2 })
			Index1 = NewIndex
		else
			local Index8: number = Index1
			Index1 += 1
			table.insert(List, { type = "CHAR", index = Index1, value = getChar(Index8) })
		end
	end
	table.insert(List, { type = "END", value = "", index = Index1 })
	
	return List
end

local Module = {
	parse = function(p1, p2)
		-- upvalues: lexer (copy), Callback (ref)
		local p3 = p2 or {}
		local LexerResult = lexer(p1)
		local Prefixes = if p3.prefixes == nil or p3.prefixes == "" then "./" else p3.prefixes
		local Formatted = string.format("[^%s]+?", Callback(p3.delimiter or "/#?"))
		local List = {}
		local Count = 0
		local Index = 1
		local Text = ""
		
		local function preIncrement_i(p4)
			-- upvalues: Index (ref)
			Index += 1
			
			return p4
		end
		
		local function preIncrement_key(p4)
			-- upvalues: Count (ref)
			Count += 1
			
			return p4
		end
		
		local function tryConsume(Type1) --[[ Line: 282 | Recovered 14 calls inlined by the compiler ]]
			-- upvalues: Index (ref), LexerResult (copy)
			if Index <= #LexerResult and LexerResult[Index].type == Type1 then
				local Index1: number = Index
				Index += 1
				
				return LexerResult[Index1].value
			else
				return nil
			end
		end
		
		local function mustConsume(Str)
			-- upvalues: Index (ref), LexerResult (copy), tryConsume (copy)
			local TryConsumeResult = tryConsume(Str)
			if TryConsumeResult ~= nil then
				return TryConsumeResult
			end
			local LexerResultEntry = LexerResult[Index]
			
			if LexerResultEntry == nil then
				error((("Expected token %s, got nil"):format(Str)))
			end
			error((("Unexpected %s at %d, expected %s"):format(LexerResultEntry.type, LexerResultEntry.index, Str)))
		end
		
		local function consumeText(): string
			-- upvalues: Index (ref), LexerResult (copy), tryConsume (copy)
			local Text = ""
			local Char = tryConsume("CHAR")
			if not Char then
				Char = tryConsume("ESCAPED_CHAR")
			end
			while Char and Char ~= "" do
				Text ..= Char
				local Char1 = tryConsume("CHAR")
				if not Char1 then
					Char1 = tryConsume("ESCAPED_CHAR")
				end
				Char = Char1
			end
			return Text
		end
		while Index <= #LexerResult do
			local Char = tryConsume("CHAR")
			local Name = tryConsume("NAME")
			local Pattern1 = tryConsume("PATTERN")
			if Name and Name ~= "" or Pattern1 and Pattern1 ~= "" then
				local Pattern = Char or ""
				
				if string.find(Prefixes, Pattern) == nil then
					Text ..= Pattern
					Pattern = ""
				end
				if Text ~= nil and Text ~= "" then
					table.insert(List, Text)
					Text = ""
				end
				local Name1: number = Name
				
				if Name == nil or Name == "" then
					Name1 = Count
					Count += 1
				end
				local Data = {
					suffix = "",
					name = Name1,
					prefix = Pattern,
					pattern = if Pattern1 == nil or Pattern1 == "" then Formatted else Pattern1
				}
				local Modifier = tryConsume("MODIFIER")
				Data.modifier = Modifier or ""
				table.insert(List, Data)
			else
				local EscapedChar = Char
				
				if not EscapedChar then
					EscapedChar = tryConsume("ESCAPED_CHAR")
				end
				if EscapedChar and EscapedChar ~= "" then
					Text ..= EscapedChar
				else
					if Text and Text ~= "" then
						table.insert(List, Text)
						Text = ""
					end
					local Open = tryConsume("OPEN")
					if Open and Open ~= "" then
						local ConsumeTextResult: string = consumeText()
						local Name2 = tryConsume("NAME")
						local Name21 = Name2 or ""
						local Pattern2 = tryConsume("PATTERN")
						local Pattern2_1 = Pattern2 or ""
						local ConsumeTextResult1: string = consumeText()
						mustConsume("CLOSE")
						
						if Name21 == "" and Pattern2_1 ~= "" then
							Name21 = Count
							Count += 1
						end
						if Name21 ~= "" and Name21 ~= 0 and (Pattern2_1 == nil or Pattern2_1 == "") then
							Pattern2_1 = Formatted
						end
						local Data = {
							name = Name21,
							pattern = Pattern2_1,
							prefix = ConsumeTextResult,
							suffix = ConsumeTextResult1
						}
						local Modifier = tryConsume("MODIFIER")
						Data.modifier = Modifier or ""
						table.insert(List, Data)
					else
						mustConsume("END")
					end
				end
			end
		end
		return List
	end
}

function Module.compile(p4, p5)
	-- upvalues: Module (copy)
	return Module.tokensToFunction(Module.parse(p4, p5), p5)
end

function Module.tokensToFunction(ParseResult, p4)
	-- upvalues: Callback1 (ref), Array (copy), RegExpModule (copy)
	if p4 == nil then
		p4 = {}
	end
	local CallbackResult = Callback1(p4)
	local Encode = p4.encode or function(p5)
		return p5
	end
	local Validate = p4.validate
	
	if Validate == nil then
		Validate = true
	end
	local MapResult = Array.map(ParseResult, function(p5)
		-- upvalues: RegExpModule (upval), CallbackResult (copy)
		if type(p5) == "table" then
			return RegExpModule(("^(?:%s)$"):format(p5.pattern), CallbackResult)
		else
			return nil
		end
	end)
	
	return function(p5): string
		-- upvalues: ParseResult (copy), Array (upval), Encode (copy), Validate (ref), MapResult (copy)
		local Text = ""
		
		for i, Value in ParseResult do
			if type(Value) == "string" then
				Text ..= Value
				continue
			end
			local v1 = if p5 then p5[tostring(Value.name)] else nil
			local IsModifierMatch: boolean = Value.modifier == "?" or Value.modifier == "*"
			local IsModifierMatch1: boolean = Value.modifier == "*" or Value.modifier == "+"
			
			if Array.isArray(v1) then
				if not IsModifierMatch1 then
					error((("Expected \"%s\" to not repeat, but got an array"):format(Value.name)))
				end
				if #v1 == 0 then
					if not IsModifierMatch then
						error((("Expected \"%s\" to not be empty"):format(Value.name)))
					else
						continue
					end
				end
				for _, Value1 in v1 do
					local EncodeResult = Encode(Value1, Value)
					
					if Validate and not MapResult[i]:test(EncodeResult) then
						error((("Expected all \"%s\" to match \"%s\", but got \"%s\""):format(Value.name, Value.pattern, EncodeResult)))
					end
					Text ..= Value.prefix .. EncodeResult .. Value.suffix
				end
			else
				local ValueType = type(v1)
				
				if ValueType == "string" or ValueType == "number" then
					local EncodeResult = Encode(tostring(v1), Value)
					
					if Validate and not MapResult[i]:test(EncodeResult) then
						error((("Expected \"%s\" to match \"%s\", but got \"%s\""):format(Value.name, Value.pattern, EncodeResult)))
					end
					Text ..= Value.prefix .. EncodeResult .. Value.suffix
				elseif not IsModifierMatch then
					error((("Expected \"%s\" to be %s"):format(tostring(Value.name), if IsModifierMatch1 then "an array" else "a string")))
				end
			end
		end
		return Text
	end
end

function Module.match(p6, p7)
	-- upvalues: Module (copy)
	local T = {}
	
	return Module.regexpToFunction(Module.pathToRegexp(p6, T, p7), T, p7)
end

function Module.regexpToFunction(PathToRegexpResult, p6, p7)
	-- upvalues: Array (copy)
	if p7 == nil then
		p7 = {}
	end
	local Decode = p7.decode or function(p8)
		return p8
	end
	
	return function(p8)
		-- upvalues: PathToRegexpResult (copy), p6 (copy), Array (upval), Decode (copy)
		local ExecResult = PathToRegexpResult:exec(p8)
		
		if not ExecResult then
			return false
		end
		local ExecResultEntry = ExecResult[1]
		local Index = ExecResult.index or 0
		local Params = {}
		
		for i = 2, ExecResult.n do
			if ExecResult[i] ~= nil then
				local v2 = p6[i - 1]
				
				if v2.modifier == "*" or v2.modifier == "+" then
					Params[v2.name] = Array.map(string.split(ExecResult[i], v2.prefix .. v2.suffix), function(p9)
						-- upvalues: Decode (upval), v2 (copy)
						return Decode(p9, v2)
					end)
				else
					Params[v2.name] = Decode(ExecResult[i], v2)
				end
			end
		end
		return { path = ExecResultEntry, index = Index, params = Params }
	end
end

Callback = function(Text: string): string
	return string.gsub(Text, "[%.%+%*%?=%^!:${}%(%)%[%]|/\\]", function(Match): string
		return "\\" .. Match
	end)
end

Callback1 = function(p8): string
	return if p8 and p8.sensitive then "" else "i"
end

local function arrayToRegexp(p8, p9, p10)
	-- upvalues: Array (copy), Module (copy), RegExpModule (copy), Callback1 (ref)
	return RegExpModule(("(?:%s)"):format(table.concat(Array.map(p8, function(p11)
		-- upvalues: Module (upval), p9 (copy), p10 (copy)
		return Module.pathToRegexp(p11, p9, p10).source
	end), "|")), Callback1(p10))
end

local function stringToRegexp(p8, p9, p10)
	-- upvalues: Module (copy)
	return Module.tokensToRegexp(Module.parse(p8, p10), p9, p10)
end

function Module.tokensToRegexp(ParseResult, List, p8)
	-- upvalues: Callback (ref), RegExpModule (copy), Callback1 (ref)
	local T = if p8 == nil then {} else p8
	local Strict = T.strict
	
	if Strict == nil then
		Strict = false
	end
	local Start = T.start
	
	if Start == nil then
		Start = true
	end
	local End = T.end_
	
	if End == nil then
		End = true
	end
	local Encode = T.encode or function(p9)
		return p9
	end
	local Text: string = if T.endsWith then ("[%s]|$"):format(Callback(T.endsWith or "")) else "$"
	local Text1: string = ("[%s]"):format(Callback(T.delimiter or "/#?"))
	local Text2: string = if Start then "^" else ""
	
	for _, Value in ParseResult do
		if type(Value) == "string" then
			Text2 ..= Callback(Encode(Value))
		else
			local CallbackResult = Callback(Encode(Value.prefix))
			local CallbackResult1 = Callback(Encode(Value.suffix))
			
			if not Value.pattern or Value.pattern == "" then
				Text2 ..= ("(?:%s%s)%s"):format(CallbackResult, CallbackResult1, Value.modifier)
				continue
			end
			if List then
				table.insert(List, Value)
			end
			if (not CallbackResult or CallbackResult == "") and (not CallbackResult1 or CallbackResult1 == "") then
				Text2 ..= ("(%s)%s"):format(Value.pattern, Value.modifier)
			elseif Value.modifier == "+" or Value.modifier == "*" then
				Text2 ..= ("(?:%s((?:%s)(?:%s%s(?:%s))*)%s)%s"):format(CallbackResult, Value.pattern, CallbackResult1, CallbackResult, Value.pattern, CallbackResult1, if Value.modifier == "*" then "?" else "")
			else
				Text2 ..= ("(?:%s(%s)%s)%s"):format(CallbackResult, Value.pattern, CallbackResult1, Value.modifier)
			end
		end
	end
	if End then
		if not Strict then
			Text2 ..= ("%s?"):format(Text1)
		end
		if T.endsWith and T.endsWith ~= "" then
			Text2 ..= ("(?=%s)"):format(Text)
		else
			Text2 ..= "$"
		end
	else
		local ParseResultEntry: string = ParseResult[#ParseResult]
		local HasFoundAt: boolean = if type(ParseResultEntry) == "string" then string.find(Text1, ParseResultEntry:sub(-1)) ~= nil else ParseResultEntry == nil
		
		if not Strict then
			Text2 ..= string.format("(?:%s(?=%s))?", Text1, Text)
		end
		if not HasFoundAt then
			Text2 ..= string.format("(?=%s|%s)", Text1, Text)
		end
	end
	return RegExpModule(Text2, Callback1(T))
end

function Module.pathToRegexp(p9, p10, p11)
	-- upvalues: Array (copy), arrayToRegexp (copy), stringToRegexp (copy)
	if Array.isArray(p9) then
		return arrayToRegexp(p9, p10, p11)
	else
		return stringToRegexp(p9, p10, p11)
	end
end

return Module