-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

game:DefineFastFlag("TextChatEnableUniverseChatTabs11", false)

return function()
	return game:GetFastFlag("TextChatEnableUniverseChatTabs11") and game:GetEngineFeature("TextChatUniverseChatChannelAllocated")
end