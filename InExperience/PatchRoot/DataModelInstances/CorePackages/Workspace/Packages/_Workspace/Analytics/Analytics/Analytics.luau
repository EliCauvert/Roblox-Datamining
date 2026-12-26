-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AnalyticsReporters = script.Parent.AnalyticsReporters
local DiagModule = require(AnalyticsReporters.Diag)
local EventStreamModule = require(AnalyticsReporters.EventStream)
local GoogleAnalyticsModule = require(AnalyticsReporters.GoogleAnalytics)
local InfluxModule = require(AnalyticsReporters.Influx)
local Module = {}
Module.__index = Module

function Module.new(RbxAnalyticsService1)
	-- upvalues: RbxAnalyticsService (copy), DiagModule (copy), EventStreamModule (copy), GoogleAnalyticsModule (copy), InfluxModule (copy), Module (copy)
	if not RbxAnalyticsService1 then
		RbxAnalyticsService1 = RbxAnalyticsService
	end
	local Data = {
		Diag = DiagModule.new(RbxAnalyticsService1),
		EventStream = EventStreamModule.new(RbxAnalyticsService1),
		GoogleAnalytics = GoogleAnalyticsModule.new(RbxAnalyticsService1),
		InfluxDb = InfluxModule.new(RbxAnalyticsService1)
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module.mock()
	-- upvalues: Module (copy)
	return Module.new({
		ReportCounter = function() end,
		ReportInfluxSeries = function() end,
		ReportStats = function() end,
		SetRBXEvent = function() end,
		SetRBXEventStream = function() end,
		TrackEvent = function() end,
		UpdateHeartbeatObject = function() end,
		SendEventDeferred = function() end
	})
end

return Module