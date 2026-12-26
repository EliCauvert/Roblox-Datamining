-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.types)

return {
	name = script.Name,
	alias = { "/clear", "/cls" },
	clientRun = function(_, _, _, p1)
		if not p1 or not p1.messagesStore then
			return {
				key = "CoreScripts.TextChat.MessageStatus.Warning.Unknown",
				metadata = "Roblox.Clear.Error.ContextNotAvailable",
				args = {}
			}
		end
		p1.messagesStore.clearWindowMessages()
		return { key = "", metadata = "Roblox.Clear.Info.Success" }
	end
}