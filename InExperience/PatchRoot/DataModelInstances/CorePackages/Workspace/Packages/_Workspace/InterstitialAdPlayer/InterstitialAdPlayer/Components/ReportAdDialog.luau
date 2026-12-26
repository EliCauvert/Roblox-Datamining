-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local DefaultTwoStepReportFlowModule = require(Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local UIBloxModule = require(Parent.UIBlox)
local Button = FoundationModule.Button
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ColorMode = FoundationModule.Enums.ColorMode
local InputSize = FoundationModule.Enums.InputSize
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppStudioPrerollAdSimulationModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)
local ReportCategories = {
	{
		localizationKey = "CoreScripts.Ads.Label.InappropriateAd",
		value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"
	}
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), View (copy), Button (copy), ButtonVariant (copy), InputSize (copy), AppStyleProvider (copy), ColorMode (copy), DefaultTwoStepReportFlowModule (copy), FFlagLuaAppStudioPrerollAdSimulationModule (copy), ReportCategories (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		IllegalContent = "CoreScripts.Ads.Label.IllegalContentReportingLink"
	})
	local IllegalContentReportingUrl = p1.illegalContentReportingUrl
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: IllegalContentReportingUrl (copy), ReactModule (upval), View (upval), Button (upval), UseLocalizationResult (copy), ButtonVariant (upval), InputSize (upval), p1 (copy)
		if IllegalContentReportingUrl == nil then
			return nil
		else
			return ReactModule.createElement(View, {
				tag = "col size-full-0 auto-y margin-x-medium padding-top-medium"
			}, {
				IllegalContent = ReactModule.createElement(Button, {
					text = UseLocalizationResult.IllegalContent,
					variant = ButtonVariant.Link,
					size = InputSize.Small,
					onActivated = function()
						-- upvalues: p1 (upval), IllegalContentReportingUrl (copy)
						p1.onOpenExternally(IllegalContentReportingUrl)
					end
				})
			})
		end
	end, {
		UseLocalizationResult.IllegalContent,
		IllegalContentReportingUrl,
		p1.onOpenExternally
	})
	
	return ReactModule.createElement(AppStyleProvider, { style = { themeName = ColorMode.Dark } }, {
		Flow = ReactModule.createElement(DefaultTwoStepReportFlowModule, {
			analyticsContext = "Ad",
			isReportCategoryReadonly = true,
			onCloseProps = { hasPreviousSteps = false, onAbandon = p1.onClose },
			onSubmitProps = { hasNextSteps = false, onSubmit = p1.reportAbuse },
			onComplete = p1.onClose,
			onSubmitAnalytics = if FFlagLuaAppStudioPrerollAdSimulationModule then p1.reportAnalytics else nil,
			reportCategories = ReportCategories,
			reportCategoryDefaultKey = ReportCategories[1].value,
			localizationKeys = {
				formTitle = "CoreScripts.Ads.Label.ReportAd",
				completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
				completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete"
			},
			footerContent = if IllegalContentReportingUrl then UseResult else nil,
			isCentered = if FFlagLuaAppInterstitialAdPlayerR5Module then true else nil
		})
	})
end