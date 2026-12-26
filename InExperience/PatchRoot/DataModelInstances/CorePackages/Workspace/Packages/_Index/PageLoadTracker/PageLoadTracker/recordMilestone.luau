-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("PageLoadTracker").Parent.LoggingProtocol)
local PageLoadConfigModule = require(script.Parent.PageLoadConfig)
local _ = require(script.Parent.PageLoadTypes)
local Default = LoggingProtocolModule.default

function recordMilestone(p1)
	-- upvalues: Default (copy), PageLoadConfigModule (copy)
	Default:logRobloxTelemetryEvent(PageLoadConfigModule.PAGE_LOAD_SUMMARY_CONFIG, { Enum.TelemetryStandardizedField.AddOsInfo }, p1)
end

return recordMilestone