-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AddMessageModule = require(script.Parent.Parent.Parent.Utils.addMessage)
local ConstantsModule = require(script.Parent.Constants)
local FFlagAppChatFullPlaintextBeforeGameCardsModule = require(AppChat.Flags.FFlagAppChatFullPlaintextBeforeGameCards)
local FFlagAppChatShareLinkV2FallbacksModule = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)
local UrlMatchingModule = require(Parent.UrlMatching)
local CryoModule = require(Parent.Cryo)
local Text = require(Parent.AppCommonLib).Text
local UrlProcessor = UrlMatchingModule.UrlProcessor
local Constants = UrlMatchingModule.Constants
local Regex = UrlMatchingModule.Regex
local ZeroOrOneOfResult = Regex.zeroOrOneOf(Regex.SLASH .. ConstantsModule.LOCALE_LANGUAGE_PATTERN .. Regex.zeroOrOneOf(Regex.DASH .. ConstantsModule.LOCALE_COUNTRY_PATTERN))
local NewUrlProcessor = UrlProcessor.new({
	protocolStrict = false,
	subdomainStrict = false,
	trimPunctuation = true,
	domainsPatterns = CryoModule.List.map(ConstantsModule.ROBLOX_DOMAIN_PATTERNS, function(Text): string
		-- upvalues: ZeroOrOneOfResult (copy)
		return Text .. ZeroOrOneOfResult
	end),
	subdomainPatterns = { Constants.ANY_DOMAIN_NAME }
}, (require(script.Parent.RobloxUrlMap)))

local function prepareMatchesForMessages(p1, Text)
	-- upvalues: CryoModule (copy)
	return CryoModule.List.filterMap(p1, function(p2)
		-- upvalues: CryoModule (upval), Text (copy)
		local Result = p2.result
		
		if Result == nil then
			return nil
		elseif Result.shareLink and Result.shareLink.version == 2 then
			return CryoModule.Dictionary.join(p2, {
				result = CryoModule.Dictionary.join(Result, {
					shareLink = CryoModule.Dictionary.join(Result.shareLink, { url = Text:sub(p2.startIndex, p2.endIndex) })
				})
			})
		else
			return p2
		end
	end)
end

return function(Text1: string)
	-- upvalues: NewUrlProcessor (copy), FFlagAppChatShareLinkV2FallbacksModule (copy), CryoModule (copy), FFlagAppChatFullPlaintextBeforeGameCardsModule (copy), AddMessageModule (copy), Text (copy)
	local List = {}
	local ProcessResult = NewUrlProcessor:process(Text1)
	
	if FFlagAppChatShareLinkV2FallbacksModule then
		ProcessResult = CryoModule.List.filterMap(ProcessResult, function(p1)
			-- upvalues: CryoModule (upval), Text1 (copy)
			local Result = p1.result
			
			if Result == nil then
				return nil
			elseif Result.shareLink and Result.shareLink.version == 2 then
				return CryoModule.Dictionary.join(p1, {
					result = CryoModule.Dictionary.join(Result, {
						shareLink = CryoModule.Dictionary.join(Result.shareLink, { url = Text1:sub(p1.startIndex, p1.endIndex) })
					})
				})
			else
				return p1
			end
		end)
	end
	if FFlagAppChatFullPlaintextBeforeGameCardsModule then
		List = AddMessageModule(List, Text1)
		
		for _, Value in ProcessResult do
			table.insert(List, Value.result)
		end
		return List
	else
		if ProcessResult == nil or #ProcessResult == 0 then
			return AddMessageModule(List, Text1)
		end
		local NewEndIndex = 1
		
		for _, Value1 in ProcessResult do
			List = AddMessageModule(List, Text.Trim(Text1:sub(NewEndIndex, Value1.startIndex - 1)))
			table.insert(List, Value1.result)
			NewEndIndex = Value1.endIndex + 1
		end
		return AddMessageModule(List, Text.Trim(Text1:sub(NewEndIndex)))
	end
end