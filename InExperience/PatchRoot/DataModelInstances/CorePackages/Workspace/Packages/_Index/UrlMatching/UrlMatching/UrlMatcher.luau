-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script.Parent.Parent
local MatchAllRegexModule = require(script.Parent.matchAllRegex)
local CryoModule = require(Parent.Cryo)
local RegExpModule = require(Parent.RegExp)
local StringTrimFunction = require(Parent.StringUtilities).StringTrim
local RegexModule = require(script.Parent.Regex)
local _ = require(script.Parent.Types)
local ConstantsModule = require(script.Parent.Constants)
local Data = {
	protocolStrict = false,
	subdomainStrict = true,
	pathPatterns = nil,
	trimPunctuation = false,
	protocolPatterns = { "https?" },
	subdomainPatterns = { "www" },
	domainsPatterns = { ConstantsModule.ANY_DOMAIN_PATTERN }
}
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: CryoModule (copy), Data (copy), RegexModule (copy), ConstantsModule (copy), RegExpModule (copy), Module (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1 or {})
	local Text = RegexModule.oneOf(UnionResult.protocolPatterns) .. RegexModule.COLON .. RegexModule.SLASH .. RegexModule.SLASH
	local OneOfResult = RegexModule.oneOf({
		RegexModule.negativeLookbehind(RegexModule.ALPHANUMERIC),
		Text
	})
	local NegativeLookaheadResult = RegexModule.negativeLookahead(Text)
	local Text1 = RegexModule.oneOf(UnionResult.subdomainPatterns) .. RegexModule.DOT
	local OneOfResult1 = RegexModule.oneOf(UnionResult.domainsPatterns)
	local OneOfResult2 = if UnionResult.pathPatterns == nil then "" else RegexModule.oneOf(UnionResult.pathPatterns)
	local Text2 = RegexModule.zeroOrMore({
		RegexModule.SLASH .. RegexModule.oneOrMore(NegativeLookaheadResult .. ConstantsModule.PATH_CHAR)
	}) .. RegexModule.zeroOrOneOf(RegexModule.SLASH)
	local ZeroOrOneOfResult = RegexModule.zeroOrOneOf(RegexModule.QUESTION .. RegexModule.zeroOrMore(NegativeLookaheadResult .. ConstantsModule.QUERY_CHAR))
	local ZeroOrOneOfResult1 = RegexModule.zeroOrOneOf(RegexModule.HASH .. RegexModule.zeroOrMore(NegativeLookaheadResult .. ConstantsModule.FRAGMENT_CHAR))
	local OneOfResult3 = RegexModule.oneOf({
		RegexModule.lookahead(Text),
		RegexModule.negativeLookahead(RegexModule.ALPHANUMERIC),
		RegexModule.STRING_END
	})
	local Data1 = {
		_urlPattern = RegExpModule(RegexModule.capture(if UnionResult.protocolStrict then Text else OneOfResult) .. RegexModule.capture(if UnionResult.subdomainStrict then RegexModule.oneOf(Text1) else RegexModule.zeroOrOneOf(Text1)) .. RegexModule.capture(OneOfResult1) .. RegexModule.capture(RegexModule.capture(OneOfResult2) .. Text2) .. RegexModule.capture(ZeroOrOneOfResult) .. RegexModule.capture(ZeroOrOneOfResult1) .. OneOfResult3, "m"),
		_trimPunctuation = UnionResult.trimPunctuation,
		match = Module.match
	}
	setmetatable(Data1, Module)
	
	return Data1
end

function Module.default()
	-- upvalues: Module (copy), Data (copy)
	return Module.new(Data)
end

function Module.match(p1, Text)
	-- upvalues: MatchAllRegexModule (copy), StringTrimFunction (copy)
	local List = {}
	local A = 0
	local Success, Result = pcall(function()
		-- upvalues: MatchAllRegexModule (upval), Text (copy), p1 (copy), A (ref), StringTrimFunction (upval), List (copy)
		for _, Value in MatchAllRegexModule(Text:lower(), p1._urlPattern) do
			local NewIndex = A + Value.index
			local NewIndexDelta = NewIndex + #Value.matchedText - 1
			A = NewIndexDelta
			
			if p1._trimPunctuation and not Value.matchedText:match("%b()$") then
				local MatchedText = StringTrimFunction(Value.matchedText, "%?%.%!%,%;%:%(%)", { right = true })
				
				if MatchedText ~= Value.matchedText then
					Value = MatchAllRegexModule(MatchedText, p1._urlPattern)[1]
				end
				NewIndexDelta = NewIndex + #MatchedText - 1
			end
			local Unpacked, Unpacked2, Unpacked3, Unpacked4, Unpacked5, Unpacked6, Unpacked7 = unpack(Value.capturedGroups)
			local Segment: string = Text:sub(NewIndex, NewIndexDelta)
			local B = #Unpacked + 1 + #Unpacked2 + #Unpacked3
			local C = B + #Unpacked4
			local D = C + #Unpacked6
			local Segment1: string = Segment:sub(B, C - 1)
			local Segment2: string = Segment:sub(C, D - 1)
			local Segment3: string = Segment:sub(D, D + #Unpacked7 - 1)
			table.insert(List, {
				startIndex = NewIndex,
				endIndex = NewIndexDelta,
				matchedPath = Unpacked5,
				url = {
					fullText = Segment,
					protocol = StringTrimFunction(Unpacked, ":/", { right = true }),
					subdomain = StringTrimFunction(Unpacked2, ".", { right = true }),
					domain = Unpacked3,
					path = Segment1,
					query = if Segment2 == "" then nil else StringTrimFunction(Segment2, "?", { left = true }),
					fragment = if Segment3 == "" then nil else StringTrimFunction(Segment3, "#", { left = true })
				}
			})
		end
		return List
	end)
	
	if Success then
		return Result or {}
	else
		warn("UrlMatcher:match failed: " .. tostring(Result))
		
		return {}
	end
end

return Module