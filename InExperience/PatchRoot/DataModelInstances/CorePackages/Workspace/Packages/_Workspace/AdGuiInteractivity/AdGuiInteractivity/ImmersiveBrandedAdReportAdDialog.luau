-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local Parent = AdGuiInteractivity.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local LinkingProtocolModule = require(Parent.LinkingProtocol)
local FoundationModule = require(Parent.Foundation)
local ColorMode = FoundationModule.Enums.ColorMode
local LocalizationModule = require(Parent.Localization)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local HttpModule = require(Parent.Http)
local RoactServicesModule = require(Parent.RoactServices)
local RoactServiceTagsModule = require(Parent.RoactServiceTags)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local ScreenshotModule = require(Parent.Screenshot)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AdsInteractivityTelemetryModule = require(AdGuiInteractivity.AdsInteractivityTelemetry)
local UseRoactServiceFunction = RobloxAppHooksModule.useRoactService
local UseAppPolicyFunction = UniversalAppPolicyModule.useAppPolicy
local AppStyleProvider = UIBloxModule.App.Style.AppStyleProvider
local Constants = UIBloxModule.App.Style.Constants
local DefaultTwoStepReportFlowModule = require(Parent.GenericAbuseReporting.DefaultTwoStepReportFlow)
local Button = FoundationModule.Button
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Default = LinkingProtocolModule.LinkingProtocol.default
local Default1 = LoggingProtocolModule.default
local Url = HttpModule.Url
local ReportCategories = {
	{
		localizationKey = "CoreScripts.Ads.Label.InappropriateAd",
		value = "ABUSE_CATEGORY_INAPPROPRIATE_AD"
	}
}
local NewUrlBuilder = UrlBuilder.new({ path = "illegal-content-reporting", base = Url.BASE_URL })
local NewUrlBuilder1 = UrlBuilder.new({
	path = "store/asset/{assetId}",
	base = Url.CREATOR_HUB_URL
})
local NewUrlBuilder2 = UrlBuilder.new({
	path = "abuse-reporting/v1/abuse-report",
	base = Url.APIS_URL
})
local Data = {
	eventName = "ReportImmersiveBrandedAdTotalCounter",
	description = "This event is fired when the user initiates submitting an immersive branded ad abuse report (before success or failure is known).",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 26, 3, 11 }
}
local Data1 = {
	eventName = "ReportImmersiveBrandedAdSuccessCounter",
	description = "This event is fired when an immersive branded ad abuse report is successfully submitted to the server.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 26, 3, 11 }
}
local Data2 = {
	eventName = "ReportImmersiveBrandedAdFailureCounter",
	description = "This event is fired when submitting an immersive branded ad abuse report fails.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 26, 3, 11 }
}
local Data3 = {
	eventName = "ReportImmersiveBrandedAdHttpFaulreEvent",
	description = "This event is fired when the HTTP request to submit an immersive branded ad abuse report fails.",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	throttlingPercentage = game:DefineFastInt("ReportImmersiveBrandedAdHttpFaulreEventThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 11, 3 }
}

local function logReportImmersiveBrandedAdTotalCounter() --[[ Line: 93 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Default1 (copy), Data (copy)
	Default1:logRobloxTelemetryCounter(Data)
end

local function logReportImmersiveBrandedAdSuccessCounter() --[[ Line: 97 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Default1 (copy), Data1 (copy)
	Default1:logRobloxTelemetryCounter(Data1)
end

local function logReportImmersiveBrandedAdFailureCounter(Reason) --[[ Line: 101 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Default1 (copy), Data2 (copy)
	Default1:logRobloxTelemetryCounter(Data2, 1, { reason = Reason })
end

local function logReportImmersiveBrandedAdHttpFailureEvent(Text: string)
	-- upvalues: Default1 (copy), Data3 (copy)
	local T = {}
	
	if type(Text) == "string" then
		T.error = Text:sub(1, 500)
	elseif type(Text) == "table" then
		if Text.Body and type(Text.Body) == "string" then
			T.body = Text.Body:sub(1, 500)
		end
		if Text.StatusCode and type(Text.StatusCode) == "number" then
			T.statusCode = tostring(Text.StatusCode)
		end
	end
	Default1:logRobloxTelemetryEvent(Data3, nil, T)
end

local function sendImmersiveBrandedAdAbuseReport(Callback, p1): boolean
	-- upvalues: HttpService (copy), Default1 (copy), Data2 (copy), NewUrlBuilder2 (copy), Data1 (copy), logReportImmersiveBrandedAdHttpFailureEvent (copy), logReportImmersiveBrandedAdFailureCounter (copy), logReportImmersiveBrandedAdSuccessCounter (copy)
	local Data = {
		abuseVector = "ad_v2",
		targetType = "ad_v2",
		category = p1.reason,
		comment = p1.comment,
		custom = { SCREENSHOT_ID = p1.screenshotId, PLACE_ID = p1.placeId },
		submitterId = p1.userId,
		targetIdStr = `immersiveBrandedAd/{p1.immersiveBrandedAdId}`
	}
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Data (copy)
		return HttpService:JSONEncode(Data)
	end)
	
	if Success then
		task.spawn(function()
			-- upvalues: NewUrlBuilder2 (upval), Callback (copy), Result (copy), Default1 (upval), Data1 (upval), Data2 (upval), logReportImmersiveBrandedAdHttpFailureEvent (upval), logReportImmersiveBrandedAdSuccessCounter (upval), logReportImmersiveBrandedAdFailureCounter (upval)
			Callback(NewUrlBuilder2(), "POST", { postBody = Result }):andThen(function(_)
				-- upvalues: Default1 (upval), Data1 (upval), logReportImmersiveBrandedAdSuccessCounter (upval)
				logReportImmersiveBrandedAdSuccessCounter()
			end, function(p2)
				-- upvalues: Default1 (upval), Data2 (upval), logReportImmersiveBrandedAdHttpFailureEvent (upval), logReportImmersiveBrandedAdFailureCounter (upval)
				logReportImmersiveBrandedAdFailureCounter("http")
				logReportImmersiveBrandedAdHttpFailureEvent(p2)
			end)
		end)
		
		return true
	else
		logReportImmersiveBrandedAdFailureCounter("jsonEncode")
		
		return false
	end
end

local function ImmersiveBrandedAdReportAdDialog(p1)
	-- upvalues: UseRoactServiceFunction (copy), RoactServiceTagsModule (copy), ReactModule (copy), UseLocalizationFunction (copy), UseAppPolicyFunction (copy), NewUrlBuilder1 (copy), UrlBuilder (copy), NewUrlBuilder (copy), Default (copy), AdsInteractivityTelemetryModule (copy), View (copy), Button (copy), ButtonVariant (copy), InputSize (copy), RunService (copy), Default1 (copy), Data (copy), Data2 (copy), sendImmersiveBrandedAdAbuseReport (copy), ScreenshotModule (copy), DefaultTwoStepReportFlowModule (copy), ReportCategories (copy), logReportImmersiveBrandedAdTotalCounter (copy), logReportImmersiveBrandedAdFailureCounter (copy)
	local ImmersiveBrandedAdId = p1.immersiveBrandedAdId
	local UseRoactServiceResult = UseRoactServiceFunction(RoactServiceTagsModule.RoactNetworking)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseLocalizationResult = UseLocalizationFunction({
		LinkText = "CoreScripts.Ads.Label.IllegalContentReportingLink"
	})
	local UseAppPolicyResult = UseAppPolicyFunction(function(p2)
		return p2.getShowIllegalContentReportingUI()
	end)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: NewUrlBuilder1 (upval), ImmersiveBrandedAdId (copy), UrlBuilder (upval), NewUrlBuilder (upval), Default (upval), AdsInteractivityTelemetryModule (upval), p1 (copy)
		Default:openURL((UrlBuilder.addQueryString(NewUrlBuilder(), {
			contentURL = NewUrlBuilder1({ assetId = ImmersiveBrandedAdId })
		}))):catch(function(_)
			-- upvalues: AdsInteractivityTelemetryModule (upval), p1 (upval)
			AdsInteractivityTelemetryModule.logImmersiveBrandedAdLinkingFailedCounter("reportAd.eudsaIllegalContent")
			p1.onDismiss()
		end)
	end, { ImmersiveBrandedAdId, p1.onDismiss })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ReactModule (upval), View (upval), Button (upval), UseLocalizationResult (copy), ButtonVariant (upval), UseResult (copy), InputSize (upval)
		return ReactModule.createElement(View, {
			tag = "col margin-x-medium padding-top-medium size-full-0 auto-y"
		}, {
			linkButton = ReactModule.createElement(Button, {
				icon = "icons/navigation/externallink",
				text = UseLocalizationResult.LinkText,
				variant = ButtonVariant.Link,
				onActivated = UseResult,
				size = InputSize.Small
			})
		})
	end, { UseResult, UseLocalizationResult.LinkText })
	local UseResult2 = ReactModule.useCallback(function(Reason, Comment)
		-- upvalues: RunService (upval), Default1 (upval), Data (upval), Data2 (upval), UseRefResult (copy), sendImmersiveBrandedAdAbuseReport (upval), UseRoactServiceResult (copy), ImmersiveBrandedAdId (copy), logReportImmersiveBrandedAdTotalCounter (upval), logReportImmersiveBrandedAdFailureCounter (upval)
		if RunService:IsStudio() or _G.__TESTEZ_RUNNING_TEST__ or _G.__TEST_SUITE_PACKAGE__ then
			return true
		end
		logReportImmersiveBrandedAdTotalCounter()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		
		if not LocalPlayer then
			logReportImmersiveBrandedAdFailureCounter("noPlayer")
			
			return false
		elseif UseRefResult.current then
			return (sendImmersiveBrandedAdAbuseReport(UseRoactServiceResult, {
				reason = Reason,
				comment = Comment,
				immersiveBrandedAdId = ImmersiveBrandedAdId,
				screenshotId = UseRefResult.current,
				userId = LocalPlayer.UserId,
				placeId = game.PlaceId
			}))
		else
			logReportImmersiveBrandedAdFailureCounter("noScreenshot")
			
			return false
		end
	end, { ImmersiveBrandedAdId, UseRoactServiceResult })
	ReactModule.useEffect(function()
		-- upvalues: RunService (upval), ScreenshotModule (upval), UseRefResult (copy), UseStateResult2 (copy)
		if not RunService:IsStudio() and not _G.__TESTEZ_RUNNING_TEST__ and not _G.__TEST_SUITE_PACKAGE__ then
			ScreenshotModule.ScreenshotManager:TakeScreenshotWithCallback(function(Current)
				-- upvalues: UseRefResult (upval)
				UseRefResult.current = Current
			end, nil)
		end
		task.defer(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(true)
		end)
	end, {})
	
	if UseStateResult then
		return ReactModule.createElement(ReactModule.Fragment, {}, {
			modal = ReactModule.createElement("TextButton", {
				Text = "",
				BackgroundTransparency = 1,
				Modal = true,
				Size = UDim2.new(0, 0, 0, 0)
			}),
			abuseReportFlow = ReactModule.createElement(DefaultTwoStepReportFlowModule, {
				analyticsContext = "Ad",
				isReportCategoryReadonly = true,
				onCloseProps = { hasPreviousSteps = false, onAbandon = p1.onDismiss },
				onSubmitProps = { hasNextSteps = false, onSubmit = UseResult2 },
				onComplete = p1.onDismiss,
				reportCategories = ReportCategories,
				reportCategoryDefaultKey = ReportCategories[1].value,
				localizationKeys = {
					formTitle = "CoreScripts.Ads.Label.ReportAd",
					completeTitle = "Feature.ReportAbuse.Title.SelectInSceneThankYou",
					completeDescription = "Feature.ReportAbuse.Label.SelectInSceneComplete"
				},
				footerContent = if UseAppPolicyResult then UseResult1 else nil
			})
		})
	else
		return nil
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), RoactServicesModule (copy), RoactServiceTagsModule (copy), HttpModule (copy), HttpService (copy), UniversalAppPolicyModule (copy), AppStyleProvider (copy), ColorMode (copy), Constants (copy), ImmersiveBrandedAdReportAdDialog (copy)
	return ReactModule.createElement(RoactServicesModule.RoactServices.ServiceProvider, {
		services = {
			[RoactServiceTagsModule.RoactNetworking] = HttpModule.NetworkLayers.requestInternalWrapper(HttpService)
		}
	}, {
		policyProvider = ReactModule.createElement(UniversalAppPolicyModule.RoactAppPolicy.Provider, { policy = { UniversalAppPolicyModule.AppFeaturePolicies } }, {
			appStyleProvider = ReactModule.createElement(AppStyleProvider, {
				style = {
					themeName = ColorMode.Dark,
					fontName = Constants.FontName.Gotham
				}
			}, {
				resizeFrame = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Size = UDim2.fromScale(1, 0.6),
					AutomaticSize = Enum.AutomaticSize.Y
				}, {
					reportAdDialog = ReactModule.createElement(ImmersiveBrandedAdReportAdDialog, p1)
				})
			})
		})
	})
end