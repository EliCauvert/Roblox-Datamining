local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")

return require(script.createTypingDebug)({
	isLoggingEnabled = require(ChatUIPrimitives.Flags.FFlagDebugExpChatTypingLogging),
	isCommandsEnabled = require(ChatUIPrimitives.Flags.FFlagDebugExpChatTypingCommands)
})