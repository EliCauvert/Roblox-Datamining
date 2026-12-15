local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local ChatMuteModule = require(ChatLineReporting.Parent.ChatMute)
local ConstantsModule = require(ChatLineReporting.Common.Constants)
local ExpChatMuteByUserIdBeforeUsernameCheck = game:DefineFastFlag("ExpChatMuteByUserIdBeforeUsernameCheck", false)

function mutePlayer(p1, Player: Player, p2)
	-- upvalues: ExpChatMuteByUserIdBeforeUsernameCheck (copy), ConstantsModule (copy), ChatMuteModule (copy)
	if p1.username == "" and (not ExpChatMuteByUserIdBeforeUsernameCheck or not tonumber(p1.userId)) then
		return {
			metadata = "Roblox.Mute.Error.PlayerNotFound",
			key = ConstantsModule.ErrorDoesNotExistKey,
			args = { RBX_NAME = p1.displayName }
		}
	end
	if tonumber(p1.userId) == Player.UserId then
		return {
			metadata = "Roblox.Mute.Error.CannotMuteSelf",
			key = ConstantsModule.ErrorSelfMuteKey,
			args = { RBX_NAME = p1.displayName }
		}
	end
	if tonumber(p1.userId) then
		ChatMuteModule.mutePlayer({ userId = p1.userId })
		
		return {
			key = ConstantsModule.SuccessfulMuteKey,
			args = { RBX_NAME = p1.displayName },
			metadata = if p2 then "Roblox.GlobalMute.Info.Success" else "Roblox.Mute.Info.Success"
		}
	end
	local ResolveMuteTargetResult = ChatMuteModule.resolveMuteTarget(p1.displayName, (tostring(Player.UserId)))
	
	if ResolveMuteTargetResult.playerInfo then
		ChatMuteModule.mutePlayer(ResolveMuteTargetResult.playerInfo)
	end
	return {
		key = ResolveMuteTargetResult.key,
		args = ResolveMuteTargetResult.args,
		metadata = if ResolveMuteTargetResult.playerInfo then "Roblox.Mute.Info.Success" else "Roblox.Mute.Error.Unknown"
	}
end

return mutePlayer