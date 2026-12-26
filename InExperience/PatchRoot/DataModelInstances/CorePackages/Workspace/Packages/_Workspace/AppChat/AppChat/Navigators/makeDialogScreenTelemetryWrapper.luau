-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatDialogTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local ReactModule = require(Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy), ChatDialogTelemetryLayerModule (copy)
	return function(p2)
		-- upvalues: ReactModule (upval), ChatDialogTelemetryLayerModule (upval), p1 (copy)
		local ConversationIdParam = if p2.navigation then p2.navigation.getParam("conversationId") else nil
		
		return ReactModule.createElement(ChatDialogTelemetryLayerModule.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: ConversationIdParam (copy)
				return { conversationId = ConversationIdParam }
			end, { ConversationIdParam })
		}, ReactModule.createElement(p1, p2))
	end
end