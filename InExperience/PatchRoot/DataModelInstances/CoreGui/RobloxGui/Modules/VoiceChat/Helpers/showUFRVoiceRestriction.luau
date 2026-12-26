-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local _ = require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)
local UniversalFeatureRestrictionsModule = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)

return function(p1)
	-- upvalues: Players (copy), UniversalFeatureRestrictionsModule (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		local UserId = LocalPlayer.UserId
		local Manager = p1.manager
		local Analytics = Manager.Analytics
		local BanReason = p1.settings.banReason
		local PreviousSessionId = if Manager.service then Manager.previousSessionId else ""
		local Flag = false
		local Flag1 = false
		local Flag2 = false
		
		local function logBanDialogEvent(Str) --[[ Line: 36 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Analytics (copy), BanReason (copy), UserId (copy), PreviousSessionId (copy)
			Analytics:reportBanMessageEvent(Str)
			Analytics:reportBanMessageEventV2(Str, BanReason, UserId, PreviousSessionId)
		end
		
		UniversalFeatureRestrictionsModule.showFeatureRestriction(UniversalFeatureRestrictionsModule.AbuseVector.Voice, {
			onShown = function()
				-- upvalues: Flag (ref), Analytics (copy), BanReason (copy), UserId (copy), PreviousSessionId (copy), logBanDialogEvent (copy)
				if not Flag then
					Flag = true
					logBanDialogEvent("Shown")
				end
			end,
			onAppeal = function()
				-- upvalues: Flag1 (ref), Analytics (copy), BanReason (copy), UserId (copy), PreviousSessionId (copy), logBanDialogEvent (copy)
				Flag1 = true
				logBanDialogEvent("Denied")
			end,
			onDismiss = function()
				-- upvalues: Flag2 (ref), Flag1 (ref), Analytics (copy), BanReason (copy), UserId (copy), PreviousSessionId (copy), logBanDialogEvent (copy)
				if Flag2 then return end
				Flag2 = true
				
				if not Flag1 then
					logBanDialogEvent("Acknowledged")
				end
			end,
			onAcknowledgementSuccess = p1.onAcknowledgementSuccess
		})
	end
end