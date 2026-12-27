local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayerModule = require(Parent.VideoPlayer)
local FoundationModule = require(Parent.Foundation)
local HttpModule = require(Parent.Http)
local _ = require(Parent.React)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local AbuseReportModule = require(InterstitialAdPlayer.AbuseReport)
local FFlagLuaAppInterstitialAdEndCardModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdPlayerEventsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerEvents)
local InterstitialAdPlayerTelemetryModule = require(InterstitialAdPlayer.InterstitialAdPlayerTelemetry)
local MeasurementTelemetryModule = require(InterstitialAdPlayer.MeasurementTelemetry)
local PlusUpsellModule = require(InterstitialAdPlayer.PlusUpsell)
local _ = require(InterstitialAdPlayer.types)
local LuaAppInterstitialAdLearnMoreUrl = game:DefineFastString("LuaAppInterstitialAdLearnMoreUrl", "")
local FFlagLuaAppInterstitialAdEndCardImageModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlusUpsellModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local FFlagLuaAppInterstitialAdPlusUpsellSheetModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsellSheet)
local Text = HttpModule.Url.APIS_URL .. "abuse-reporting/v1/abuse-report"
local config = {
	eventName = "InterstitialAdReportSentCounter",
	description = "\t\tCounts the interstitial ad's abuse reports the user submitted, so InterstitialAdReportFailedCounter gives a rate.\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 17 }
}
local config1 = {
	eventName = "InterstitialAdReportFailedCounter",
	description = "\t\tCounts the interstitial ad's abuse reports that could not be filed.\n\t\tCustom field \"stage\" is where it failed: user (not signed in), encode or http.\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 19 }
}
local Config = if FFlagLuaAppInterstitialAdEndCardImageModule then {
	eventName = "InterstitialAdEndCardImageCounter",
	description = "\t\t\tCounts the interstitial ad's end card images, the advertiser's own: shown, then how they loaded.\n\t\t\tCustom field \"outcome\": shown (the end card shows one), loaded, or failed (it failed or timed out, and the\n\t\t\tend card dims the last frame). shown less loaded and failed is the users who left before it settled.\n\t\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 7 }
} else nil
local config2 = {
	eventName = "InterstitialAdPlusUpsellCounter",
	description = "\t\tCounts what the interstitial ad's Plus upsell did, so each place it is offered gets its own rates.\n\t\tCustom field \"action\": shown (the chip, once per ad), tapped or subscribed.\n\t\tCustom field \"source\": where it was offered: chip, menu (the player's) or end_card (the end card's menu).\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 4 }
}
local config3 = {
	eventName = "InterstitialAdPlusUpsellUnexpectedCounter",
	description = "\t\tCounts what the interstitial ad's Plus upsell did that the player doesn't expect.\n\t\tCustom field \"outcome\": open_failed (the upsell couldn't open) or the flow's complete reason when it isn't one the\n\t\tplayer handles (UpsellPurchaseFailed, which skipping the purchase result rules out, or a new reason).\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 2 }
}
local Config1 = if FFlagLuaAppInterstitialAdPlusUpsellSheetModule then {
	title = "Subscribe to Plus",
	showTitleIcon = false,
	description = "Subscribe to Plus to explore benefits like no pre-roll ads, and more.",
	showRobuxTransferBenefit = false,
	showPriceOnCta = true,
	compactLayout = true,
	leadingBenefits = {
		{
			text = "No pre-roll ads. You may see other ads on home or in-game.",
			iconName = FoundationModule.Enums.IconName.CirclePlay
		}
	},
	sheetSize = FoundationModule.Enums.DialogSize.Large
} else nil
local EnvironmentModule = {
	plusUpsellSheetOptions = function(FFlagRobloxPlusSheetLayoutOptions)
		-- upvalues: Config1 (copy)
		return if FFlagRobloxPlusSheetLayoutOptions then Config1 else nil
	end
}

