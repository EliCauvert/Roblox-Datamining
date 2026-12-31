local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Parent.SocialCommon)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local Flag = false

return function(EntryPoint)
	-- upvalues: AppChatPerfTrackerModule (copy), Flag (ref)
	pcall(function()
		-- upvalues: EntryPoint (copy), AppChatPerfTrackerModule (upval), Flag (upval)
		if EntryPoint == nil then
			AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.ChatLandingTTI, {})
			AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.ChatConversationTTI, {})
			
			return
		else
			AppChatPerfTrackerModule.start(AppChatPerfTrackerModule.Events.ChatLandingTTI, { entryPoint = EntryPoint, coldStart = not Flag })
			Flag = true
		end
	end)
end