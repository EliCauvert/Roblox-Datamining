local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local String1 = LuauPolyfillModule.String
local StringReplaceFunction = require(Parent.stringUtils).stringReplace
local RegExpModule = require(Parent1.RegExp)
local ConstantsModule = require(Parent.constants)
local UtilsModule = require(Parent.utils)
local MAXLENGTH = ConstantsModule.MAX_LENGTH
local POSIXREGEXSOURCE = ConstantsModule.POSIX_REGEX_SOURCE
local REGEXNONSPECIALCHARS = ConstantsModule.REGEX_NON_SPECIAL_CHARS
local REGEXSPECIALCHARSBACKREF = ConstantsModule.REGEX_SPECIAL_CHARS_BACKREF
local REPLACEMENTS = ConstantsModule.REPLACEMENTS

local function expandRange(p1, AssignResult)
	-- upvalues: Array (copy), RegExpModule (copy), UtilsModule (copy)
	if typeof(AssignResult.expandRange) == "function" then
		return AssignResult.expandRange(table.unpack(p1), AssignResult)
	else
		Array.sort(p1)
		local Text: string = ("[%s]"):format(Array.join(p1, "-"))
		
		return if pcall(function()
			-- upvalues: RegExpModule (upval), Text (copy)
			RegExpModule(Text)
		end) then Text else Array.join(Array.map(p1, function(p2)
			-- upvalues: UtilsModule (upval)
			return UtilsModule.escapeRegex(p2)
		end), "..")
	end
end

local function _(p1, p2): string
	return ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format(p1, p2, p2)
end

local Callback = nil
local self = setmetatable({}, {
	__call = function(_, p1, p2)
		-- upvalues: Callback (ref)
		return Callback(p1, p2)
	end
})

