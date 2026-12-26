-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Parent.SocialCommon)
local FFlagAppChatTTIStaleGuardModule = require(AppChat.Flags.FFlagAppChatTTIStaleGuard)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local Flag = false

return function(EntryPoint)
	-- upvalues: AppChatPerfTrackerModule (copy), FFlagAppChatTTIStaleGuardModule (copy), Flag (ref)
	pcall(function()
		-- upvalues: EntryPoint (copy), AppChatPerfTrackerModule (upval), FFlagAppChatTTIStaleGuardModule (upval), Flag (upval)
		if EntryPoint == nil then
			AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.ChatLandingTTI, {})
			
			if FFlagAppChatTTIStaleGuardModule then
				AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.ChatConversationTTI, {})
			end
		else
			AppChatPerfTrackerModule.start(AppChatPerfTrackerModule.Events.ChatLandingTTI, { entryPoint = EntryPoint, coldStart = not Flag })
			Flag = true
		end
	end)
end