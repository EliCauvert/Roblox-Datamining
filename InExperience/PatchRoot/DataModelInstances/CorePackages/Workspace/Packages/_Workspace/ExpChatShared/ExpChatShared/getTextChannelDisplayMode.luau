-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local EngineFeatureEnableTextChannelDisplayModeModule = require(script.Parent.Flags.EngineFeatureEnableTextChannelDisplayMode)
local TextChatService = game:GetService("TextChatService")

return function()
	-- upvalues: EngineFeatureEnableTextChannelDisplayModeModule (copy), TextChatService (copy)
	if EngineFeatureEnableTextChannelDisplayModeModule then
		local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
		
		return if ChatWindowConfiguration == nil then nil else ChatWindowConfiguration.TextChannelDisplayMode
	else
		return nil
	end
end