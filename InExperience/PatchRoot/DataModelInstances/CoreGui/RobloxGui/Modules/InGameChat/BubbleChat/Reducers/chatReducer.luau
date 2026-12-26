-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return (require(game:GetService("CorePackages").Packages.Rodux).combineReducers({
	chatSettings = require(script.Parent.chatSettings),
	messages = require(script.Parent.messages),
	userMessages = require(script.Parent.userMessages),
	voiceState = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.VoiceChat.Reducers.voiceState),
	components = require(script.Parent.components)
}))