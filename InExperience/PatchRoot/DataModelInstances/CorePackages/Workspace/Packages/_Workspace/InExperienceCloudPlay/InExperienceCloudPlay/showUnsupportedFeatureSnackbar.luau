-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local LocalizationService = game:GetService("LocalizationService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local FoundationModule = require(Parent.Foundation)
local InExperienceLocalesModule = require(Parent.InExperienceLocales)
local TransientUIOverlayModule = require(Parent.TransientUIOverlay)
local CloudPlayTelemetryModule = require(InExperienceCloudPlay.CloudPlayTelemetry)
local GetCloudClientServiceModule = require(InExperienceCloudPlay.getCloudClientService)
local FFlagLuaAppCloudClientRobloxRealityNameParamModule = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityNameModule = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)
local CloudPlayUnsupportedFeatureSnackbarSeconds = game:DefineFastInt("CloudPlayUnsupportedFeatureSnackbarSeconds", 4)
local Config = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableCloudPlay",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableCloudPlay"
}
local Config1 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxReality",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxReality"
}
local Config2 = {
	Captures = "Feature.CloudClient.Label.CaptureUnavailableRobloxRealityV2",
	SelfView = "Feature.CloudClient.Label.SelfViewUnavailableRobloxRealityV2"
}
local Config3 = { Captures = "capture", SelfView = "self_view" }

return function(p1)
	-- upvalues: GetCloudClientServiceModule (copy), Config1 (copy), Config (copy), InExperienceLocalesModule (copy), LocalizationService (copy), TransientUIOverlayModule (copy), FFlagLuaAppCloudClientRobloxRealityNameParamModule (copy), Config2 (copy), FStringLuaAppCloudClientRobloxRealityNameModule (copy), FoundationModule (copy), CloudPlayUnsupportedFeatureSnackbarSeconds (copy), CloudPlayTelemetryModule (copy), Config3 (copy)
	local CloudClientServiceModule = GetCloudClientServiceModule()
	local Config4 = if CloudClientServiceModule and CloudClientServiceModule.IsRobloxRealityEnvironment then Config1 else Config
	local NewResult = InExperienceLocalesModule.Localization.new(LocalizationService.RobloxLocaleId)
	TransientUIOverlayModule.displaySnackbar({
		kind = "snackbar",
		title = if FFlagLuaAppCloudClientRobloxRealityNameParamModule and Config4 == Config1 then NewResult:Format(Config2[p1], {
			productName = FStringLuaAppCloudClientRobloxRealityNameModule
		}) else NewResult:Format(Config4[p1]),
		icon = FoundationModule.Enums.IconName.TriangleExclamation
	}, CloudPlayUnsupportedFeatureSnackbarSeconds)
	CloudPlayTelemetryModule.logUnsupportedFeatureShown(Config3[p1])
end