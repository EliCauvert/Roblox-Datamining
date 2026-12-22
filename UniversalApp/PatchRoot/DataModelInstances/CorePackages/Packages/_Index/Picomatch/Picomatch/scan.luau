local Parent = script.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local String = LuauPolyfillModule.String
local UtilsModule = require(Parent.utils)
local ConstantsModule = require(Parent.constants)
local CHARASTERISK = ConstantsModule.CHAR_ASTERISK
local CHARAT = ConstantsModule.CHAR_AT
local CHARBACKWARDSLASH = ConstantsModule.CHAR_BACKWARD_SLASH
local CHARCOMMA = ConstantsModule.CHAR_COMMA
local CHARDOT = ConstantsModule.CHAR_DOT
local CHAREXCLAMATIONMARK = ConstantsModule.CHAR_EXCLAMATION_MARK
local CHARFORWARDSLASH = ConstantsModule.CHAR_FORWARD_SLASH
local CHARLEFTCURLYBRACE = ConstantsModule.CHAR_LEFT_CURLY_BRACE
local CHARLEFTPARENTHESES = ConstantsModule.CHAR_LEFT_PARENTHESES
local CHARLEFTSQUAREBRACKET = ConstantsModule.CHAR_LEFT_SQUARE_BRACKET
local CHARPLUS = ConstantsModule.CHAR_PLUS
local CHARQUESTIONMARK = ConstantsModule.CHAR_QUESTION_MARK
local CHARRIGHTCURLYBRACE = ConstantsModule.CHAR_RIGHT_CURLY_BRACE
local CHARRIGHTPARENTHESES = ConstantsModule.CHAR_RIGHT_PARENTHESES
local CHARRIGHTSQUAREBRACKET = ConstantsModule.CHAR_RIGHT_SQUARE_BRACKET

local function _(CHARBACKWARDSLASH1): boolean
	-- upvalues: CHARFORWARDSLASH (copy), CHARBACKWARDSLASH (copy)
	return CHARBACKWARDSLASH1 == CHARFORWARDSLASH or CHARBACKWARDSLASH1 == CHARBACKWARDSLASH
end

local _ = function(p1)
	-- upvalues: Boolean (copy)
	if p1.isPrefix ~= true then
		p1.depth = if Boolean.toJSBoolean(p1.isGlobstar) then 1e999 else 1
	end
end