local function readAppPolicy(MemStorageService, HttpService, p1)
	local Success, Result = pcall(function()
		-- upvalues: MemStorageService (copy), p1 (copy)
		return MemStorageService:GetItem(`GUAC:{p1}:app-policy`)
	end)
	
	if Success and Result ~= nil and Result ~= "" then
		local Success1, Result1 = pcall(HttpService.JSONDecode, HttpService, Result)
		
		return if Success1 and typeof(Result1) == "table" then Result1 else nil
	else
		return nil
	end
end

local function plusUpsellDeps(HttpService, TelemetryService)
	-- upvalues: HttpModule (copy), Parent (copy), FFlagLuaAppInterstitialAdPlusUpsellSheetModule (copy), EnvironmentModule (copy), config2 (copy), config3 (copy)
	local RequestInternalWrapperResult = HttpModule.NetworkLayers.requestInternalWrapper(HttpService)
	
	return {
		request = function(Text)
			-- upvalues: RequestInternalWrapperResult (copy), HttpModule (upval)
			local v1, v2 = RequestInternalWrapperResult(HttpModule.Url.APIS_URL .. Text, "GET"):await()
			
			return if v1 then v2 else nil
		end,
		openUpsell = function(p1, Callback)
			-- upvalues: Parent (upval), FFlagLuaAppInterstitialAdPlusUpsellSheetModule (upval), EnvironmentModule (upval)
			local RobloxSubscriptionPurchaseAppModule = require(Parent.RobloxSubscriptionPurchaseApp)
			local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseAppModule.RobloxSubscriptionFlowCompleteReason
			local config = {
				[RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded] = "Succeeded",
				[RobloxSubscriptionFlowCompleteReason.UpsellDismissed] = "Dismissed",
				[RobloxSubscriptionFlowCompleteReason.UpsellPurchaseAttempted] = "Attempted"
			}
			local PlusUpsellSheetOptionsResult = if FFlagLuaAppInterstitialAdPlusUpsellSheetModule then EnvironmentModule.plusUpsellSheetOptions(RobloxSubscriptionPurchaseAppModule.Flags.FFlagRobloxPlusSheetLayoutOptions) else nil
			
			return RobloxSubscriptionPurchaseAppModule.initiateRobloxSubscriptionPurchase(PlusUpsellSheetOptionsResult, {
				onFlowComplete = function(p2)
					-- upvalues: Callback (copy), config (copy)
					Callback(config[p2] or tostring(p2))
				end
			}, p1, if PlusUpsellSheetOptionsResult then RobloxSubscriptionPurchaseAppModule.SurfaceName.InterstitialAd else RobloxSubscriptionPurchaseAppModule.SurfaceName.Unspecified, RobloxSubscriptionPurchaseAppModule.SurfaceContext.InGame, { skipWaitingForPurchaseResult = true })
		end,
		wait = function(Duration)
			task.wait(Duration)
		end,
		spawn = function(Callback)
			task.spawn(Callback)
		end,
		count = function(Action, Source)
			-- upvalues: TelemetryService (copy), config2 (upval)
			pcall(function()
				-- upvalues: TelemetryService (upval), config2 (upval), Action (copy), Source (copy)
				TelemetryService:LogCounter(config2, { customFields = { action = Action, source = Source } }, 1)
			end)
		end,
		countUnexpected = function(Outcome)
			-- upvalues: TelemetryService (copy), config3 (upval)
			pcall(function()
				-- upvalues: TelemetryService (upval), config3 (upval), Outcome (copy)
				TelemetryService:LogCounter(config3, { customFields = { outcome = Outcome } }, 1)
			end)
		end
	}
end

local function nowMs()
	return DateTime.now().UnixTimestampMillis
end

