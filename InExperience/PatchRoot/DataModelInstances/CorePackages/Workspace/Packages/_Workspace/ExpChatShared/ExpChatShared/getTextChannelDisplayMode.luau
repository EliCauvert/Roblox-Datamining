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