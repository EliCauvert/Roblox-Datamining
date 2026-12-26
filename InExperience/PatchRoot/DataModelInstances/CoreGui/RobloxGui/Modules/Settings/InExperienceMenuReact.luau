-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CorePackages = game:GetService("CorePackages")
local EventIngestService = game:GetService("EventIngestService")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local Analytics = require(CorePackages.Workspace.Packages.Analytics).Analytics
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local InExperienceLocalesModule = require(CorePackages.Workspace.Packages.InExperienceLocales)
local LocalizationModule = require(CorePackages.Workspace.Packages.Localization)
local ServiceProvider = require(CorePackages.Workspace.Packages.RoactServices).RoactServices.ServiceProvider
local RoactServiceTagsModule = require(CorePackages.Workspace.Packages.RoactServiceTags)
local UtilsModule = require(script.Parent.Integrations.Utils)
local AppEventIngestService = RoactServiceTagsModule.AppEventIngestService
local RoactAnalytics = RoactServiceTagsModule.RoactAnalytics
local LocalizationProvider = LocalizationModule.LocalizationProvider
local GetLocalizationServiceStoreFunction = LocalizationModule.GetLocalizationServiceStore
local Localization = InExperienceLocalesModule.Localization
local FoundationProvider = FoundationModule.FoundationProvider
local Data = { colorMode = FoundationModule.Enums.ColorMode.Dark }

return ReactModule.memo(function(p1)
	-- upvalues: GetLocalizationServiceStoreFunction (copy), SignalsReactModule (copy), Localization (copy), ReactModule (copy), ServiceProvider (copy), AppEventIngestService (copy), EventIngest (copy), EventIngestService (copy), RoactAnalytics (copy), Analytics (copy), LocalizationProvider (copy), FoundationProvider (copy), Data (copy), UtilsModule (copy)
	local NewLocalization = Localization.new((SignalsReactModule.useSignalState(GetLocalizationServiceStoreFunction(false).getRobloxLocaleId)))
	
	return ReactModule.createElement(ServiceProvider, {
		services = {
			[AppEventIngestService] = EventIngest.new(EventIngestService),
			[RoactAnalytics] = Analytics.new()
		}
	}, {
		LocalizationProvider = ReactModule.createElement(LocalizationProvider, { localization = NewLocalization }, {
			FoundationProvider = ReactModule.createElement(FoundationProvider, {
				colorMode = p1.theme or Data.colorMode,
				device = UtilsModule.getDeviceType()
			}, p1.children)
		})
	})
end)