Callback = function(p1: string, p2)
	-- upvalues: Error1 (copy), REPLACEMENTS (copy), Object (copy), MAXLENGTH (copy), Boolean (copy), UtilsModule (copy), ConstantsModule (copy), String1 (copy), RegExpModule (copy), self (copy), StringReplaceFunction (copy), REGEXSPECIALCHARSBACKREF (copy), POSIXREGEXSOURCE (copy), Array (copy), expandRange (copy), REGEXNONSPECIALCHARS (copy)
	if typeof(p1) ~= "string" then
		error(Error1.new("TypeError: Expected a string"))
	end
	local REPLACEMENT = REPLACEMENTS[p1] or p1
	local AssignResult = Object.assign({}, p2)
	local Smallest = if typeof(AssignResult.maxLength) == "number" then math.min(MAXLENGTH, AssignResult.maxLength) else MAXLENGTH
	local CountREPLACEMENT = #REPLACEMENT
	
	if Smallest < CountREPLACEMENT then
		error(Error1.new(("SyntaxError: Input length: %s, exceeds maximum allowed length: %s"):format(tostring(CountREPLACEMENT), (tostring(Smallest)))))
	end
	local config = {
		type = "bos",
		value = "",
		output = AssignResult.prepend or ""
	}
	local List = { config }
	local v1: string = if Boolean.toJSBoolean(AssignResult.capture) then "" else "?:"
	local GlobCharsResult = ConstantsModule.globChars((UtilsModule.isWindows(p2)))
	local ExtglobCharsResult = ConstantsModule.extglobChars(GlobCharsResult)
	local DOTLITERAL = GlobCharsResult.DOT_LITERAL
	local PLUSLITERAL = GlobCharsResult.PLUS_LITERAL
	local SLASHLITERAL = GlobCharsResult.SLASH_LITERAL
	local ONECHAR = GlobCharsResult.ONE_CHAR
	local DOTSSLASH = GlobCharsResult.DOTS_SLASH
	local NODOT = GlobCharsResult.NO_DOT
	local NODOTSLASH = GlobCharsResult.NO_DOT_SLASH
	local NODOTSSLASH = GlobCharsResult.NO_DOTS_SLASH
	local QMARK = GlobCharsResult.QMARK
	local QMARKNODOT = GlobCharsResult.QMARK_NO_DOT
	local STAR = GlobCharsResult.STAR
	local STARTANCHOR = GlobCharsResult.START_ANCHOR
	
	local function _(p3): string
		-- upvalues: v1 (copy), STARTANCHOR (copy), Boolean (upval), DOTSSLASH (copy), DOTLITERAL (copy)
		return ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(p3.dot) then DOTSSLASH else DOTLITERAL)
	end
	
	local NODOT1 = if Boolean.toJSBoolean(AssignResult.dot) then "" else NODOT
	local QMARK1 = if Boolean.toJSBoolean(AssignResult.dot) then QMARK else QMARKNODOT
	local Text = if AssignResult.bash == true then ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL) else STAR
	
	if Boolean.toJSBoolean(AssignResult.capture) then
		Text = ("(%s)"):format(Text)
	end
	if typeof(AssignResult.noext) == "boolean" then
		AssignResult.noextglob = AssignResult.noext
	end
	local config1 = {
		index = 0,
		start = 1,
		consumed = "",
		output = "",
		prefix = "",
		backtrack = false,
		negated = false,
		brackets = 0,
		braces = 0,
		parens = 0,
		quotes = 0,
		globstar = false,
		input = REPLACEMENT,
		dot = AssignResult.dot == true,
		tokens = List
	}
	local RemovePrefixResult: string = UtilsModule.removePrefix(REPLACEMENT, config1)
	local CountRemovePrefixResult = #RemovePrefixResult
	local List1 = {}
	local List2 = {}
	local List3 = {}
	local Prev2 = config
	local Value1 = nil
	
	local _ = function(): boolean
		-- upvalues: config1 (copy), CountRemovePrefixResult (ref)
		return config1.index == CountRemovePrefixResult
	end
	
	function config1.peek(p3): string
		-- upvalues: RemovePrefixResult (ref), config1 (copy)
		local v2 = if p3 == nil then 1 else p3
		
		return (string.sub(RemovePrefixResult, config1.index + v2, config1.index + v2))
	end
	
	local PeekFunction = config1.peek
	
	function config1.advance(): string
		-- upvalues: config1 (copy), RemovePrefixResult (ref)
		config1.index += 1
		
		return string.sub(RemovePrefixResult, config1.index, config1.index) or ""
	end
	
	local AdvanceFunction = config1.advance
	
	local _ = function(): string
		-- upvalues: RemovePrefixResult (ref), config1 (copy)
		return (string.sub(RemovePrefixResult, config1.index + 1))
	end
	
	local _ = function(p3, p4)
		-- upvalues: config1 (copy)
		local P13 = p4 or 0
		config1.consumed ..= p3 or ""
		config1.index += P13
	end
	
	local _ = function(p3)
		-- upvalues: config1 (copy)
		config1.output ..= if p3.output == nil then p3.value else p3.output
		config1.consumed ..= p3.value or ""
		config1.index += 0
	end
	
	local function negate(): boolean
		-- upvalues: PeekFunction (copy), AdvanceFunction (copy), config1 (copy)
		local Count = 1
		while PeekFunction() == "!" and (PeekFunction(2) ~= "(" or PeekFunction(3) == "?") do
			AdvanceFunction()
			config1.start += 1
			Count += 1
		end
		if Count % 2 == 0 then
			return false
		else
			config1.negated = true
			config1.start += 1
			
			return true
		end
	end
	
	local _ = function(Key)
		-- upvalues: config1 (copy), List3 (copy)
		config1[Key] += 1
		table.insert(List3, Key)
	end
	
	local _ = function(Key)
		-- upvalues: config1 (copy), List3 (copy)
		config1[Key] -= 1
		table.remove(List3)
	end
	
	local function push(Type)
		-- upvalues: Prev2 (ref), config1 (copy), List1 (copy), String1 (upval), Text (ref), Boolean (upval), List (copy)
		if Prev2.type == "globstar" then
			local IsComma: boolean = config1.braces > 0 and (Type.type == "comma" or Type.type == "brace")
			local IsExtglob = Type.extglob == true or (if #List1 == 0 then #List1 else Type.type == "pipe" or Type.type == "paren")
			
			if Type.type ~= "slash" and Type.type ~= "paren" and not IsComma and not IsExtglob then
				config1.output = String1.slice(config1.output, 0, -#Prev2.output)
				Prev2.type = "star"
				Prev2.value = "*"
				Prev2.output = Text
				config1.output ..= Prev2.output
			end
		end
		if #List1 ~= 0 and Type.type ~= "paren" then
			local Entry = List1[#List1]
			Entry.inner ..= Type.value
		end
		if Boolean.toJSBoolean(Type.value) or Boolean.toJSBoolean(Type.output) then
			config1.output ..= if Type.output == nil then Type.value else Type.output
			config1.consumed ..= Type.value or ""
			config1.index += 0
		end
		if Prev2 == nil or Prev2.type ~= "text" or Type.type ~= "text" then
			Type.prev = Prev2
			table.insert(List, Type)
			Prev2 = Type
			
			return
		else
			local Prev = Prev2
			Prev.value ..= Type.value
			Prev2.output = (Prev2.output or "") .. Type.value
		end
	end
	
	local function extglobOpen(p3, Value)
		-- upvalues: Object (upval), ExtglobCharsResult (copy), Prev2 (ref), config1 (copy), Boolean (upval), AssignResult (copy), List3 (copy), push (copy), ONECHAR (copy), AdvanceFunction (copy), List1 (copy)
		local AssignResult1 = Object.assign({}, ExtglobCharsResult[Value], { conditions = 1, inner = "" })
		AssignResult1.prev = Prev2
		AssignResult1.parens = config1.parens
		AssignResult1.output = config1.output
		local Text = (if Boolean.toJSBoolean(AssignResult.capture) then "(" else "") .. AssignResult1.open
		config1.parens += 1
		table.insert(List3, "parens")
		push({
			type = p3,
			value = Value,
			output = if Boolean.toJSBoolean(config1.output) then "" else ONECHAR
		})
		push({
			type = "paren",
			extglob = true,
			value = AdvanceFunction(),
			output = Text
		})
		table.insert(List1, AssignResult1)
	end
	
	local function extglobClose(Removed)
		-- upvalues: Boolean (upval), AssignResult (copy), Text (ref), v1 (copy), STARTANCHOR (copy), DOTSSLASH (copy), DOTLITERAL (copy), config1 (copy), CountRemovePrefixResult (ref), RegExpModule (upval), RemovePrefixResult (ref), self (upval), Object (upval), p2 (copy), push (copy), Value1 (ref), List3 (copy)
		local Text1 = Removed.close .. (if Boolean.toJSBoolean(AssignResult.capture) then ")" else "")
		
		if Removed.type == "negate" then
			local Text2 = if Removed.inner ~= nil and #Removed.inner > 1 and Removed.inner:find("/", 1, true) ~= nil then ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL) else Text
			
			if Text2 ~= Text or (config1.index == CountRemovePrefixResult or RegExpModule("^\\)+$"):test((string.sub(RemovePrefixResult, config1.index + 1)))) then
				Removed.close = (")$))%s"):format(Text2)
				Text1 = Removed.close
			end
			if Removed.inner:find("*", 1, true) ~= nil then
				local Segment = string.sub(RemovePrefixResult, config1.index + 1)
				
				if Segment and RegExpModule("^\\.[^\\\\/.]+$"):test(Segment) then
					Removed.close = (")%s)%s)"):format(self(Segment, Object.assign({}, p2, { fastpaths = false })).output, Text2)
					Text1 = Removed.close
				end
			end
			if Removed.prev.type == "bos" then
				config1.negatedExtglob = true
			end
		end
		push({
			type = "paren",
			extglob = true,
			value = Value1,
			output = Text1
		})
		config1.parens -= 1
		table.remove(List3)
	end
	
	if AssignResult.fastpaths == false or RegExpModule("(^[*!]|[/()[\\]{}\"])"):test(RemovePrefixResult) then
		while true do
			local Enabled = config1.index == CountRemovePrefixResult
			if Enabled then break end
			Enabled = AdvanceFunction
			Enabled = Enabled()
			Value1 = Enabled
			
			if Value1 == "\0" then continue end
			if Value1 == "\\" then
				Enabled = PeekFunction
				Enabled = Enabled()
				
				if Enabled == "/" and AssignResult.bash ~= true or (Enabled == "." or Enabled == ";") then continue end
				if not Boolean.toJSBoolean(Enabled) then
					Value1 ..= "\\"
					push({ type = "text", value = Value1 })
					continue
				end
				Enabled = RegExpModule
				Enabled = Enabled("^\\\\+")
				Enabled = Enabled:exec((string.sub(RemovePrefixResult, config1.index + 1)))
				local NoEnabled: boolean = Enabled == nil or #Enabled[1] <= 2
				
				if not NoEnabled then
					local Count = #Enabled[1]
					config1.index += Count
					NoEnabled = Count % 2 == 0
				end
				if not NoEnabled then
					Value1 ..= "\\"
				end
				if AssignResult.unescape == true then
					Value1 = AdvanceFunction()
				else
					Value1 ..= AdvanceFunction()
				end
				if config1.brackets == 0 then
					push({ type = "text", value = Value1 })
					continue
				end
			end
			Enabled = config1.brackets
			
			if Enabled > 0 then
				if Value1 == "]" then
					Enabled = Prev2.value
					local IsEnabledMatch = Enabled == "["
					
					if not IsEnabledMatch then
						Enabled = Prev2.value
						IsEnabledMatch = Enabled == "[^"
					end
					if IsEnabledMatch then
						Enabled = AssignResult.posix
						local IsNotEnabled: boolean = Enabled == false or Value1 ~= ":"
						
						if not IsNotEnabled then
							Enabled = String1
							Enabled = Enabled.slice
							Enabled = Enabled(Prev2.value, 1)
							IsNotEnabled = Enabled:find("[", 1, true) == nil
						end
						local v2: boolean = IsNotEnabled
						
						if not v2 then
							Prev2.posix = true
							v2 = Enabled:find(":", 1, true) == nil
						end
						if not v2 then
							local v3: number = String1.lastIndexOf(Prev2.value, "[")
							local SliceResult = String1.slice(Prev2.value, 1, v3)
							local POSIXREGEXSOURCEEntry = POSIXREGEXSOURCE[String1.slice(Prev2.value, v3 + 2)]
							
							if POSIXREGEXSOURCEEntry then
								Prev2.value = SliceResult .. POSIXREGEXSOURCEEntry
								config1.backtrack = true
								AdvanceFunction()
								
								if not Boolean.toJSBoolean(config.output) and Array.indexOf(List, Prev2) == 2 then
									config.output = ONECHAR
									continue
								end
								continue
							end
						end
						repeat
							repeat
								if Value1 == "[" then
									Enabled = PeekFunction
									Enabled = Enabled()
									
									if Enabled ~= ":" then
										Enabled = "\\%s"
										Enabled = Enabled:format(Value1)
										Value1 = Enabled
									end
								end
								if Value1 ~= "-" then break end
								Enabled = PeekFunction
								Enabled = Enabled()
								
								if Enabled ~= "]" then break end
							until true
							if Value1 ~= "]" then break end
							Enabled = Prev2.value
							local IsEnabledMatch1 = Enabled == "["
							
							if not IsEnabledMatch1 then
								Enabled = Prev2.value
								IsEnabledMatch1 = Enabled == "[^"
							end
							if not IsEnabledMatch1 then break end
							Enabled = "\\%s"
							Enabled = Enabled:format(Value1)
							Value1 = Enabled
						until true
						Enabled = AssignResult.posix
						
						if Enabled == true and Value1 == "!" then
							Enabled = Prev2.value
							
							if Enabled == "[" then
								Value1 = "^"
							end
						end
						Enabled = Prev2.value .. Value1
						Prev2.value = Enabled
						Enabled = { value = Value1 }
						config1.output ..= if Enabled.output == nil then Enabled.value else Enabled.output
						config1.consumed ..= Enabled.value or ""
						config1.index += 0
						continue
					end
				end
			end
			Enabled = config1.quotes
			
			if Enabled == 1 and Value1 ~= "\"" then
				Enabled = UtilsModule
				Enabled = Enabled.escapeRegex
				Enabled = Enabled(Value1)
				Value1 = Enabled
				Enabled = Prev2.value .. Value1
				Prev2.value = Enabled
				Enabled = { value = Value1 }
				config1.output ..= if Enabled.output == nil then Enabled.value else Enabled.output
				config1.consumed ..= Enabled.value or ""
				config1.index += 0
			elseif Value1 == "\"" then
				Enabled = if config1.quotes == 1 then 0 else 1
				config1.quotes = Enabled
				Enabled = AssignResult.keepQuotes
				
				if Enabled == true then
					Enabled = push
					Enabled({ type = "text", value = Value1 })
				end
			elseif Value1 == "(" then
				Enabled = config1.parens
				Enabled += 1
				config1.parens = Enabled
				Enabled = table.insert
				Enabled(List3, "parens")
				Enabled = push
				Enabled({ type = "paren", value = Value1 })
			elseif Value1 == ")" then
				Enabled = config1.parens
				
				if Enabled == 0 then
					Enabled = AssignResult.strictBrackets
					
					if Enabled == true then
						Enabled = error
						Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("opening", "(", "(")))
					end
				end
				Enabled = List1[#List1]
				
				if Enabled == nil or config1.parens ~= Enabled.parens + 1 then
					push({
						type = "paren",
						value = Value1,
						output = if Boolean.toJSBoolean(config1.parens) then ")" else "\\)"
					})
					config1.parens -= 1
					table.remove(List3)
				else
					extglobClose((table.remove(List1)))
				end
			elseif Value1 == "[" then
				Enabled = AssignResult.nobracket
				local IsEnabled = Enabled == true
				
				if not IsEnabled then
					Enabled = string.sub
					Enabled = Enabled(RemovePrefixResult, config1.index + 1)
					Enabled = Enabled:find("]", 1, true)
					IsEnabled = Enabled == nil
				end
				if IsEnabled then
					Enabled = AssignResult.nobracket
					
					if Enabled ~= true then
						Enabled = AssignResult.strictBrackets
						
						if Enabled == true then
							Enabled = error
							Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("closing", "]", "]")))
						end
					end
					Enabled = "\\%s"
					Enabled = Enabled:format(Value1)
					Value1 = Enabled
				else
					Enabled = config1.brackets
					Enabled += 1
					config1.brackets = Enabled
					Enabled = table.insert
					Enabled(List3, "brackets")
				end
				Enabled = push
				Enabled({ type = "bracket", value = Value1 })
			elseif Value1 == "]" then
				Enabled = AssignResult.nobracket
				
				if Enabled ~= true then
					if Prev2 ~= nil then
						Enabled = Prev2.type
						
						if Enabled == "bracket" then
							Enabled = #Prev2.value
							
							if Enabled == 1 then
								Enabled = push
								Enabled({
									type = "text",
									value = Value1,
									output = ("\\%s"):format(Value1)
								})
								continue
							end
						end
					end
					Enabled = config1.brackets
					
					if Enabled == 0 then
						Enabled = AssignResult.strictBrackets
						
						if Enabled == true then
							Enabled = error
							Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("opening", "[", "[")))
						end
						Enabled = push
						Enabled({
							type = "text",
							value = Value1,
							output = ("\\%s"):format(Value1)
						})
					else
						Enabled = config1.brackets
						Enabled -= 1
						config1.brackets = Enabled
						Enabled = table.remove
						Enabled(List3)
						Enabled = String1
						Enabled = Enabled.slice
						Enabled = Enabled(Prev2.value, 2)
						
						if Prev2.posix ~= true and Enabled:sub(1, 1) == "^" and Enabled:find("/", 1, true) == nil then
							Value1 = ("/%s"):format(Value1)
						end
						Prev2.value ..= Value1
						local config2 = { value = Value1 }
						config1.output ..= if config2.output == nil then config2.value else config2.output
						config1.consumed ..= config2.value or ""
						config1.index += 0
						
						if AssignResult.literalBrackets == false or UtilsModule.hasRegexChars(Enabled) then continue end
						Enabled = UtilsModule
						Enabled = Enabled.escapeRegex
						Enabled = Enabled(Prev2.value)
						config1.output = String1.slice(config1.output, 1, -#Prev2.value)
						
						if AssignResult.literalBrackets == true then
							config1.output ..= Enabled
							Prev2.value = Enabled
						else
							Prev2.value = ("(%s%s|%s)"):format(v1, Enabled, Prev2.value)
							config1.output ..= Prev2.value
						end
						continue
					end
					continue
				end
			else
				if Value1 == "{" then
					Enabled = AssignResult.nobrace
					
					if Enabled ~= true then
						Enabled = config1.braces
						Enabled += 1
						config1.braces = Enabled
						Enabled = table.insert
						Enabled(List3, "braces")
						Enabled = {
							type = "brace",
							output = "(",
							value = Value1,
							outputIndex = #config1.output,
							tokensIndex = #config1.tokens
						}
						table.insert(List2, Enabled)
						push(Enabled)
						continue
					end
				end
				if Value1 == "}" then
					Enabled = List2[#List2]
					
					if AssignResult.nobrace == true or not Boolean.toJSBoolean(Enabled) then
						push({ type = "text", value = Value1, output = Value1 })
					else
						local Output = ")"
						
						if Enabled.dots == true then
							local SliceResult1 = Array.slice(List)
							local List4 = {}
							
							for i = #SliceResult1, 1, -1 do
								table.remove(List)
								
								if SliceResult1[i].type == "brace" then break end
								if SliceResult1[i].type ~= "dots" then
									table.insert(List4, 1, SliceResult1[i].value)
								end
							end
							Output = expandRange(List4, AssignResult)
							config1.backtrack = true
						end
						if Enabled.comma ~= true and Enabled.dots ~= true then
							local SliceResult2 = String1.slice(config1.output, 1, Enabled.outputIndex)
							local SliceResult3 = Array.slice(config1.tokens, Enabled.tokensIndex)
							Enabled.output = "\\{"
							Enabled.value = Enabled.output
							Output = "\\}"
							Value1 = Output
							config1.output = SliceResult2
							
							for _, value in ipairs(SliceResult3) do
								config1.output ..= if Boolean.toJSBoolean(value.output) then value.output else value.value
							end
						end
						push({ type = "brace", value = Value1, output = Output })
						config1.braces -= 1
						table.remove(List3)
						table.remove(List2)
						continue
					end
				elseif Value1 == "|" then
					Enabled = #List1
					
					if Enabled > 0 then
						Enabled = List1[#List1]
						Enabled.conditions += 1
					end
					Enabled = push
					Enabled({ type = "text", value = Value1 })
				elseif Value1 == "," then
					Enabled = Value1
					local Entry = List2[#List2]
					
					if Boolean.toJSBoolean(Entry) and List3[#List3] == "braces" then
						Entry.comma = true
						Enabled = "|"
					end
					push({ type = "comma", value = Value1, output = Enabled })
				elseif Value1 == "/" then
					Enabled = Prev2.type
					
					if Enabled == "dot" then
						Enabled = config1.index
						
						if Enabled == config1.start + 1 then
							Enabled = config1.index + 1
							config1.start = Enabled
							Enabled = ""
							config1.consumed = Enabled
							Enabled = ""
							config1.output = Enabled
							Enabled = table.remove
							Enabled(List)
							Prev2 = config
							continue
						end
					end
					Enabled = push
					Enabled({ type = "slash", value = Value1, output = SLASHLITERAL })
				elseif Value1 == "." then
					Enabled = config1.braces
					
					if Enabled > 0 then
						Enabled = Prev2.type
						
						if Enabled == "dot" then
							Enabled = Prev2.value
							
							if Enabled == "." then
								Prev2.output = DOTLITERAL
							end
							Enabled = List2[#List2]
							Prev2.type = "dots"
							Prev2.output ..= Value1
							Prev2.value ..= Value1
							Enabled.dots = true
							continue
						end
					end
					Enabled = config1.braces + config1.parens
					
					if Enabled == 0 then
						Enabled = Prev2.type
						local IsBos = Enabled == "bos"
						
						if not IsBos then
							Enabled = Prev2.type
							IsBos = Enabled == "slash"
						end
						if not IsBos then
							Enabled = push
							Enabled({ type = "text", value = Value1, output = DOTLITERAL })
							continue
						end
					end
					Enabled = push
					Enabled({ type = "dot", value = Value1, output = DOTLITERAL })
				elseif Value1 == "?" then
					Enabled = Boolean
					Enabled = Enabled.toJSBoolean
					Enabled = Enabled(Prev2) and Prev2.value == "("
					
					if Enabled or (AssignResult.noextglob == true or (PeekFunction() ~= "(" or PeekFunction(2) == "?")) then
						if Boolean.toJSBoolean(Prev2) and Prev2.type == "paren" then
							Enabled = PeekFunction
							Enabled = Enabled()
							local Text1: string = Value1
							
							if Enabled == "<" and not UtilsModule.supportsLookbehinds() then
								error(Error1.new("Node.js v10 or higher is required for regex lookbehinds"))
							end
							if Prev2.value == "(" and not RegExpModule("[!=<:]"):test(Enabled) or Enabled == "<" and not RegExpModule("<([!=]|\\w+>)"):test((string.sub(RemovePrefixResult, config1.index + 1))) then
								Text1 = ("\\%s"):format(Value1)
							end
							push({ type = "text", value = Value1, output = Text1 })
						elseif AssignResult.dot == true or Prev2.type ~= "slash" and Prev2.type ~= "bos" then
							push({ type = "qmark", value = Value1, output = QMARK })
						else
							push({ type = "qmark", value = Value1, output = QMARKNODOT })
						end
					else
						extglobOpen("qmark", Value1)
					end
				else
					if Value1 == "!" then
						Enabled = AssignResult.noextglob
						
						if Enabled ~= true then
							Enabled = PeekFunction
							Enabled = Enabled()
							
							if Enabled == "(" then
								Enabled = PeekFunction
								Enabled = Enabled(2)
								
								if Enabled == "?" then
									Enabled = RegExpModule
									Enabled = Enabled("[!=<:]")
									Enabled = Enabled:test(PeekFunction(3))
									
									if Enabled then
										Enabled = AssignResult.nonegate
										
										if Enabled ~= true then
											Enabled = config1.index
											
											if Enabled == 1 then
												Enabled = negate
												Enabled()
												continue
											end
										end
									end
								end
								Enabled = extglobOpen
								Enabled("negate", Value1)
								continue
							end
						end
					end
					if Value1 == "+" then
						Enabled = AssignResult.noextglob
						
						if Enabled ~= true then
							Enabled = PeekFunction
							Enabled = Enabled()
							
							if Enabled == "(" then
								Enabled = PeekFunction
								Enabled = Enabled(2)
								
								if Enabled ~= "?" then
									Enabled = extglobOpen
									Enabled("plus", Value1)
									continue
								end
							end
						end
						if Prev2 ~= nil then
							Enabled = Prev2.value
							
							if Enabled == "(" then
								Enabled = push
								Enabled({ type = "plus", value = Value1, output = PLUSLITERAL })
								continue
							end
						end
						Enabled = AssignResult.regex
						
						if Enabled ~= false then
							if Prev2 ~= nil then
								Enabled = Prev2.type
								
								if Enabled ~= "bracket" then
									Enabled = Prev2.type
									local IsParen = Enabled == "paren"
									
									if not IsParen then
										Enabled = Prev2.type
										IsParen = Enabled == "brace"
									end
									if not IsParen then
										Enabled = config1.parens
										
										if Enabled <= 0 then
											Enabled = push
											Enabled({ type = "plus", value = PLUSLITERAL })
											continue
										end
									end
								end
								Enabled = push
								Enabled({ type = "plus", value = Value1 })
								continue
							end
						end
					elseif Value1 == "@" then
						Enabled = AssignResult.noextglob
						
						if Enabled ~= true then
							Enabled = PeekFunction
							Enabled = Enabled()
							
							if Enabled == "(" then
								Enabled = PeekFunction
								Enabled = Enabled(2)
								
								if Enabled ~= "?" then
									Enabled = push
									Enabled({ type = "at", extglob = true, output = "", value = Value1 })
									continue
								end
							end
						end
						Enabled = push
						Enabled({ type = "text", value = Value1 })
					elseif Value1 == "*" then
						if Prev2 ~= nil then
							Enabled = Prev2.type
							local IsGlobstar = Enabled == "globstar"
							
							if not IsGlobstar then
								Enabled = Prev2.star
								IsGlobstar = Enabled == true
							end
							if IsGlobstar then
								Enabled = "star"
								Prev2.type = Enabled
								Enabled = true
								Prev2.star = Enabled
								Enabled = Prev2.value .. Value1
								Prev2.value = Enabled
								Prev2.output = Text
								Enabled = true
								config1.backtrack = Enabled
								Enabled = true
								config1.globstar = Enabled
								Enabled = Value1
								config1.consumed ..= Enabled or ""
								config1.index += 0
								continue
							end
						end
						Enabled = string.sub
						Enabled = Enabled(RemovePrefixResult, config1.index + 1)
						
						if Boolean.toJSBoolean(AssignResult.noextglob ~= true and RegExpModule("^\\([^?]"):test(Enabled)) then
							extglobOpen("star", Value1)
						elseif Prev2.type == "star" then
							if AssignResult.noglobstar == true then
								config1.consumed ..= Value1 or ""
								config1.index += 0
							else
								local Prev = Prev2.prev
								local Prev1 = Prev.prev
								local IsSlash: boolean = Prev.type == "slash" or Prev.type == "bos"
								local IsStar = if Boolean.toJSBoolean(Prev1) then Prev1.type == "star" or Prev1.type == "globstar" else Prev1
								
								if AssignResult.bash == true and (not IsSlash or Enabled:sub(1, 1) ~= nil and Enabled:sub(1, 1) ~= "/") then
									push({ type = "star", output = "", value = Value1 })
								else
									local IsComma: boolean = config1.braces > 0 and (Prev.type == "comma" or Prev.type == "brace")
									local IsPipe: boolean = #List1 > 0 and (Prev.type == "pipe" or Prev.type == "paren")
									
									if IsSlash or Prev.type == "paren" or (IsComma or IsPipe) then
										while String1.slice(Enabled, 1, 4) == "/**" do
											local Segment: string = RemovePrefixResult:sub(config1.index + 4, config1.index + 4)
											
											if Boolean.toJSBoolean(Segment) and Segment ~= "/" then break end
											Enabled = String1.slice(Enabled, 4)
											config1.consumed ..= "/**"
											config1.index += 3
										end
										if Prev.type == "bos" and config1.index == CountRemovePrefixResult then
											Prev2.type = "globstar"
											Prev2.value ..= Value1
											Prev2.output = ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL)
											config1.output = Prev2.output
											config1.globstar = true
											config1.consumed ..= Value1 or ""
											config1.index += 0
										elseif Prev.type == "slash" and Prev.prev.type ~= "bos" and not Boolean.toJSBoolean(IsStar) and config1.index == CountRemovePrefixResult then
											config1.output = String1.slice(config1.output, 1, -#(Prev.output .. Prev2.output))
											Prev.output = ("(?:%s"):format(Prev.output)
											Prev2.type = "globstar"
											Prev2.output = ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL) .. (if AssignResult.strictSlashes then ")" else "|$)")
											Prev2.value ..= Value1
											config1.globstar = true
											config1.output ..= Prev.output .. Prev2.output
											config1.consumed ..= Value1 or ""
											config1.index += 0
										elseif Prev.type == "slash" and (Prev.prev.type ~= "bos" and Enabled:sub(1, 1) == "/") then
											local v4: string = if Enabled:sub(2, 2) == nil then "" else "|$"
											config1.output = String1.slice(config1.output, 1, -#(Prev.output .. Prev2.output))
											Prev.output = ("(?:%s"):format(Prev.output)
											Prev2.type = "globstar"
											Prev2.output = ("%s%s|%s%s)"):format(("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL), SLASHLITERAL, SLASHLITERAL, v4)
											Prev2.value ..= Value1
											config1.output ..= Prev.output .. Prev2.output
											config1.globstar = true
											config1.consumed ..= Value1 .. AdvanceFunction() or ""
											config1.index += 0
											push({ type = "slash", value = "/", output = "" })
										elseif Prev.type == "bos" and Enabled:sub(1, 1) == "/" then
											Prev2.type = "globstar"
											Prev2.value ..= Value1
											Prev2.output = ("(?:^|%s|%s%s)"):format(SLASHLITERAL, ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL), SLASHLITERAL)
											config1.output = Prev2.output
											config1.globstar = true
											config1.consumed ..= Value1 .. AdvanceFunction() or ""
											config1.index += 0
											push({ type = "slash", value = "/", output = "" })
										else
											config1.output = String1.slice(config1.output, 1, -#Prev2.output)
											Prev2.type = "globstar"
											Prev2.output = ("(%s(?:(?!%s%s).)*?)"):format(v1, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL)
											Prev2.value ..= Value1
											config1.output ..= Prev2.output
											config1.globstar = true
											config1.consumed ..= Value1 or ""
											config1.index += 0
										end
									else
										push({ type = "star", output = "", value = Value1 })
									end
								end
							end
						else
							Enabled = { type = "star", value = Value1, output = Text }
							
							if AssignResult.bash == true then
								Enabled.output = ".*?"
								
								if Prev2.type == "bos" or Prev2.type == "slash" then
									Enabled.output = NODOT1 .. Enabled.output
								end
								push(Enabled)
							elseif Prev2 == nil or Prev2.type ~= "bracket" and Prev2.type ~= "paren" or AssignResult.regex ~= true then
								if config1.index == config1.start or Prev2.type == "slash" or Prev2.type == "dot" then
									if Prev2.type == "dot" then
										config1.output ..= NODOTSLASH
										Prev2.output ..= NODOTSLASH
									elseif AssignResult.dot == true then
										config1.output ..= NODOTSSLASH
										Prev2.output ..= NODOTSSLASH
									else
										config1.output ..= NODOT1
										Prev2.output ..= NODOT1
									end
									if PeekFunction() ~= "*" then
										config1.output ..= ONECHAR
										Prev2.output ..= ONECHAR
									end
								end
								push(Enabled)
							else
								Enabled.output = Value1
								push(Enabled)
							end
						end
					else
						if Value1 == "$" or Value1 == "^" then
							Enabled = "\\%s"
							Enabled = Enabled:format(Value1)
							Value1 = Enabled
						end
						Enabled = string.match
						Enabled = Enabled(string.sub(RemovePrefixResult, config1.index + 1), REGEXNONSPECIALCHARS)
						
						if Enabled ~= nil then
							Value1 ..= Enabled
							config1.index += #Enabled
						end
						push({ type = "text", value = Value1 })
					end
				end
			end
		end
		while true do
			local Enabled: number = config1.brackets
			if Enabled <= 0 then break end
			Enabled = AssignResult.strictBrackets
			
			if Enabled == true then
				Enabled = error
				Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("closing", "]", "]")))
			end
			Enabled = UtilsModule
			Enabled = Enabled.escapeLast
			Enabled = Enabled(config1.output, "[")
			config1.output = Enabled
			Enabled = config1.brackets
			Enabled -= 1
			config1.brackets = Enabled
			Enabled = table.remove
			Enabled(List3)
		end
		while true do
			local Enabled: number = config1.parens
			if Enabled <= 0 then break end
			Enabled = AssignResult.strictBrackets
			
			if Enabled == true then
				Enabled = error
				Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("closing", ")", ")")))
			end
			Enabled = UtilsModule
			Enabled = Enabled.escapeLast
			Enabled = Enabled(config1.output, "(")
			config1.output = Enabled
			Enabled = config1.parens
			Enabled -= 1
			config1.parens = Enabled
			Enabled = table.remove
			Enabled(List3)
		end
		while true do
			local Enabled: number = config1.braces
			if Enabled <= 0 then break end
			Enabled = AssignResult.strictBrackets
			
			if Enabled == true then
				Enabled = error
				Enabled(Error1.new("SyntaxError: " .. ("Missing %s: \"%s\" - use \"\\%s\" to match literal characters"):format("closing", "}", "}")))
			end
			Enabled = UtilsModule
			Enabled = Enabled.escapeLast
			Enabled = Enabled(config1.output, "{")
			config1.output = Enabled
			Enabled = config1.braces
			Enabled -= 1
			config1.braces = Enabled
			Enabled = table.remove
			Enabled(List3)
		end
		local Enabled = AssignResult.strictSlashes
		
		if Enabled ~= true then
			Enabled = Prev2.type
			local IsStar = Enabled == "star"
			
			if not IsStar then
				Enabled = Prev2.type
				IsStar = Enabled == "bracket"
			end
			if IsStar then
				Enabled = push
				Enabled({
					type = "maybe_slash",
					value = "",
					output = ("%s?"):format(SLASHLITERAL)
				})
			end
		end
		Enabled = config1.backtrack
		
		if Enabled == true then
			Enabled = ""
			config1.output = Enabled
			Enabled = ipairs
			
			for _, value1 in Enabled(config1.tokens) do
				config1.output ..= if value1.output == nil then value1.value else value1.output
				
				if value1.suffix then
					config1.output ..= value1.suffix
				end
			end
		end
		return config1
	else
		local Enabled = false
		local StringReplaceResult = StringReplaceFunction(RemovePrefixResult, REGEXSPECIALCHARSBACKREF, function(p3, Text1, p4, Text2, p5, p6)
			-- upvalues: Enabled (ref), Boolean (upval), QMARK (copy), QMARK1 (copy), DOTLITERAL (copy), Text (ref)
			if Text2 == "\\" then
				Enabled = true
				
				return p3
			else
				return if Text2 == "?" then if Boolean.toJSBoolean(Text1) then Text1 .. Text2 .. (if p5 == nil then "" else string.rep(QMARK, #p5)) elseif p6 == 0 then QMARK1 .. (if p5 == nil then "" else string.rep(QMARK, #p5)) else string.rep(QMARK, #p4) elseif Text2 == "." then string.rep(DOTLITERAL, #p4) elseif Text2 == "*" then if Boolean.toJSBoolean(Text1) then Text1 .. Text2 .. (if p5 == nil then "" else Text) else Text elseif Boolean.toJSBoolean(Text1) then p3 else ("\\%s"):format(p3)
			end
		end)
		
		if Enabled == true then
			if AssignResult.unescape == true then
				error("not implemented")
			else
				error("not implemented")
			end
		end
		if StringReplaceResult == RemovePrefixResult and AssignResult.contains == true then
			config1.output = RemovePrefixResult
			
			return config1
		else
			config1.output = UtilsModule.wrapOutput(StringReplaceResult, config1, p2)
			
			return config1
		end
	end
end

function self.fastpaths(p3, p4)
	-- upvalues: Object (copy), MAXLENGTH (copy), Error1 (copy), Boolean (copy), REPLACEMENTS (copy), UtilsModule (copy), ConstantsModule (copy), RegExpModule (copy)
	local AssignResult = Object.assign({}, p4)
	local Smallest = if typeof(AssignResult.maxLength) == "number" then math.min(MAXLENGTH, AssignResult.maxLength) else MAXLENGTH
	local CountP27 = #p3
	
	if Smallest < CountP27 then
		error(Error1.new(("SyntaxError: Input length: %s, exceeds maximum allowed length: %s"):format(tostring(CountP27), (tostring(Smallest)))))
	end
	local REPLACEMENT = Boolean.toJSBoolean(REPLACEMENTS[p3]) and REPLACEMENTS[p3] or p3
	local GlobCharsResult = ConstantsModule.globChars((UtilsModule.isWindows(p4)))
	local DOTLITERAL = GlobCharsResult.DOT_LITERAL
	local SLASHLITERAL = GlobCharsResult.SLASH_LITERAL
	local ONECHAR = GlobCharsResult.ONE_CHAR
	local DOTSSLASH = GlobCharsResult.DOTS_SLASH
	local NODOT = GlobCharsResult.NO_DOT
	local NODOTS = GlobCharsResult.NO_DOTS
	local NODOTSSLASH = GlobCharsResult.NO_DOTS_SLASH
	local STAR = GlobCharsResult.STAR
	local STARTANCHOR = GlobCharsResult.START_ANCHOR
	local NODOTS1 = if Boolean.toJSBoolean(AssignResult.dot) then NODOTS else NODOT
	local NODOTSSLASH1 = if Boolean.toJSBoolean(AssignResult.dot) then NODOTSSLASH else NODOT
	local v5: string = if Boolean.toJSBoolean(AssignResult.capture) then "" else "?:"
	local config = { negated = false, prefix = "" }
	local STAR1 = if AssignResult.bash == true then ".*?" else STAR
	
	if Boolean.toJSBoolean(AssignResult.capture) then
		STAR1 = ("(%s)"):format(STAR1)
	end
	local function _(p5)
		-- upvalues: STAR1 (ref), v5 (copy), STARTANCHOR (copy), Boolean (upval), DOTSSLASH (copy), DOTLITERAL (copy)
		return if p5.noglobstar == true then STAR1 else ("(%s(?:(?!%s%s).)*?)"):format(v5, STARTANCHOR, if Boolean.toJSBoolean(p5.dot) then DOTSSLASH else DOTLITERAL)
	end
	
	local function create(RemovePrefixResult)
		-- upvalues: NODOTS1 (copy), ONECHAR (copy), STAR1 (ref), DOTLITERAL (copy), SLASHLITERAL (copy), NODOTSSLASH1 (copy), AssignResult (copy), v5 (copy), STARTANCHOR (copy), Boolean (upval), DOTSSLASH (copy), RegExpModule (upval), create (copy)
		if RemovePrefixResult == "*" then
			return ("%s%s%s"):format(NODOTS1, ONECHAR, STAR1)
		elseif RemovePrefixResult == ".*" then
			return ("%s%s%s"):format(DOTLITERAL, ONECHAR, STAR1)
		elseif RemovePrefixResult == "*.*" then
			return ("%s%s%s%s%s"):format(NODOTS1, STAR1, DOTLITERAL, ONECHAR, STAR1)
		elseif RemovePrefixResult == "*/*" then
			return ("%s%s%s%s%s%s"):format(NODOTS1, STAR1, SLASHLITERAL, ONECHAR, NODOTSSLASH1, STAR1)
		elseif RemovePrefixResult == "**" then
			return NODOTS1 .. (if AssignResult.noglobstar == true then STAR1 else ("(%s(?:(?!%s%s).)*?)"):format(v5, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL))
		elseif RemovePrefixResult == "**/*" then
			return ("(?:%s%s%s)?%s%s%s"):format(NODOTS1, if AssignResult.noglobstar == true then STAR1 else ("(%s(?:(?!%s%s).)*?)"):format(v5, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL), SLASHLITERAL, NODOTSSLASH1, ONECHAR, STAR1)
		elseif RemovePrefixResult == "**/*.*" then
			return ("(?:%s%s%s)?%s%s%s%s%s"):format(NODOTS1, if AssignResult.noglobstar == true then STAR1 else ("(%s(?:(?!%s%s).)*?)"):format(v5, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL), SLASHLITERAL, NODOTSSLASH1, STAR1, DOTLITERAL, ONECHAR, STAR1)
		elseif RemovePrefixResult == "**/.*" then
			return ("(?:%s%s%s)?%s%s%s"):format(NODOTS1, if AssignResult.noglobstar == true then STAR1 else ("(%s(?:(?!%s%s).)*?)"):format(v5, STARTANCHOR, if Boolean.toJSBoolean(AssignResult.dot) then DOTSSLASH else DOTLITERAL), SLASHLITERAL, DOTLITERAL, ONECHAR, STAR1)
		else
			local ExecResult = RegExpModule("^(.*?)\\.(\\w+)$"):exec(RemovePrefixResult)
			
			if Boolean.toJSBoolean(ExecResult) then
				local CreateResult = create(ExecResult[2])
				
				return if Boolean.toJSBoolean(CreateResult) then CreateResult .. DOTLITERAL .. ExecResult[3] else nil
			else
				return nil
			end
		end
	end
	
	local CreateResult = create((UtilsModule.removePrefix(REPLACEMENT, config)))
	
	if CreateResult ~= nil and Boolean.toJSBoolean(CreateResult) and AssignResult.strictSlashes ~= true then
		CreateResult ..= ("%s?"):format(SLASHLITERAL)
	end
	return CreateResult
end

return self