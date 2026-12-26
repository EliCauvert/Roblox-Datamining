-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReportToDiagByCountryCodeModule = require(script.Parent.ReportToDiagByCountryCode)
local Module = {}
Module.__index = Module

function Module.new(p1, MetricName)
	assert(MetricName, "metricName is required")
	
	return (setmetatable({ metricName = MetricName, startTime = tick() }, p1))
end

function Module:report()
	-- upvalues: ReportToDiagByCountryCodeModule (copy)
	ReportToDiagByCountryCodeModule(self.metricName, "RoundTripTime", tick() - self.startTime, 100)
end

return Module