-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RunService = game:GetService("RunService")
local LoggingProtocolModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.LoggingProtocol)
local Data = {
	eventName = "DiscoveryWarning",
	description = "Generic warning message for Discovery surfaces",
	links = "",
	backends = { LoggingProtocolModule.default.TelemetryBackends.Points },
	throttlingPercentage = game:DefineFastInt("DiscoveryWarningEventHundredthsPercent", 0),
	lastUpdated = { 25, 1, 22 }
}
local Data1 = {
	eventName = "DiscoveryWarningCounter",
	throttlingPercentage = 0,
	description = "Counter for the total number of warnings sent",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 25, 1, 22 }
}

return function(p1, Category, ExtraMessage, Tbl)
	-- upvalues: RunService (copy), Data1 (copy), Data (copy)
	local Copy = Tbl and table.clone(Tbl) or {}
	Copy.category = Category
	Copy.extraMessage = ExtraMessage
	
	if RunService:IsStudio() or _G.__TESTEZ_RUNNING_TEST__ or _G.__TEST_SUITE_PACKAGE__ then
		warn(`DiscoveryWarning: [{Category}] {ExtraMessage}`)
	end
	p1:logRobloxTelemetryCounter(Data1, 1, { category = Category })
	p1:logRobloxTelemetryEvent(Data, { Enum.TelemetryStandardizedField.AddOsInfo }, Copy)
end