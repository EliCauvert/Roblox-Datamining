-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local StarterGui = game:GetService("StarterGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EventStream = require(game:GetService("CorePackages").Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: EventStream (copy), RbxAnalyticsService (copy), StarterGui (copy), Module (copy)
	local Data = {
		evenStream = EventStream.new(RbxAnalyticsService),
		playSessionStart = os.clock()
	}
	
	function Data.sendCoreGuiAnalytic(p1, p2)
		-- upvalues: Data (copy), RbxAnalyticsService (upval)
		Data.evenStream:sendEventDeferred("core_gui_type", "core_gui_type", {
			placeid = tostring(game.PlaceId),
			universeid = tostring(game.GameId),
			type = tostring(p1.Name),
			enabled = tostring(p2),
			sessionid = RbxAnalyticsService:GetSessionId(),
			playSessionDurationMs = tostring((math.round((os.clock() - Data.playSessionStart) * 1000)))
		})
	end
	
	Data.signalConnection = StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType, Enabled)
		-- upvalues: Data (copy)
		Data.sendCoreGuiAnalytic(CoreGuiType, Enabled)
	end)
	setmetatable(Data, Module)
	
	return Data
end

function Module:DisconnectSignal()
	self.signalConnection:Disconnect()
end

local _ = Module.new()

return Module