function EnvironmentModule.default()
	-- upvalues: HttpModule (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), plusUpsellDeps (copy), LuaAppInterstitialAdLearnMoreUrl (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), FFlagLuaAppInterstitialAdEndCardImageModule (copy), Config (copy), config (copy), config1 (copy), AbuseReportModule (copy), Text (copy), readAppPolicy (copy), UniversalAppPolicyModule (copy), nowMs (copy), PlusUpsellModule (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), MeasurementTelemetryModule (copy), FFlagLuaAppInterstitialAdPlayerEventsModule (copy), InterstitialAdPlayerTelemetryModule (copy), VideoPlayerModule (copy)
	local BrowserService = game:GetService("BrowserService")
	local ContentProvider = game:GetService("ContentProvider")
	local HttpService = game:GetService("HttpService")
	local LinkingService = game:GetService("LinkingService")
	local MemStorageService = game:GetService("MemStorageService")
	local TelemetryService = game:GetService("TelemetryService")
	local UserInputService = game:GetService("UserInputService")
	local WebViewService = game:GetService("WebViewService")
	local RequestInternalWrapperResult = HttpModule.NetworkLayers.requestInternalWrapper(HttpService)
	local WebViewServiceEngineFeature = game:GetEngineFeature("WebViewService")
	local PlusUpsellDepsResult = if FFlagLuaAppInterstitialAdPlusUpsellModule then plusUpsellDeps(HttpService, TelemetryService) else nil
	
	return {
		heartbeat = game:GetService("RunService").Heartbeat,
		inputBegan = UserInputService.InputBegan,
		isTypingText = function(): boolean
			-- upvalues: UserInputService (copy)
			return UserInputService:GetFocusedTextBox() ~= nil
		end,
		leaveRequested = game:GetService("GuiService").ShowLeaveConfirmation,
		openBrowser = function(Url, Callback)
			-- upvalues: WebViewServiceEngineFeature (copy), WebViewService (copy), BrowserService (copy), HttpService (copy)
			return pcall(function()
				-- upvalues: WebViewServiceEngineFeature (upval), WebViewService (upval), Callback (copy), Url (copy), BrowserService (upval), HttpService (upval)
				if WebViewServiceEngineFeature then
					local Connection = nil
					Connection = WebViewService.OnWindowClosed:Connect(function()
						-- upvalues: Connection (ref), WebViewService (upval), Callback (upval)
						Connection:Disconnect()
						WebViewService:CloseWindow()
						Callback()
					end)
					WebViewService:OpenWindow(Url, nil, true, nil, nil, true)
					
					return
				else
					local Connection = nil
					Connection = BrowserService.BrowserWindowClosed:Connect(function()
						-- upvalues: Connection (ref), Callback (upval)
						Connection:Disconnect()
						Callback()
					end)
					BrowserService:SendCommand(HttpService:JSONEncode({
						command = "open",
						visible = true,
						isGenericWebview = true,
						showDomainAsTitle = true,
						url = Url
					}))
				end
			end)
		end,
		closeBrowser = function()
			-- upvalues: WebViewServiceEngineFeature (copy), WebViewService (copy), BrowserService (copy)
			pcall(function()
				-- upvalues: WebViewServiceEngineFeature (upval), WebViewService (upval), BrowserService (upval)
				if WebViewServiceEngineFeature then
					WebViewService:CloseWindow()
					
					return
				else
					BrowserService:CloseBrowserWindow()
				end
			end)
		end,
		openExternally = function(p1)
			-- upvalues: LinkingService (copy)
			task.spawn(function()
				-- upvalues: LinkingService (upval), p1 (copy)
				pcall(LinkingService.OpenUrl, LinkingService, p1)
			end)
		end,
		learnMoreUrl = LuaAppInterstitialAdLearnMoreUrl,
		preloadFonts = function(ContentIdList)
			-- upvalues: ContentProvider (copy)
			ContentProvider:PreloadAsync(ContentIdList)
		end,
		preloadImage = if FFlagLuaAppInterstitialAdPlayerR1Module or FFlagLuaAppInterstitialAdEndCardImageModule then function(p1)
			-- upvalues: ContentProvider (copy)
			task.spawn(function()
				-- upvalues: ContentProvider (upval), p1 (copy)
				pcall(function()
					-- upvalues: ContentProvider (upval), p1 (upval)
					ContentProvider:PreloadAsync({ p1 })
				end)
			end)
		end else nil,
		countEndCardImage = if FFlagLuaAppInterstitialAdEndCardImageModule then function(Outcome)
			-- upvalues: TelemetryService (copy), Config (upval)
			pcall(function()
				-- upvalues: TelemetryService (upval), Config (upval), Outcome (copy)
				TelemetryService:LogCounter(Config, { customFields = { outcome = Outcome } }, 1)
			end)
		end else nil,
		reportAd = function(p1, p2: number, p3, p4): boolean
			-- upvalues: TelemetryService (copy), config (upval), config1 (upval), HttpService (copy), AbuseReportModule (upval), RequestInternalWrapperResult (copy), Text (upval)
			TelemetryService:LogCounter(config, {}, 1)
			
			local function failed(Stage)
				-- upvalues: TelemetryService (upval), config1 (upval)
				TelemetryService:LogCounter(config1, { customFields = { stage = Stage } }, 1)
			end
			
			if p2 <= 0 then
				failed("user")
				
				return false
			end
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, AbuseReportModule.request(p1, p2, p3, p4))
			
			if Success then
				RequestInternalWrapperResult(Text, "POST", { postBody = Result }):catch(function()
					-- upvalues: failed (copy)
					failed("http")
				end)
				
				return true
			else
				failed("encode")
				
				return false
			end
		end,
		illegalContentReportingUrl = function(p1, p2)
			-- upvalues: readAppPolicy (upval), MemStorageService (copy), HttpService (copy), UniversalAppPolicyModule (upval), HttpModule (upval)
			local AppPolicy = readAppPolicy(MemStorageService, HttpService, p2)
			
			return if AppPolicy == nil or UniversalAppPolicyModule.AppFeaturePolicies(AppPolicy).getShowIllegalContentReportingUI() then `{HttpModule.Url.BASE_URL}illegal-content-reporting?contentURL={HttpService:UrlEncode(`{HttpModule.Url.CREATOR_HUB_URL}store/asset/{p1}`)}` else nil
		end,
		nowMs = nowMs,
		offersPlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then function(p1: number): boolean
			-- upvalues: readAppPolicy (upval), MemStorageService (copy), HttpService (copy), UniversalAppPolicyModule (upval), PlusUpsellModule (upval), PlusUpsellDepsResult (copy)
			if p1 <= 0 then
				return false
			else
				local AppPolicy = readAppPolicy(MemStorageService, HttpService, p1)
				
				return (AppPolicy == nil or not UniversalAppPolicyModule.AppFeaturePolicies(AppPolicy).getDisableBlackbirdEntrypoints()) and PlusUpsellModule.isSubscriber(PlusUpsellDepsResult) == false
			end
		end else nil,
		openPlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then function(p1, p2, p3)
			-- upvalues: PlusUpsellModule (upval), PlusUpsellDepsResult (copy)
			return PlusUpsellModule.open(PlusUpsellDepsResult, p1, p2, p3)
		end else nil,
		countPlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then PlusUpsellDepsResult.count else nil,
		ensureLocalPlayer = if FFlagLuaAppInterstitialAdPlusUpsellModule then function(UserId: number)
			local Players = game:GetService("Players")
			
			if UserId > 0 and Players.LocalPlayer == nil then
				pcall(function()
					-- upvalues: Players (copy), UserId (copy)
					local LocalPlayer = Players:CreateLocalPlayer()
					Players:SetLocalPlayerInfo(UserId, LocalPlayer.Name, LocalPlayer.DisplayName, LocalPlayer.MembershipType, LocalPlayer:GetUnder13())
				end)
				
				return
			end
		end else nil,
		gameName = if FFlagLuaAppInterstitialAdEndCardModule then function(AssetId)
			local Success, Result = pcall(function()
				-- upvalues: AssetId (copy)
				return game:GetService("MarketplaceService"):GetProductInfoAsync(AssetId)
			end)
			
			return if Success and Result and typeof(Result.Name) == "string" and Result.Name ~= "" then Result.Name else nil
		end else nil,
		sink = MeasurementTelemetryModule.createSink(TelemetryService, nowMs),
		interstitialAdPlayerTelemetry = if FFlagLuaAppInterstitialAdPlayerEventsModule then InterstitialAdPlayerTelemetryModule else nil,
		VideoDisplay = VideoPlayerModule.VideoDisplay
	}
end

return EnvironmentModule