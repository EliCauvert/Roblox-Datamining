-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local StarterGui = game:GetService("StarterGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EventStream = require(game:GetService("CorePackages").Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: EventStream (copy), RbxAnalyticsService (copy), Module (copy)
	local Data = { evenStream = EventStream.new(RbxAnalyticsService) }
	setmetatable(Data, Module)
	
	return Data
end

function Module:sendCoreGuiFinalAnalytic()
	-- upvalues: RbxAnalyticsService (copy), StarterGui (copy)
	local Data = {
		placeid = tostring(game.PlaceId),
		universeid = tostring(game.GameId),
		sessionid = RbxAnalyticsService:GetSessionId()
	}
	
	for _, EnumItem in Enum.CoreGuiType:GetEnumItems() do
		Data[EnumItem.Name] = tostring(StarterGui:GetCoreGuiEnabled(EnumItem))
	end
	local Text = ""
	pcall(function()
		-- upvalues: Text (ref), StarterGui (upval)
		Text = tostring(StarterGui:GetCore("ResetButtonCallback"))
	end)
	Data.ResetButtonCallback = Text
	self.evenStream:sendEventDeferred("core_gui_final_state", "core_gui_final_state", Data)
end

return Module