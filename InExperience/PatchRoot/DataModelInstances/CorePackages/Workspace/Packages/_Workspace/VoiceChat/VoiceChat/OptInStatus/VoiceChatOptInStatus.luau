-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local SetVoiceChatOptInStatusModule = require(VoiceChat.OptInStatus.SetVoiceChatOptInStatus)
local CryoModule = require(VoiceChat.Parent.Cryo)

return function(p1, p2)
	-- upvalues: SetVoiceChatOptInStatusModule (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetVoiceChatOptInStatusModule.name then
		p3 = CryoModule.Dictionary.join(p3, { isUserOptIn = p2.isUserOptIn })
	end
	return p3
end