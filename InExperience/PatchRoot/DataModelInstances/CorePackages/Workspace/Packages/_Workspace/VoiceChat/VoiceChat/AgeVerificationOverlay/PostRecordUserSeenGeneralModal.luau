-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Url = require(script:FindFirstAncestor("VoiceChat").Parent.Http).Url
local HttpService = game:GetService("HttpService")

return function(Callback, ModalId)
	-- upvalues: HttpService (copy), Url (copy)
	assert(type(ModalId) == "string", "PostRecordUserSeenGeneralModal request expects modalId to be a string")
	local Json = HttpService:JSONEncode({ modalId = ModalId })
	
	return Callback(string.format("%s/v1/settings/record-user-seen-modal", Url.VOICE_URL), "POST", Json)
end