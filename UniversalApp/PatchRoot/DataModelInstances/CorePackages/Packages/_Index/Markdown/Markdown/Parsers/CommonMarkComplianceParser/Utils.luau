-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local ConstantsModule = require(Markdown.Parsers.Constants)
local _ = require(Markdown.Types)
local Config = {
	BOLD = { char = "*", length = 1 },
	BOLD_2 = { char = "*", length = 2 },
	ITALIC = { char = "_", length = 1 },
	ITALIC_2 = { char = "_", length = 2 },
	STRIKE = { char = "~", length = 1 },
	INLINE_CODE = { char = "`", length = 1 }
}
local Module = {
	getDelimiterInfo = function(p1)
		-- upvalues: Config (copy)
		return Config[p1]
	end,
	causesLineBreak = function(p1): boolean
		return p1.name ~= "TEXT" or string.find(p1.text, "\n", 0, true) ~= nil
	end,
	getTokenNameFromCharAndLength = function(p1, p2): string
		return if p1 == "`" then "INLINE_CODE" elseif p1 == "~" then "STRIKE" elseif p2 == 2 then if p1 == "*" then "BOLD_2" else "ITALIC_2" elseif p1 == "*" then "BOLD" else "ITALIC"
	end,
	canDelimitersMatch = function(p1, p2): boolean
		return p1.runLength ~= 0 and p2.runLength ~= 0 and (not (p1.canOpen and p1.canClose or p2.canOpen and p2.canClose) or (p1.runLength % 3 == 0 and p2.runLength % 3 == 0 or (p1.runLength + p2.runLength) % 3 ~= 0))
	end,
	addDelimiterMatch = function(p1, p2)
		local Matches = p1.matches or {}
		p1.matches = Matches
		local A = 1
		local CountMatches = #Matches
		local NewCountMatches = CountMatches + 1
		local StartIdx = p2.with.startIdx
		while A <= CountMatches do
			local FlooredCountMatches = math.floor((A + CountMatches) / 2)
			
			if StartIdx < Matches[FlooredCountMatches].with.startIdx then
				NewCountMatches = FlooredCountMatches
				CountMatches = FlooredCountMatches - 1
			else
				A = FlooredCountMatches + 1
			end
		end
		table.insert(Matches, NewCountMatches, p2)
	end,
	isWhitespace = function(Text): boolean
		-- upvalues: ConstantsModule (copy)
		return not Text or #Text == 0 or Text:match(ConstantsModule.ASCII.WHITESPACE_PATTERN) ~= nil or (if ConstantsModule.UNICODE.WHITESPACE[utf8.codepoint(Text)] then true else false)
	end,
	isPunctuation = function(Text): boolean
		-- upvalues: ConstantsModule (copy)
		return if Text and #Text ~= 0 then if Text:match(ConstantsModule.ASCII.PUNCTUATION_PATTERN) then true elseif ConstantsModule.UNICODE.PUNCTUATION[utf8.codepoint(Text)] then true else false else false
	end
}

function Module.isLeftFlanking(PrevChar, NextChar)
	-- upvalues: Module (copy)
	return not Module.isWhitespace(NextChar) and (not Module.isPunctuation(NextChar) or (Module.isWhitespace(PrevChar) or Module.isPunctuation(PrevChar)))
end

function Module.isRightFlanking(PrevChar, NextChar)
	-- upvalues: Module (copy)
	return not Module.isWhitespace(PrevChar) and (not Module.isPunctuation(PrevChar) or (Module.isWhitespace(NextChar) or Module.isPunctuation(NextChar)))
end

function Module.canOpenEmphasis(CharacterContext)
	-- upvalues: Module (copy)
	return CharacterContext.char == "`" or (if Module.isLeftFlanking(CharacterContext.prevChar, CharacterContext.nextChar) then CharacterContext.char ~= "_" or (not Module.isRightFlanking(CharacterContext.prevChar, CharacterContext.nextChar) or Module.isPunctuation(CharacterContext.prevChar)) else false)
end

function Module.canCloseEmphasis(CharacterContext)
	-- upvalues: Module (copy)
	return CharacterContext.char == "`" or (if Module.isRightFlanking(CharacterContext.prevChar, CharacterContext.nextChar) then CharacterContext.char ~= "_" or (not Module.isLeftFlanking(CharacterContext.prevChar, CharacterContext.nextChar) or Module.isPunctuation(CharacterContext.nextChar)) else false)
end

function Module.getCharacterContext(Text, A: number, B: number)
	if #Text == 0 then
		return {}
	end
	local Character: string? = nil
	local Character1: string? = nil
	
	if A > 1 then
		local OffsetResult = utf8.offset(Text, -1, A)
		
		if OffsetResult then
			Character = utf8.char(utf8.codepoint(Text, OffsetResult))
		end
	end
	local C = A + B
	
	if C <= #Text then
		local OffsetResult = utf8.offset(Text, 1, C)
		
		if OffsetResult then
			Character1 = utf8.char(utf8.codepoint(Text, OffsetResult))
		end
	end
	return { prevChar = Character, nextChar = Character1 }
end

function Module.isInsideInlineCode(p3, p4, p5): boolean
	local List = {}
	local v1 = nil
	local p6 = p5 or #p3
	for i = p6, 1, -1 do
		local v2 = p3[i]
		
		if v2.offset <= p4 then break end
		if v2.name == "INLINE_CODE" then
			if v1 and v1.offset - 1 == v2.offset then
				v1.length += 1
				v1.offset -= 1
			else
				v1 = { offset = v2.offset, length = #v2.text }
				table.insert(List, 1, v1)
			end
		end
	end
	local Flag = false
	local A = 1
	local v3 = nil
	while A <= #List do
		local Length = List[A].length
		v3 = nil
		
		for i = A + 1, #List do
			if List[i].length ~= Length then
				continue
			end
			v3 = i
			break
		end
		if not v3 then
			Flag = true
			
			return Flag
		end
		A = v3 + 1
	end
	return Flag
end

return Module