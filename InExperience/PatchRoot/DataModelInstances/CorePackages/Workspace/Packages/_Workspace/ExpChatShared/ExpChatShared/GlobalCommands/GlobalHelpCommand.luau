-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.types)
local ExpChatEnableGlobalOnlineCommand = game:DefineFastFlag("ExpChatEnableGlobalOnlineCommand", false)
local ExpChatGlobalUserCountEnabledEngineFeature = game:GetEngineFeature("ExpChatGlobalUserCountEnabled")

return {
	name = script.Name,
	alias = { "/help" },
	clientRun = function()
		-- upvalues: ExpChatGlobalUserCountEnabledEngineFeature (copy), ExpChatEnableGlobalOnlineCommand (copy)
		return if ExpChatGlobalUserCountEnabledEngineFeature and ExpChatEnableGlobalOnlineCommand then {
			metadata = "Roblox.GlobalHelp.Info",
			args = nil,
			key = {
				"CoreScripts.TextChat.Help.FirstLine",
				"CoreScripts.TextChat.Clear.Help.Description",
				"CoreScripts.TextChat.ChatCommands.Mute.Description",
				"CoreScripts.TextChat.Online.Help.Description3",
				"CoreScripts.TextChat.ChatCommands.Unmute.Description"
			}
		} else {
			metadata = "Roblox.GlobalHelp.Info",
			args = nil,
			key = {
				"CoreScripts.TextChat.Help.FirstLine",
				"CoreScripts.TextChat.ChatCommands.Mute.Description",
				"CoreScripts.TextChat.ChatCommands.Unmute.Description",
				"CoreScripts.TextChat.Clear.Help.Description"
			}
		}
	end
}