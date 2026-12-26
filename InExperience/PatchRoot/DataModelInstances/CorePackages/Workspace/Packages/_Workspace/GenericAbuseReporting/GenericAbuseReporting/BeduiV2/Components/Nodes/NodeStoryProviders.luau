-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local AbuseReportAnalyticsProvider = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext).AbuseReportAnalyticsProvider
local ArTranslationProvider = require(GenericAbuseReporting.BeduiV2.Utils.Translate.arTranslation).ArTranslationProvider
local LayoutSlotsModule = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local LoaderContextModule = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local InlineSlots = LayoutSlotsModule.inlineSlots
local LayoutSlotsProvider = LayoutSlotsModule.LayoutSlotsProvider
local OverlaidControlsProvider = LayoutSlotsModule.OverlaidControlsProvider
local LoaderProvider = LoaderContextModule.LoaderProvider
local _UDim2 = UDim2.new(0, 468, 0, 560)
local T = {}
local T1 = {}
local Methods = {
	sendEvent = function(...)
		print("Analytics:", ...)
	end
}

return function(p1)
	-- upvalues: ReactModule (copy), AbuseReportAnalyticsProvider (copy), Methods (copy), ArTranslationProvider (copy), T1 (copy), LoaderProvider (copy), T (copy), LayoutSlotsProvider (copy), InlineSlots (copy), OverlaidControlsProvider (copy), View (copy), _UDim2 (copy), FoundationModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	
	return ReactModule.createElement(AbuseReportAnalyticsProvider, { analytics = Methods }, {
		Translation = ReactModule.createElement(ArTranslationProvider, { translations = p1.translations or T1 }, {
			LoaderCtx = ReactModule.createElement(LoaderProvider, { open = true, loaders = p1.loaders or T }, {
				Layout = ReactModule.createElement(LayoutSlotsProvider, { slots = InlineSlots }, {
					Orientation = ReactModule.createElement(OverlaidControlsProvider, { value = true }, {
						Container = ReactModule.createElement(View, {
							ClipsDescendants = true,
							tag = "col",
							Size = p1.containerSize or _UDim2,
							ref = UseStateResult2
						}, {
							Overlay = UseStateResult and ReactModule.createElement(FoundationModule.OverlayProvider, { gui = UseStateResult }, p1.children) or nil
						})
					})
				})
			})
		})
	})
end