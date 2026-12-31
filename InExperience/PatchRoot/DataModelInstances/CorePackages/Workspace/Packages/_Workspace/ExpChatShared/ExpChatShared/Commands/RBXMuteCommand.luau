local ChatMuteModule = require(script:FindFirstAncestor("ExpChatShared").Parent.ChatMute)
local config = {
	["CoreScripts.TextChat.Mute.Error.TargetDoesNotExist"] = "Roblox.Mute.Error.PlayerNotFound",
	["CoreScripts.TextChat.Mute.Error.MultipleMatches"] = "Roblox.Mute.Error.MultipleMatches",
	["CoreScripts.TextChat.Mute.Error.CannotMuteSelf"] = "Roblox.Mute.Error.CannotMuteSelf",
	["CoreScripts.TextChat.Mute.Success"] = "Roblox.Mute.Info.Success"
}
local _ = require(script.Parent.types)

return {
	name = script.Name,
	alias = { "/mute", "/m" },
	clientRun = function(_, p1, Text: string, _)
		-- upvalues: ChatMuteModule (copy), config (copy)
		local ResolveMuteTargetResult = ChatMuteModule.resolveMuteTarget(string.split(Text, " ")[2], (tostring(p1)))
		
		if ResolveMuteTargetResult.playerInfo then
			ChatMuteModule.mutePlayer(ResolveMuteTargetResult.playerInfo)
		end
		return {
			key = ResolveMuteTargetResult.key,
			args = ResolveMuteTargetResult.args,
			metadata = config[ResolveMuteTargetResult.key]
		}
	end
}