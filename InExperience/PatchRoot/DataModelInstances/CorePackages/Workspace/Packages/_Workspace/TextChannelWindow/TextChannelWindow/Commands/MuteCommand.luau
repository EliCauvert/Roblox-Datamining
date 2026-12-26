-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ChatMuteModule = require(script:FindFirstAncestor("TextChannelWindow").Parent.ChatMute)

return {
	aliases = { "/mute", "/m" },
	run = function(Text: string, p1)
		-- upvalues: ChatMuteModule (copy)
		local ResolveMuteTargetResult = ChatMuteModule.resolveMuteTarget(string.split(Text, " ")[2], p1)
		
		if ResolveMuteTargetResult.playerInfo then
			ChatMuteModule.mutePlayer(ResolveMuteTargetResult.playerInfo)
		end
		return {
			key = ResolveMuteTargetResult.key,
			args = ResolveMuteTargetResult.args
		}
	end
}