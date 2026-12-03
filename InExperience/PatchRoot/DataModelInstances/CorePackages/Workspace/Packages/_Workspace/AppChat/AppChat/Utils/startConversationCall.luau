local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagFriendsCallingClientGateDEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local LoggerModule = require(AppChat.Logger)

return function(ConversationId, p1)
	-- upvalues: FFlagFriendsCallingClientGateDEV (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), LoggerModule (copy)
	if not FFlagFriendsCallingClientGateDEV then return end
	if FFlagFriendsCallingDebugTraceLuaModule then
		LogFriendsCallingTelemetryModule(p1 or FriendsCallingTelemetrySurfaceModule.Chat, FriendsCallingTelemetryEventModule.UserStartCall, FriendsCallingTelemetryEventTypeModule.UserAction, nil, { conversationId = ConversationId })
	end
	local FriendsCallingService = game:GetService("FriendsCallingService")
	local Success, Result = pcall(function()
		-- upvalues: FriendsCallingService (copy), ConversationId (copy)
		FriendsCallingService:StartCall({ conversationId = ConversationId })
	end)
	
	if not Success then
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(p1 or FriendsCallingTelemetrySurfaceModule.Chat, FriendsCallingTelemetryEventModule.UserStartCallFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, {
				conversationId = ConversationId,
				error = tostring(Result)
			})
		end
		LoggerModule:debug(`FriendsCallingService:StartCall failed: {tostring(Result)}`)
	end
end