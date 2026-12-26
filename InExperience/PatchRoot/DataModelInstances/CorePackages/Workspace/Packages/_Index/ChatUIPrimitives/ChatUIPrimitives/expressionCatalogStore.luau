-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TextChatService = game:GetService("TextChatService")

return require(script:FindFirstAncestor("ChatUIPrimitives").createExpressionCatalogStore)(function()
	-- upvalues: TextChatService (copy)
	local Success, Result = pcall(function()
		-- upvalues: TextChatService (upval)
		return TextChatService:GetPresetsAsync()
	end)
	
	return if Success then Result else nil
end)