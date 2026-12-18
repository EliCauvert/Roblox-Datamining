local Parent = script:FindFirstAncestor("AppChat").Parent
local ConstantsModule = require(script.Parent.Constants)
local UrlMatchingModule = require(Parent.UrlMatching)
local CryoModule = require(Parent.Cryo)
local Regex = UrlMatchingModule.Regex
local ZeroOrOneOfResult = Regex.zeroOrOneOf(Regex.SLASH .. ConstantsModule.LOCALE_LANGUAGE_PATTERN .. Regex.zeroOrOneOf(Regex.DASH .. ConstantsModule.LOCALE_COUNTRY_PATTERN))
local NewResult = UrlMatchingModule.UrlProcessor.new({
	protocolStrict = false,
	subdomainStrict = false,
	trimPunctuation = true,
	domainsPatterns = CryoModule.List.map(ConstantsModule.ROBLOX_DOMAIN_PATTERNS, function(Text): string
		-- upvalues: ZeroOrOneOfResult (copy)
		return Text .. ZeroOrOneOfResult
	end),
	subdomainPatterns = { UrlMatchingModule.Constants.ANY_DOMAIN_NAME }
}, (require(script.Parent.RobloxUrlMap)))

local function keepCardMatches(ProcessResult, Text)
	-- upvalues: CryoModule (copy)
	return CryoModule.List.filterMap(ProcessResult, function(p1)
		-- upvalues: CryoModule (upval), Text (copy)
		local Result = p1.result
		
		return if Result == nil then nil elseif Result.shareLink and Result.shareLink.version == 2 then CryoModule.Dictionary.join(p1, {
			result = CryoModule.Dictionary.join(Result, {
				shareLink = CryoModule.Dictionary.join(Result.shareLink, { url = Text:sub(p1.startIndex, p1.endIndex) })
			})
		}) else p1
	end)
end

return function(p1)
	-- upvalues: keepCardMatches (copy), NewResult (copy)
	return keepCardMatches(NewResult:process(p1), p1)
end