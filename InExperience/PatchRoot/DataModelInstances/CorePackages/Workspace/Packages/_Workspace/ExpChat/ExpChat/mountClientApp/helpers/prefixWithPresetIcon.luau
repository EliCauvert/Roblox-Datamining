-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local ConfigModule = require(ExpChat.Config)
local GetPresetIconRichTextFunction = ExpChatSharedModule.getPresetIconRichText

local function getChatWindowTextSize() --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TextChatService (copy), ConfigModule (copy)
	local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
	
	return if ChatWindowConfiguration then ChatWindowConfiguration.TextSize else ConfigModule.ChatWindowTextSize
end

return function(p1, p2): string
	-- upvalues: GetPresetIconRichTextFunction (copy), TextChatService (copy), ConfigModule (copy), getChatWindowTextSize (copy)
	local Str = "%* %*"
	local v1 = p2
	
	if not v1 then
		v1 = getChatWindowTextSize()
	end
	return (Str:format(GetPresetIconRichTextFunction(v1), p1))
end