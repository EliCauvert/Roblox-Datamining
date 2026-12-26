-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local TextChatService = game:GetService("TextChatService")

return function(): boolean
	-- upvalues: TextChatService (copy)
	return TextChatService.ChatVersion ~= Enum.ChatVersion.LegacyChatService
end