-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Default = require(Parent.LoggingProtocol).default
local DashModule = require(Parent.Dash)
local IsSpatialFunction = require(Parent.AppCommonLib).isSpatial
local FFlagAXUnifiedEventCounters = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventCounters

local function getAXCounterV2Metadata(p1)
	-- upvalues: UserInputService (copy), IsSpatialFunction (copy), RunService (copy), HttpService (copy), DashModule (copy)
	local Platform = UserInputService:GetPlatform()
	
	if IsSpatialFunction() then
		Platform = "VR"
	end
	local AssignResult = {
		AppVersion = RunService:GetRobloxVersion(),
		UserAgent = HttpService:GetUserAgent(),
		CoreScriptVersion = RunService:GetCoreScriptVersion(),
		Platform = Platform
	}
	
	if p1 and next(p1) ~= nil then
		AssignResult = DashModule.assign({}, AssignResult, p1)
	end
	return AssignResult
end

return function(Text, p1, p2)
	-- upvalues: Default (copy), getAXCounterV2Metadata (copy), FFlagAXUnifiedEventCounters (copy)
	Default:logRobloxTelemetryCounter({
		description = "Counter to track various Avatar Experience events.",
		links = "",
		eventName = "AvatarExperience_" .. Text,
		backends = { Default.TelemetryBackends.Counter },
		lastUpdated = { 2025, 10, 30 }
	}, FFlagAXUnifiedEventCounters and p2 or 1, (getAXCounterV2Metadata(p1)))
end