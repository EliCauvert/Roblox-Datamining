-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RBXConsoleCommandModule = require(script.RBXConsoleCommand)
local RBXHelpCommandModule = require(script.RBXHelpCommand)
local RBXMuteCommandModule = require(script.RBXMuteCommand)
local RBXUnmuteCommandModule = require(script.RBXUnmuteCommand)
local RBXVersionCommandModule = require(script.RBXVersionCommand)
local RBXEmoteCommandModule = require(script.RBXEmoteCommand)
local RBXTeamCommandModule = require(script.RBXTeamCommand)
local RBXWhisperCommand = require(script.Whisper).RBXWhisperCommand
local RBXClearCommandModule = require(script.RBXClearCommand)
local RBXOnlineCommandModule = require(script.RBXOnlineCommand)
local ExpChatLocalUserCountEnabledEngineFeature = game:GetEngineFeature("ExpChatLocalUserCountEnabled")
local ExpChatEnableVirtualLocalOnlineCommand = game:DefineFastFlag("ExpChatEnableVirtualLocalOnlineCommand", false)
local _ = require(script.types)

return {
	enabledCommands = {
		RBXConsoleCommandModule, RBXHelpCommandModule, RBXMuteCommandModule,
		RBXUnmuteCommandModule, RBXVersionCommandModule, RBXEmoteCommandModule,
		RBXTeamCommandModule, RBXWhisperCommand, RBXClearCommandModule
	},
	getVirtualLocalEnabledCommands = function()
		-- upvalues: ExpChatLocalUserCountEnabledEngineFeature (copy), ExpChatEnableVirtualLocalOnlineCommand (copy), RBXOnlineCommandModule (copy)
		local RBXOnlineCommandModules = {}
		
		if ExpChatLocalUserCountEnabledEngineFeature and ExpChatEnableVirtualLocalOnlineCommand then
			table.insert(RBXOnlineCommandModules, RBXOnlineCommandModule)
		end
		return RBXOnlineCommandModules
	end,
	autoCastCommand = require(script.autoCastCommand),
	RBXClearCommand = RBXClearCommandModule,
	RBXConsoleCommand = RBXConsoleCommandModule,
	RBXEmoteCommand = RBXEmoteCommandModule,
	RBXHelpCommand = RBXHelpCommandModule,
	RBXMuteCommand = RBXMuteCommandModule,
	RBXTeamCommand = RBXTeamCommandModule,
	RBXUnmuteCommand = RBXUnmuteCommandModule,
	RBXVersionCommand = RBXVersionCommandModule,
	Whisper = require(script.Whisper)
}