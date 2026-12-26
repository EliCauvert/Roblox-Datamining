-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes)
local DecodeEmojiSetsModule = require(script.Parent.decodeEmojiSets)
local ValidateMomentsEmojiCatalogModule = require(script.Parent.validateMomentsEmojiCatalog)

return {
	parseMomentsEmojiFallbackCatalogJson = function(p1)
		-- upvalues: HttpService (copy), ValidateMomentsEmojiCatalogModule (copy), DecodeEmojiSetsModule (copy)
		if p1 == "" then
			return nil
		end
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
		
		if Success and ValidateMomentsEmojiCatalogModule.isValidGetEmojiSetsResponseShape(Result) then
			return DecodeEmojiSetsModule.flattenEmojis(DecodeEmojiSetsModule.decodeGetEmojiSetsResponse(Result))
		else
			return nil
		end
	end
}