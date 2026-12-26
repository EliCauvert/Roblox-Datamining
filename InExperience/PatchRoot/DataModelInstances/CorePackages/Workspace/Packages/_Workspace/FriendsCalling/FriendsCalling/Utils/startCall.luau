-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local LoggerModule = require(FriendsCalling.Logger)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

return function(p1, p2, Tbl)
	-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), LoggerModule (copy)
	if FFlagFriendsCallingDebugTraceLuaModule then
		LogFriendsCallingTelemetryModule(p2, FriendsCallingTelemetryEventModule.UserStartCall, FriendsCallingTelemetryEventTypeModule.UserAction, nil, Tbl)
	end
	local FriendsCallingService = game:GetService("FriendsCallingService")
	local Success, Result = pcall(function()
		-- upvalues: FriendsCallingService (copy), p1 (copy)
		FriendsCallingService:StartCall(p1)
	end)
	
	if not Success then
		if FFlagFriendsCallingDebugTraceLuaModule then
			local Copy = table.clone(Tbl)
			Copy.error = tostring(Result)
			LogFriendsCallingTelemetryModule(p2, FriendsCallingTelemetryEventModule.UserStartCallFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, Copy)
		end
		LoggerModule:debug("FriendsCallingService:StartCall failed: {}", Result)
	end
end