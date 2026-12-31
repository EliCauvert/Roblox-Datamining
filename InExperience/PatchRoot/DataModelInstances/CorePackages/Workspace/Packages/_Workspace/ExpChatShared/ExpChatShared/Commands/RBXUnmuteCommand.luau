local ChatMuteModule = require(script:FindFirstAncestor("ExpChatShared").Parent.ChatMute)
local config = {
	["CoreScripts.TextChat.Mute.Error.TargetDoesNotExist"] = "Roblox.Unmute.Error.PlayerNotFound",
	["CoreScripts.TextChat.Mute.Error.MultipleMatches"] = "Roblox.Unmute.Error.MultipleMatches",
	["CoreScripts.TextChat.Mute.Error.CannotMuteSelf"] = "Roblox.Unmute.Error.CannotMuteSelf",
	["CoreScripts.TextChat.Unmute.Success"] = "Roblox.Unmute.Info.Success"
}
local _ = require(script.Parent.types)

return {
	name = script.Name,
	alias = { "/unmute", "/um" },
	clientRun = function(_, p1, Text: string, _)
		-- upvalues: ChatMuteModule (copy), config (copy)
		local ResolveUnmuteTargetResult = ChatMuteModule.resolveUnmuteTarget(string.split(Text, " ")[2], (tostring(p1)))
		
		if ResolveUnmuteTargetResult.playerInfo then
			ChatMuteModule.unmutePlayer(ResolveUnmuteTargetResult.playerInfo)
		end
		return {
			key = ResolveUnmuteTargetResult.key,
			args = ResolveUnmuteTargetResult.args,
			metadata = config[ResolveUnmuteTargetResult.key]
		}
	end
}