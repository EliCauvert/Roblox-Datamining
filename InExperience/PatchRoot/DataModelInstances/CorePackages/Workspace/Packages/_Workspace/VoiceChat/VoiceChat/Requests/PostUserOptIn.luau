-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url

return function(Callback, IsUserOptIn, IsOptedInThroughUpsell)
	-- upvalues: Url (copy), HttpService (copy)
	assert(type(IsUserOptIn) == "boolean", "UserOptIn request expects isUserOptIn to be a boolean")
	local Formatted = string.format("%sv1/settings/user-opt-in/", Url.VOICE_URL)
	local Json = nil
	
	if IsOptedInThroughUpsell == nil then
		Json = HttpService:JSONEncode({ isUserOptIn = IsUserOptIn })
	else
		assert(type(IsOptedInThroughUpsell) == "boolean", "UserOptIn request expects isOptedInThroughUpsell to be a boolean")
		Json = HttpService:JSONEncode({
			isUserOptIn = IsUserOptIn,
			isOptedInThroughUpsell = IsOptedInThroughUpsell
		})
	end
	return Callback(Formatted, "POST", { postBody = Json })
end