return function(Input, p1)
	-- upvalues: String (copy), CHARBACKWARDSLASH (copy), CHARLEFTCURLYBRACE (copy), Boolean (copy), CHARDOT (copy), CHARCOMMA (copy), CHARRIGHTCURLYBRACE (copy), CHARFORWARDSLASH (copy), CHARPLUS (copy), CHARAT (copy), CHARASTERISK (copy), CHARQUESTIONMARK (copy), CHAREXCLAMATIONMARK (copy), CHARLEFTPARENTHESES (copy), CHARRIGHTPARENTHESES (copy), CHARLEFTSQUAREBRACKET (copy), CHARRIGHTSQUAREBRACKET (copy), UtilsModule (copy)
	local P3 = p1 or {}
	local v1 = #Input + 1
	local IsParts: boolean = P3.parts == true or P3.scanToEnd == true
	local Slashes = {}
	local List = {}
	local List1 = {}
	local SliceResult = Input
	local Count = 0
	local Count1 = 1
	local Total = 1
	local IsBrace = false
	local IsBracket = false
	local Enabled1 = false
	local IsExtglob = false
	local IsGlobstar = false
	local Enabled = false
	local Enabled3 = false
	local Negated = false
	local NegatedExtglob = false
	local Enabled2 = false
	local Count2 = 0
	local CHARASTERISK1 = nil
	local CharCodeAtResult = nil
	local config = { value = "", depth = 0, isGlob = false }
	
	local function _(): boolean
		-- upvalues: Count (ref), v1 (copy)
		return v1 <= Count
	end
	
	local _ = function()
		-- upvalues: String (upval), SliceResult (ref), Count (ref)
		return String.charCodeAt(SliceResult, Count + 1)
	end
	
	local _ = function()
		-- upvalues: CHARASTERISK1 (ref), CharCodeAtResult (ref), Count (ref), String (upval), SliceResult (ref)
		CHARASTERISK1 = CharCodeAtResult
		Count += 1
		
		return String.charCodeAt(SliceResult, Count)
	end
	while Count < v1 do
		CHARASTERISK1 = CharCodeAtResult
		Count += 1
		CharCodeAtResult = String.charCodeAt(SliceResult, Count)
		
		if CharCodeAtResult == CHARBACKWARDSLASH then
			config.backslashes = true
			Enabled3 = config.backslashes
			CHARASTERISK1 = CharCodeAtResult
			Count += 1
			CharCodeAtResult = String.charCodeAt(SliceResult, Count)
			
			if CharCodeAtResult == CHARLEFTCURLYBRACE then
				Enabled = true
			end
		elseif Enabled == true or CharCodeAtResult == CHARLEFTCURLYBRACE then
			Count2 += 1
			while v1 > Count do
				CHARASTERISK1 = CharCodeAtResult
				Count += 1
				CharCodeAtResult = String.charCodeAt(SliceResult, Count)
				
				if not Boolean.toJSBoolean(CharCodeAtResult) then break end
				if CharCodeAtResult == CHARBACKWARDSLASH then
					config.backslashes = true
					Enabled3 = config.backslashes
					CHARASTERISK1 = CharCodeAtResult
					Count += 1
					local _ = String.charCodeAt(SliceResult, Count)
				elseif CharCodeAtResult == CHARLEFTCURLYBRACE then
					Count2 += 1
				else
					if Enabled ~= true and CharCodeAtResult == CHARDOT then
						CHARASTERISK1 = CharCodeAtResult
						Count += 1
						CharCodeAtResult = String.charCodeAt(SliceResult, Count)
						
						if CharCodeAtResult == CHARDOT then
							config.isBrace = true
							IsBrace = config.isBrace
							config.isGlob = true
							Enabled1 = config.isGlob
							Enabled2 = true
							
							if IsParts ~= true then break end
							continue
						end
					end
					if Enabled == true or CharCodeAtResult ~= CHARCOMMA then
						if CharCodeAtResult == CHARRIGHTCURLYBRACE then
							Count2 -= 1
							
							if Count2 == 0 then
								Enabled = false
								config.isBrace = true
								IsBrace = config.isBrace
								Enabled2 = true
								break
							end
						end
					else
						config.isBrace = true
						IsBrace = config.isBrace
						config.isGlob = true
						Enabled1 = config.isGlob
						Enabled2 = true
						
						if IsParts ~= true then break end
					end
				end
			end
			if IsParts ~= true then break end
		elseif CharCodeAtResult == CHARFORWARDSLASH then
			table.insert(Slashes, Count)
			table.insert(List, config)
			config = { value = "", depth = 0, isGlob = false }
			
			if Enabled2 == true then continue end
			if CHARASTERISK1 == CHARDOT and Count == Count1 + 1 then
				Count1 += 2
			else
				Total = Count + 1
			end
		elseif P3.noext == true or (CharCodeAtResult ~= CHARPLUS and (CharCodeAtResult ~= CHARAT and (CharCodeAtResult ~= CHARASTERISK and (CharCodeAtResult ~= CHARQUESTIONMARK and CharCodeAtResult ~= CHAREXCLAMATIONMARK))) or String.charCodeAt(SliceResult, Count + 1) ~= CHARLEFTPARENTHESES) then
			if CharCodeAtResult == CHARASTERISK then
				if CHARASTERISK1 == CHARASTERISK then
					config.isGlobstar = true
					IsGlobstar = config.isGlobstar
				end
				config.isGlob = true
				Enabled1 = config.isGlob
				Enabled2 = true
				
				if IsParts ~= true then break end
			elseif CharCodeAtResult == CHARQUESTIONMARK then
				config.isGlob = true
				Enabled1 = config.isGlob
				Enabled2 = true
				
				if IsParts ~= true then break end
			elseif CharCodeAtResult == CHARLEFTSQUAREBRACKET then
				while v1 > Count do
					CHARASTERISK1 = CharCodeAtResult
					Count += 1
					local CharCodeAtResult1 = String.charCodeAt(SliceResult, Count)
					
					if not Boolean.toJSBoolean(CharCodeAtResult1) then break end
					if CharCodeAtResult1 == CHARBACKWARDSLASH then
						config.backslashes = true
						Enabled3 = config.backslashes
						CHARASTERISK1 = CharCodeAtResult
						Count += 1
						local _ = String.charCodeAt(SliceResult, Count)
					elseif CharCodeAtResult1 == CHARRIGHTSQUAREBRACKET then
						config.isBracket = true
						IsBracket = config.isBracket
						config.isGlob = true
						Enabled1 = config.isGlob
						Enabled2 = true
						break
					end
				end
				if IsParts ~= true then break end
			elseif P3.nonegate == true or CharCodeAtResult ~= CHAREXCLAMATIONMARK or Count ~= Count1 then
				if P3.noparen == true or CharCodeAtResult ~= CHARLEFTPARENTHESES then
					if Enabled1 == true then
						Enabled2 = true
						
						if IsParts ~= true then break end
					else
						continue
					end
				else
					config.isGlob = true
					Enabled1 = config.isGlob
					
					if IsParts ~= true then break end
					while v1 > Count do
						CHARASTERISK1 = CharCodeAtResult
						Count += 1
						CharCodeAtResult = String.charCodeAt(SliceResult, Count)
						
						if not Boolean.toJSBoolean(CharCodeAtResult) then break end
						if CharCodeAtResult == CHARLEFTPARENTHESES then
							config.backslashes = true
							Enabled3 = config.backslashes
							CHARASTERISK1 = CharCodeAtResult
							Count += 1
							CharCodeAtResult = String.charCodeAt(SliceResult, Count)
						elseif CharCodeAtResult == CHARRIGHTPARENTHESES then
							Enabled2 = true
							break
						end
					end
				end
			else
				config.negated = true
				Negated = config.negated
				Count1 += 1
			end
		else
			config.isGlob = true
			Enabled1 = config.isGlob
			config.isExtglob = true
			IsExtglob = config.isExtglob
			Enabled2 = true
			
			if CharCodeAtResult == CHAREXCLAMATIONMARK and Count == Count1 then
				NegatedExtglob = true
			end
			if IsParts ~= true then break end
			while v1 > Count do
				CHARASTERISK1 = CharCodeAtResult
				Count += 1
				CharCodeAtResult = String.charCodeAt(SliceResult, Count)
				
				if not Boolean.toJSBoolean(CharCodeAtResult) then break end
				if CharCodeAtResult == CHARBACKWARDSLASH then
					config.backslashes = true
					Enabled3 = config.backslashes
					CHARASTERISK1 = CharCodeAtResult
					Count += 1
					CharCodeAtResult = String.charCodeAt(SliceResult, Count)
				elseif CharCodeAtResult == CHARRIGHTPARENTHESES then
					config.isGlob = true
					Enabled1 = config.isGlob
					Enabled2 = true
					break
				end
			end
		end
	end
	if P3.noext == true then
		IsExtglob = false
		Enabled1 = false
	end
	local SliceResult1 = SliceResult
	local SliceResult2 = ""
	local RemoveBackslashesResult1 = ""
	
	if Count1 > 1 then
		SliceResult2 = String.slice(SliceResult, 1, Count1)
		SliceResult = String.slice(SliceResult, Count1)
		Total -= Count1
	end
	local RemoveBackslashesResult = nil
	if Boolean.toJSBoolean(SliceResult1) and Enabled1 == true and Total > 1 then
		RemoveBackslashesResult = String.slice(SliceResult, 1, Total)
		RemoveBackslashesResult1 = String.slice(SliceResult, Total)
	elseif Enabled1 == true then
		RemoveBackslashesResult = ""
		RemoveBackslashesResult1 = SliceResult
	else
		RemoveBackslashesResult = SliceResult
	end
	if Boolean.toJSBoolean(RemoveBackslashesResult) and RemoveBackslashesResult ~= "" and RemoveBackslashesResult ~= "/" and RemoveBackslashesResult ~= SliceResult then
		local CharCodeAtResult2 = String.charCodeAt(RemoveBackslashesResult, #RemoveBackslashesResult)
		
		if CharCodeAtResult2 == CHARFORWARDSLASH or CharCodeAtResult2 == CHARBACKWARDSLASH then
			RemoveBackslashesResult = String.slice(RemoveBackslashesResult, 1, -1)
		end
	end
	if P3.unescape == true then
		if Boolean.toJSBoolean(RemoveBackslashesResult1) then
			RemoveBackslashesResult1 = UtilsModule.removeBackslashes(RemoveBackslashesResult1)
		end
		if Boolean.toJSBoolean(RemoveBackslashesResult) and Enabled3 == true then
			RemoveBackslashesResult = UtilsModule.removeBackslashes(RemoveBackslashesResult)
		end
	end
	local config1 = {
		prefix = SliceResult2,
		input = Input,
		start = Count1,
		base = RemoveBackslashesResult,
		glob = RemoveBackslashesResult1,
		isBrace = IsBrace,
		isBracket = IsBracket,
		isGlob = Enabled1,
		isExtglob = IsExtglob,
		isGlobstar = IsGlobstar,
		negated = Negated,
		negatedExtglob = NegatedExtglob
	}
	
	if P3.tokens == true then
		config1.maxDepth = 0
		local CHARBACKWARDSLASH1 = CharCodeAtResult
		
		if CHARBACKWARDSLASH1 ~= CHARFORWARDSLASH and CHARBACKWARDSLASH1 ~= CHARBACKWARDSLASH then
			table.insert(List, config)
		end
		config1.tokens = List
	end
	if P3.parts == true or P3.tokens == true then
		local v2: number? = nil
		
		for i = 1, #Slashes do
			local Slash = Slashes[i]
			local SliceResult3 = String.slice(Input, if Boolean.toJSBoolean(v2) then v2 + 1 else Count1, Slash)
			
			if Boolean.toJSBoolean(P3.tokens) then
				if i == 1 and Count1 ~= 1 then
					List[i].isPrefix = true
					List[i].value = SliceResult2
				else
					List[i].value = SliceResult3
				end
				local Entry = List[i]
				
				if Entry.isPrefix ~= true then
					Entry.depth = if Boolean.toJSBoolean(Entry.isGlobstar) then 1e999 else 1
				end
				config1.maxDepth += List[i].depth
			end
			if i ~= 1 or SliceResult3 ~= "" then
				table.insert(List1, SliceResult3)
			end
			v2 = Slash
		end
		if Boolean.toJSBoolean(v2) and v2 + 1 < #Input then
			local SliceResult4 = String.slice(Input, v2 + 1)
			table.insert(List1, SliceResult4)
			
			if Boolean.toJSBoolean(P3.tokens) then
				List[#List].value = SliceResult4
				local Entry = List[#List]
				
				if Entry.isPrefix ~= true then
					Entry.depth = if Boolean.toJSBoolean(Entry.isGlobstar) then 1e999 else 1
				end
				config1.maxDepth += List[#List].depth
			end
		end
		config1.slashes = Slashes
		config1.parts = List1
	end
	return config1
end