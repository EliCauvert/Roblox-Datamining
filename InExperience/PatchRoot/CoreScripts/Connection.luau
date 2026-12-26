-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 51.2ms ]]

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TeleportService = game:GetService("TeleportService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local LocalizationService = game:GetService("LocalizationService")
local VRService = game:GetService("VRService")
local CorePackages = game:GetService("CorePackages")
local TelemetryService = game:GetService("TelemetryService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
CorePackages:WaitForChild("Workspace"):WaitForChild("Packages", if game:DefineFastFlag("ConnectionRemoveLoadingTimeout", false) then math.huge else nil)
local PioneerUtilsModule = require(CorePackages.Workspace.Packages.PioneerUtils)
local IsPioneerLaunchFunction = PioneerUtilsModule.isPioneerLaunch
local FFlagErrorPromptUseLeaveGameHelper = require(CorePackages.Workspace.Packages.SharedFlags).FFlagErrorPromptUseLeaveGameHelper
local Players = if FFlagErrorPromptUseLeaveGameHelper or IsPioneerLaunchFunction() then game:GetService("Players") else nil
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local ErrorPromptModule = require(RobloxGui.Modules.ErrorPrompt)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local Logging = require(CorePackages.Workspace.Packages.AppCommonLib).Logging
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local MutedErrorFunction = require(CorePackages.Workspace.Packages.Loggers).mutedError
local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol
local DebugEnableErrorStringTesting = game:DefineFastFlag("DebugEnableErrorStringTesting", false)
local ShouldMuteUnlocalizedError = game:DefineFastFlag("ShouldMuteUnlocalizedError", false)
local ShowScreentimeLockoutKickMessage = game:DefineFastFlag("ShowScreentimeLockoutKickMessage", false)
local Config = {
	eventName = "ConnectionEvent",
	description = "Counter to track connection events.",
	links = "https://roblox.atlassian.net/browse/CSC-585",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2025, 7, 31 }
}
local PotentialClientTimeoutSeconds = game:DefineFastInt("PotentialClientTimeoutSeconds", 7200)
local MaxKickMessageLength = game:DefineFastInt("MaxKickMessageLength", 200)
local RefactorReconnectUnblockTeleport = game:DefineFastFlag("RefactorReconnectUnblockTeleport", false)
local ConnectionEnableAutoReconnect = game:DefineFastFlag("ConnectionEnableAutoReconnect", false)
local ConnectionAutoReconnectFirstDelayMs = game:DefineFastInt("ConnectionAutoReconnectFirstDelayMs", 2000)
local ConnectionAutoReconnectBaseDelayMs = game:DefineFastInt("ConnectionAutoReconnectBaseDelayMs", 5000)
local ConnectionAutoReconnectMaxDelayMs = game:DefineFastInt("ConnectionAutoReconnectMaxDelayMs", 20000)
local ConnectionAutoReconnectJitterMs = game:DefineFastInt("ConnectionAutoReconnectJitterMs", 2000)
local ConnectionAutoReconnectMaxDurationSeconds = game:DefineFastInt("ConnectionAutoReconnectMaxDurationSeconds", 300)
local RbxTransportHandleUniqueErrors = game:DefineFastFlag("RbxTransportHandleUniqueErrors", false)
local RbxTransportUniqueConnectionErrorsEngineFeature = game:GetEngineFeature("RbxTransportUniqueConnectionErrors")
local _Random = if ConnectionEnableAutoReconnect then Random.new() else nil
local CoreGuiOverflowDetectionEngineFeature = game:GetEngineFeature("CoreGuiOverflowDetection")
local FFlagCoreScriptShowTeleportPromptModule = require(RobloxGui.Modules.Flags.FFlagCoreScriptShowTeleportPrompt)
local EnableExperienceGenericChallengeRenderingConnection2 = game:DefineFastFlag("EnableExperienceGenericChallengeRenderingConnection2", false)
local GetFFlagDisplayChannelNameOnErrorPromptModule = require(RobloxGui.Modules.Flags.GetFFlagDisplayChannelNameOnErrorPrompt)

local function safeGetFInt(p1, p2)
	local Success, Result = pcall(function(): number
		-- upvalues: p1 (copy)
		return (tonumber(settings():GetFVariable(p1)))
	end)
	
	return Success and Result or p2
end

local function safeGetFString(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return settings():GetFVariable(p1)
	end)
	
	return Success and Result or p2
end

local function computeAutoReconnectDelaySeconds(Attempt: number) --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConnectionAutoReconnectFirstDelayMs (copy), ConnectionAutoReconnectBaseDelayMs (copy), ConnectionAutoReconnectMaxDelayMs (copy), ConnectionAutoReconnectJitterMs (copy), _Random (ref)
	local ConnectionAutoReconnectFirstDelayMs1 = if Attempt <= 1 then ConnectionAutoReconnectFirstDelayMs elseif Attempt == 2 then ConnectionAutoReconnectBaseDelayMs else math.min(ConnectionAutoReconnectBaseDelayMs * 2 ^ (Attempt - 2), ConnectionAutoReconnectMaxDelayMs)
	
	if ConnectionAutoReconnectJitterMs > 0 then
		ConnectionAutoReconnectFirstDelayMs1 += _Random:NextInteger(0, ConnectionAutoReconnectJitterMs)
	end
	return ConnectionAutoReconnectFirstDelayMs1 / 1000
end

local Str = "DefaultTimeoutTimeMs"
local Success, Result = pcall(function(): number
	-- upvalues: Str (copy)
	return (tonumber(settings():GetFVariable(Str)))
end)
local v1 = (Success and Result or 10000) / 1000
local ReconnectDisabledFFlag = settings():GetFFlag("ReconnectDisabled")
local Str1 = "ReconnectDisabledReason"
local Success1, Result1 = pcall(function()
	-- upvalues: Str1 (copy)
	return settings():GetFVariable(Str1)
end)
local Result1_1 = Success1 and Result1 or "We're sorry, Roblox is temporarily unavailable.  Please try again later."
local CurrentTime = tick()
local AddPlacelaunchDeviceBlock2 = game:DefineFastFlag("AddPlacelaunchDeviceBlock2", false)
local AddContextualPlayabilityConnectionErrors = game:DefineFastFlag("AddContextualPlayabilityConnectionErrors", false)
local AddVipOwnerNotPresentConnectionError = game:DefineFastFlag("AddVipOwnerNotPresentConnectionError", false)
local VipOwnerNotPresentEnableReconnect = game:DefineFastFlag("VipOwnerNotPresentEnableReconnect", false)
local RAKickLogic2 = game:DefineFastFlag("RAKickLogic2", false)
local RAMinEngineVersion = game:DefineFastInt("RAMinEngineVersion", 725)
local Flag = false

if RAKickLogic2 then
	local Number: number? = tonumber(string.match(RunService:GetRobloxVersion(), "%.(%d+)%."))
	
	if Number and RAMinEngineVersion <= Number then
		Flag = true
	end
end
local FFlagConnectionParentalApprovalLeaveOnly = require(CorePackages.Workspace.Packages.SharedFlags).FFlagConnectionParentalApprovalLeaveOnly
local FFlagConnectionUpsellAnalytics = require(CorePackages.Workspace.Packages.SharedFlags).FFlagConnectionUpsellAnalytics
local FFlagPioneerDeferPlayabilityDenialsToJoin = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPioneerDeferPlayabilityDenialsToJoin
local FFlagPioneerLeaveLogsOut = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPioneerLeaveLogsOut
local IsPioneerLaunch = game:DefineFastFlag("PioneerDisconnectReturnsToSignIn", false) and (FFlagPioneerLeaveLogsOut and IsPioneerLaunchFunction())
local ExperienceService = if FFlagPioneerDeferPlayabilityDenialsToJoin then require(CorePackages.Workspace.Packages.ExperienceService).ExperienceService else nil
local FFlagErrorPromptUseLeaveGameHelper1 = FFlagErrorPromptUseLeaveGameHelper or IsPioneerLaunchFunction()
local LeaveGameModule = if FFlagErrorPromptUseLeaveGameHelper1 then require(RobloxGui.Modules.Settings.leaveGame) else nil
local FFlagConnectionRelaunchBuildPlaytest = require(CorePackages.Workspace.Packages.SharedFlags).FFlagConnectionRelaunchBuildPlaytest
local PlaytestReconnectModule = if FFlagConnectionRelaunchBuildPlaytest then require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.playtestReconnect) else nil
local PlacelaunchCollaborationCoreGatedConnectionErrorEngineFeature = game:GetEngineFeature("PlacelaunchCollaborationCoreGatedConnectionError")
local AddServerOutOfMemoryConnectionError = game:DefineFastFlag("AddServerOutOfMemoryConnectionError", false)
local ConnectionErrorServerOutOfMemoryEngineFeature = AddServerOutOfMemoryConnectionError and game:GetEngineFeature("ConnectionErrorServerOutOfMemory")
local ConnectionAmpUpsellOnLeaveModule = require(RobloxGui.Modules.ConnectionAmpUpsellOnLeave)
local BuildRobloxExperienceKickContentModule = require(CorePackages.Workspace.Packages.InterventionShared.buildRobloxExperienceKickContent)
local ShowFeatureRestrictionDirectModule = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions.showFeatureRestrictionDirect)

local function fetchUniverseIdFromPlaceId(PlaceId)
	-- upvalues: Url (copy), HttpRbxApiService (copy), HttpService (copy)
	local Success, Result = pcall(HttpRbxApiService.GetAsyncFullUrl, HttpRbxApiService, (string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, PlaceId)))
	
	if not Success or type(Result) ~= "string" then
		return nil
	end
	local Success1, Result1 = pcall(HttpService.JSONDecode, HttpService, Result)
	
	if Success1 and type(Result1) == "table" then
		local UniverseId: number = Result1.universeId
		
		return if type(UniverseId) == "number" and not (UniverseId <= 0) then UniverseId else nil
	else
		return nil
	end
end

local function translateString(Text, p1)
	-- upvalues: LocalizationService (copy), Localization (copy), Logging (copy)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local NewLocalization = Localization.new(RobloxLocaleId)
	NewLocalization:SetLocale(RobloxLocaleId)
	local Success, Result = pcall(function()
		-- upvalues: NewLocalization (copy), Text (copy), p1 (copy)
		return NewLocalization:Format(Text, p1)
	end)
	
	if Success then
		return Result
	else
		Logging.warn("Failed to translate string with key: " .. Text .. ", LocaleId: " .. RobloxLocaleId)
		
		return ""
	end
end

local Default = nil
local NewCurrentTime = -1
local X = RobloxGui.AbsoluteSize.X
local Y = RobloxGui.AbsoluteSize.Y
local ReconnectConfig = {
	NONE = 1,
	RECONNECT_PLACELAUNCH = 2,
	RECONNECT_DISCONNECT = 3,
	TELEPORT_FAILED = 4,
	IS_RECONNECTING = 5,
	RECONNECT_DISABLED_DISCONNECT = 6,
	RECONNECT_DISABLED_PLACELAUNCH = 7,
	RECONNECT_DISABLED = 8,
	OUT_OF_MEMORY_KEEPPLAYING_LEAVE = 9,
	RECONNECT_CONNECT_FAILURE = 10,
	RECONNECT_DISABLED_CONNECT_FAILURE = 11,
	RECONNECT_AGE_CHECK_REQUIRED = 12,
	RECONNECT_PARENT_APPROVAL_REQUIRED = 13,
	RECONNECT_COLLABORATION_CORE_GATED = 14
}

if ConnectionEnableAutoReconnect then
	ReconnectConfig.AUTO_RECONNECTING = 15
end
local None = ReconnectConfig.NONE
local Ok = Enum.ConnectionError.OK
local Map2 = {
	[ReconnectConfig.RECONNECT_PLACELAUNCH] = "Join Error",
	[ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH] = "Join Error",
	[ReconnectConfig.RECONNECT_DISCONNECT] = "Disconnected",
	[ReconnectConfig.RECONNECT_DISABLED_DISCONNECT] = "Disconnected",
	[ReconnectConfig.TELEPORT_FAILED] = "Teleport Failed",
	[ReconnectConfig.RECONNECT_DISABLED] = "Error",
	[ReconnectConfig.OUT_OF_MEMORY_KEEPPLAYING_LEAVE] = "Low Memory Warning",
	[ReconnectConfig.RECONNECT_CONNECT_FAILURE] = "Connection Failed",
	[ReconnectConfig.RECONNECT_DISABLED_CONNECT_FAILURE] = "Connection Failed",
	[ReconnectConfig.RECONNECT_AGE_CHECK_REQUIRED] = "Join Error",
	[ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED] = "Join Error",
	[ReconnectConfig.RECONNECT_COLLABORATION_CORE_GATED] = "Join Error"
}

if ConnectionEnableAutoReconnect then
	Map2[ReconnectConfig.AUTO_RECONNECTING] = "Disconnected"
end
local Map3 = {
	[ReconnectConfig.RECONNECT_PLACELAUNCH] = "InGame.ConnectionError.Title.JoinError",
	[ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH] = "InGame.ConnectionError.Title.JoinError",
	[ReconnectConfig.RECONNECT_DISCONNECT] = "InGame.ConnectionError.Title.Disconnected",
	[ReconnectConfig.RECONNECT_DISABLED_DISCONNECT] = "InGame.ConnectionError.Title.Disconnected",
	[ReconnectConfig.TELEPORT_FAILED] = "InGame.ConnectionError.Title.TeleportFailed",
	[ReconnectConfig.RECONNECT_DISABLED] = "InGame.CommonUI.Title.Error",
	[ReconnectConfig.OUT_OF_MEMORY_KEEPPLAYING_LEAVE] = "InGame.ConnectionError.Title.LowMemoryWarning",
	[ReconnectConfig.RECONNECT_CONNECT_FAILURE] = "InGame.ConnectionError.Title.ConnectionFailed",
	[ReconnectConfig.RECONNECT_DISABLED_CONNECT_FAILURE] = "InGame.ConnectionError.Title.ConnectionFailed",
	[ReconnectConfig.RECONNECT_AGE_CHECK_REQUIRED] = "InGame.ConnectionError.Title.JoinError",
	[ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED] = "InGame.ConnectionError.Title.JoinError",
	[ReconnectConfig.RECONNECT_COLLABORATION_CORE_GATED] = "InGame.ConnectionError.Title.JoinError"
}

if ConnectionEnableAutoReconnect then
	Map3[ReconnectConfig.AUTO_RECONNECTING] = "InGame.ConnectionError.Title.Disconnected"
end
local Parent = CreateFunction("ScreenGui")({
	Name = "RobloxPromptGui",
	OnTopOfCoreBlur = true,
	DisplayOrder = 9,
	AutoLocalize = false,
	Parent = CoreGui
})
local v2 = CreateFunction("Frame")({
	Name = "promptOverlay",
	BackgroundTransparency = 1,
	Active = false,
	BackgroundColor3 = Color3.new(0, 0, 0),
	Size = UDim2.new(1, 0, 1, 36),
	Position = UDim2.new(0, 0, 0, -36),
	Parent = Parent
})
coroutine.wrap(function()
	-- upvalues: RobloxGui (copy), v2 (copy)
	local ConstantsModule = require(RobloxGui.Modules.TopBar.Constants)
	local ApplyDisplayScaleResult = ConstantsModule.ApplyDisplayScale(ConstantsModule.TopBarHeight)
	v2.Size = UDim2.new(1, 0, 1, ApplyDisplayScaleResult)
	v2.Position = UDim2.new(0, 0, 0, -ApplyDisplayScaleResult)
end)()

local function openCollaboratorsPageForUniverseId(GameId)
	-- upvalues: TelemetryService (copy), Config (copy), Url (copy), LinkingProtocol (copy)
	TelemetryService:LogCounter(Config, {
		customFields = { selectedItem = "ViewCollaboratorsOpenUrl" }
	}, 1)
	LinkingProtocol.default:openURL((string.format("%sdashboard/creations/experiences/%s/safety/collaborators", Url.CREATE_URL, (tostring(GameId)))))
end

local function Callback()
	-- upvalues: TelemetryService (copy), Config (copy), openCollaboratorsPageForUniverseId (copy), fetchUniverseIdFromPlaceId (copy)
	TelemetryService:LogCounter(Config, {
		customFields = { selectedItem = "ViewCollaboratorsInitiated" }
	}, 1)
	local GameId = game.GameId
	
	if GameId and GameId ~= 0 then
		openCollaboratorsPageForUniverseId(GameId)
		
		return
	end
	local PlaceId = game.PlaceId
	
	if PlaceId and PlaceId ~= 0 then
		coroutine.wrap(function()
			-- upvalues: fetchUniverseIdFromPlaceId (upval), PlaceId (copy), TelemetryService (upval), Config (upval), openCollaboratorsPageForUniverseId (upval)
			local UniverseIdFromPlaceId = fetchUniverseIdFromPlaceId(PlaceId)
			
			if UniverseIdFromPlaceId then
				openCollaboratorsPageForUniverseId(UniverseIdFromPlaceId)
			else
				TelemetryService:LogCounter(Config, {
					customFields = { selectedItem = "ViewCollaboratorsUniverseIdLookupFailed" }
				}, 1)
			end
		end)()
	else
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "ViewCollaboratorsMissingPlaceId" }
		}, 1)
	end
end

local Flag1 = nil

local function Callback1()
	-- upvalues: None (ref), ReconnectConfig (copy), TelemetryService (copy), Config (copy), IsPioneerLaunch (copy), Flag1 (ref), RbxAnalyticsService (copy), Default (ref), FFlagConnectionRelaunchBuildPlaytest (copy), PlaytestReconnectModule (ref), TeleportService (copy), FFlagCoreScriptShowTeleportPromptModule (copy), RefactorReconnectUnblockTeleport (copy), GuiService (copy)
	local _ = tick()
	
	if None == ReconnectConfig.IS_RECONNECTING then
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "UserClickWhileReconnecting" }
		}, 1)
		
		return
	end
	if IsPioneerLaunch and Flag1 then return end
	TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ReconnectInitiated" } }, 1)
	RbxAnalyticsService:ReportCounter("ReconnectPrompt-ReconnectActivated")
	None = ReconnectConfig.IS_RECONNECTING
	Default:primaryShimmerPlay()
	local RelaunchPlaceId = if FFlagConnectionRelaunchBuildPlaytest then PlaytestReconnectModule.getRelaunchPlaceId() else nil
	
	if RelaunchPlaceId ~= nil then
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "ReconnectBuildPlaytestRelaunch" }
		}, 1)
		PlaytestReconnectModule.relaunch(RelaunchPlaceId)
		
		return
	end
	TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ReconnectSameServer" } }, 1)
	TeleportService:TeleportReconnect()
	
	if FFlagCoreScriptShowTeleportPromptModule then
		if RefactorReconnectUnblockTeleport then
			TeleportService:UnblockAsync()
			
			return
		end
		GuiService:SetMenuIsOpen(false, "ErrorPrompt")
	end
end

local function v108()
	-- upvalues: None (ref), ReconnectConfig (copy), TelemetryService (copy), Config (copy), FFlagPioneerDeferPlayabilityDenialsToJoin (copy), IsPioneerLaunchFunction (copy), Flag1 (ref), ExperienceService (copy), PioneerUtilsModule (copy), Default (ref), GuiService (copy), TeleportService (copy)
	if None == ReconnectConfig.IS_RECONNECTING then
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "UserClickWhileReconnecting" }
		}, 1)
		
		return
	end
	if not FFlagPioneerDeferPlayabilityDenialsToJoin or not IsPioneerLaunchFunction() then
		local PlaceId = game.PlaceId
		
		if PlaceId and PlaceId ~= 0 then
			TelemetryService:LogCounter(Config, {
				customFields = { selectedItem = "PlacelaunchRetryInitiated" }
			}, 1)
			None = ReconnectConfig.IS_RECONNECTING
			Default:primaryShimmerPlay()
			GuiService:ClearError()
			TeleportService:Teleport(PlaceId)
		else
			TelemetryService:LogCounter(Config, {
				customFields = { selectedItem = "PlacelaunchRetryMissingPlaceId" }
			}, 1)
		end
	elseif not Flag1 then
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "PioneerRetryJoinInitiated" }
		}, 1)
		ExperienceService:LeaveExperienceWithReason(PioneerUtilsModule.PioneerLeaveReason.RetryJoin)
	end
end

local function returnToPioneerSignIn()
	-- upvalues: Flag1 (ref), TelemetryService (copy), Config (copy), LeaveGameModule (ref), PioneerUtilsModule (copy), Players (copy)
	if not Flag1 then
		Flag1 = true
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "PioneerBackToSignInInitiated" }
		}, 1)
		LeaveGameModule(false, {
			inhibitAppRating = true,
			telemetryContext = "ErrorPrompt",
			leaveReason = PioneerUtilsModule.PioneerLeaveReason.Logout,
			skipSessionTelemetry = Players.LocalPlayer == nil
		})
		Flag1 = nil
	end
end

local function Callback2()
	-- upvalues: IsPioneerLaunch (copy), returnToPioneerSignIn (copy), TelemetryService (copy), Config (copy), FFlagErrorPromptUseLeaveGameHelper1 (copy), LeaveGameModule (ref), IsPioneerLaunchFunction (copy), Players (copy), GuiService (copy), RunService (copy)
	if IsPioneerLaunch then
		returnToPioneerSignIn()
		
		return
	end
	TelemetryService:LogCounter(Config, { customFields = { selectedItem = "LeaveInitiated" } }, 1)
	
	if FFlagErrorPromptUseLeaveGameHelper1 then
		LeaveGameModule(false, {
			inhibitAppRating = true,
			telemetryContext = "ErrorPrompt",
			shouldNativeExit = IsPioneerLaunchFunction(),
			skipSessionTelemetry = Players.LocalPlayer == nil
		})
	else
		GuiService.SelectedCoreObject = nil
		RunService.RenderStepped:wait()
		RunService.RenderStepped:wait()
		game:Shutdown()
	end
end

local function Callback3()
	-- upvalues: GuiService (copy)
	GuiService:ClearError()
end

local Config1 = {
	active = false,
	attempt = 0,
	pendingThread = nil,
	nextAttemptAt = 0,
	tickerThread = nil,
	errorCode = nil,
	baseMessage = nil,
	lastRenderedText = nil,
	lastRemaining = nil
}

local function pushErrorToPrompt(p1, p2)
	-- upvalues: Default (ref), GetFFlagDisplayChannelNameOnErrorPromptModule (copy)
	if not Default then return end
	if GetFFlagDisplayChannelNameOnErrorPromptModule() then
		Default:onErrorChanged(p1, p2, true)
	else
		Default:onErrorChanged(p1, p2)
	end
end

local function renderAutoReconnectPrompt()
	-- upvalues: Default (ref), None (ref), ReconnectConfig (copy), Config1 (copy), translateString (copy), GetFFlagDisplayChannelNameOnErrorPromptModule (copy)
	if not Default then return end
	if None ~= ReconnectConfig.AUTO_RECONNECTING and None ~= ReconnectConfig.IS_RECONNECTING then return end
	local Largest: number = if None == ReconnectConfig.IS_RECONNECTING then -1 else math.max(0, (math.ceil(Config1.nextAttemptAt - tick())))
	
	if Largest == Config1.lastRemaining then return end
	Config1.lastRemaining = Largest
	local Attempt = Config1.attempt
	local InGameConnectionErrorReconnectingAttempt = if Largest <= 0 then translateString("InGame.ConnectionError.ReconnectingAttempt", { RBX_ATTEMPT = Attempt }) elseif Largest == 1 then translateString("InGame.ConnectionError.ReconnectingAttemptInSecond", { RBX_ATTEMPT = Attempt }) else translateString("InGame.ConnectionError.ReconnectingAttemptInSeconds", { RBX_ATTEMPT = Attempt, RBX_SECONDS = Largest })
	local Text = if Config1.baseMessage and Config1.baseMessage ~= "" then Config1.baseMessage .. "\n" .. InGameConnectionErrorReconnectingAttempt else InGameConnectionErrorReconnectingAttempt
	
	if Text == Config1.lastRenderedText then return end
	Config1.lastRenderedText = Text
	local ErrorCode = Config1.errorCode
	
	if not Default then return end
	if GetFFlagDisplayChannelNameOnErrorPromptModule() then
		Default:onErrorChanged(Text, ErrorCode, true)
	else
		Default:onErrorChanged(Text, ErrorCode)
	end
end

local function ensureAutoReconnectTicker() --[[ Line: 552 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config1 (copy), renderAutoReconnectPrompt (copy)
	if not Config1.tickerThread then
		Config1.tickerThread = task.spawn(function()
			-- upvalues: Config1 (upval), renderAutoReconnectPrompt (upval)
			while Config1.active do
				task.wait(0.25)
				renderAutoReconnectPrompt()
			end
			Config1.tickerThread = nil
		end)
	end
end

local function cancelAutoReconnect() --[[ Line: 565 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Config1 (copy)
	Config1.active = false
	Config1.attempt = 0
	Config1.nextAttemptAt = 0
	Config1.errorCode = nil
	Config1.baseMessage = nil
	Config1.lastRenderedText = nil
	Config1.lastRemaining = nil
	
	if Config1.pendingThread then
		task.cancel(Config1.pendingThread)
		Config1.pendingThread = nil
	end
	if Config1.tickerThread then
		task.cancel(Config1.tickerThread)
		Config1.tickerThread = nil
	end
end

local function autoReconnectAttemptBucket(Attempt: number): string --[[ Line: 584 | Recovered 1 call inlined by the compiler ]]
	return if Attempt <= 5 then tostring(Attempt) elseif Attempt <= 8 then "6-8" else "9+"
end

local function fireAutoReconnect()
	-- upvalues: Config1 (copy), None (ref), ReconnectConfig (copy), IsPioneerLaunch (copy), Flag1 (ref), TelemetryService (copy), Config (copy), renderAutoReconnectPrompt (copy), Default (ref), TeleportService (copy), FFlagCoreScriptShowTeleportPromptModule (copy), RefactorReconnectUnblockTeleport (copy), GuiService (copy), autoReconnectAttemptBucket (copy)
	Config1.pendingThread = nil
	
	if None == ReconnectConfig.IS_RECONNECTING then return end
	if IsPioneerLaunch and Flag1 then return end
	local Attempt: number = Config1.attempt
	TelemetryService:LogCounter(Config, {
		customFields = {
			selectedItem = "AutoReconnectAttempt",
			attemptBucket = autoReconnectAttemptBucket(Attempt)
		}
	}, 1)
	None = ReconnectConfig.IS_RECONNECTING
	renderAutoReconnectPrompt()
	
	if Default then
		Default:primaryShimmerPlay()
	end
	TeleportService:TeleportReconnect()
	
	if FFlagCoreScriptShowTeleportPromptModule then
		if RefactorReconnectUnblockTeleport then
			TeleportService:UnblockAsync()
			
			return
		end
		GuiService:SetMenuIsOpen(false, "ErrorPrompt")
	end
end

local function scheduleAutoReconnect()
	-- upvalues: Config1 (copy), ConnectionAutoReconnectFirstDelayMs (copy), ConnectionAutoReconnectBaseDelayMs (copy), ConnectionAutoReconnectMaxDelayMs (copy), ConnectionAutoReconnectJitterMs (copy), _Random (ref), TelemetryService (copy), Config (copy), renderAutoReconnectPrompt (copy), fireAutoReconnect (copy), computeAutoReconnectDelaySeconds (copy), ensureAutoReconnectTicker (copy)
	Config1.active = true
	
	if Config1.pendingThread then
		task.cancel(Config1.pendingThread)
		Config1.pendingThread = nil
	end
	Config1.attempt += 1
	local Attempt: number = Config1.attempt
	local AutoReconnectDelaySeconds: number = computeAutoReconnectDelaySeconds(Attempt)
	Config1.nextAttemptAt = tick() + AutoReconnectDelaySeconds
	Config1.lastRenderedText = nil
	Config1.lastRemaining = nil
	TelemetryService:LogCounter(Config, {
		customFields = { selectedItem = "AutoReconnectScheduled" }
	}, 1)
	ensureAutoReconnectTicker()
	Config1.pendingThread = task.delay(AutoReconnectDelaySeconds, fireAutoReconnect)
end

local function autoReconnectNowFunction()
	-- upvalues: None (ref), ReconnectConfig (copy), TelemetryService (copy), Config (copy), IsPioneerLaunch (copy), Flag1 (ref), Config1 (copy), fireAutoReconnect (copy)
	if None == ReconnectConfig.IS_RECONNECTING then
		TelemetryService:LogCounter(Config, {
			customFields = { selectedItem = "UserClickWhileReconnecting" }
		}, 1)
		
		return
	end
	if IsPioneerLaunch and Flag1 then return end
	TelemetryService:LogCounter(Config, {
		customFields = { selectedItem = "AutoReconnectManualNow" }
	}, 1)
	
	if Config1.pendingThread then
		task.cancel(Config1.pendingThread)
		Config1.pendingThread = nil
	end
	fireAutoReconnect()
end

local function Callback4()
	-- upvalues: TelemetryService (copy), Config (copy), Config1 (copy), Callback2 (copy), cancelAutoReconnect (copy)
	TelemetryService:LogCounter(Config, { customFields = { selectedItem = "AutoReconnectLeave" } }, 1)
	cancelAutoReconnect()
	Callback2()
end

local Set = {
	[Enum.ConnectionError.IPRecentlyConnected] = true,
	[Enum.ConnectionError.ConnectionBanned] = true,
	[Enum.ConnectionError.InvalidPassword] = true,
	[Enum.ConnectionError.OurSystemRequiresSecurity] = true,
	[Enum.ConnectionError.IncompatibleProtocolVersion] = true,
	[Enum.ConnectionError.DisconnectLuaKick] = true,
	[Enum.ConnectionError.DisconnectSecurityKeyMismatch] = true,
	[Enum.ConnectionError.DisconnectNewSecurityKeyMismatch] = true,
	[Enum.ConnectionError.DisconnectDuplicateTicket] = true,
	[Enum.ConnectionError.DisconnectWrongVersion] = true,
	[Enum.ConnectionError.DisconnectProtocolMismatch] = true,
	[Enum.ConnectionError.DisconnectBadhash] = true,
	[Enum.ConnectionError.DisconnectIllegalTeleport] = true,
	[Enum.ConnectionError.DisconnectDuplicatePlayer] = true,
	[Enum.ConnectionError.DisconnectCloudEditKick] = true,
	[Enum.ConnectionError.DisconnectOnRemoteSysStats] = true,
	[Enum.ConnectionError.DisconnectBySecurityPolicy] = true,
	[Enum.ConnectionError.DisconnectBlockedIP] = true,
	[Enum.ConnectionError.DisconnectPrivateServerKickout] = true,
	[Enum.ConnectionError.DisconnectCollaboratorPermissionRevoked] = true,
	[Enum.ConnectionError.DisconnectCollaboratorUnderage] = true,
	[Enum.ConnectionError.PlacelaunchFlooded] = true,
	[Enum.ConnectionError.PlacelaunchHashException] = true,
	[Enum.ConnectionError.PlacelaunchHashExpired] = true,
	[Enum.ConnectionError.PlacelaunchUnauthorized] = true,
	[Enum.ConnectionError.PlacelaunchUserLeft] = true,
	[Enum.ConnectionError.PlacelaunchRestricted] = true,
	[Enum.ConnectionError.PlacelaunchUserPrivacyUnauthorized] = true,
	[Enum.ConnectionError.PlacelaunchCreatorBan] = true,
	[Enum.ConnectionError.AndroidAnticheatKick] = true,
	[Enum.ConnectionError.AndroidEmulatorKick] = true,
	[Enum.ConnectionError.AndroidRootedKick] = true
}

if CoreGuiOverflowDetectionEngineFeature then
	Set[Enum.ConnectionError.DisconnectClientFailure] = true
end
if ShowScreentimeLockoutKickMessage then
	Set[Enum.ConnectionError.ScreentimeLockoutKick] = true
end
if AddPlacelaunchDeviceBlock2 then
	Set[Enum.ConnectionError.PlacelaunchDeviceBlock] = true
end
if AddContextualPlayabilityConnectionErrors then
	Set[Enum.ConnectionError.PlacelaunchAgeVerificationRequired] = true
	Set[Enum.ConnectionError.PlacelaunchParentalApprovalRequired] = true
	Set[Enum.ConnectionError.PlacelaunchCoreGated] = true
end
if AddVipOwnerNotPresentConnectionError and not VipOwnerNotPresentEnableReconnect then
	Set[Enum.ConnectionError.PlacelaunchVipOwnerNotPresent] = true
end
local PlacelaunchCollaborationCoreGated = if PlacelaunchCollaborationCoreGatedConnectionErrorEngineFeature then Enum.ConnectionError.PlacelaunchCollaborationCoreGated else nil

if PlacelaunchCollaborationCoreGated then
	Set[PlacelaunchCollaborationCoreGated] = true
end
if RAKickLogic2 and Flag then
	Set[Enum.ConnectionError.DisconnectRemoteAttestationUnsupported] = true
	Set[Enum.ConnectionError.DisconnectRemoteAttestationGeneralFailure] = true
	Set[Enum.ConnectionError.DisconnectRemoteAttestationOSOutOfDate] = true
	Set[Enum.ConnectionError.DisconnectRemoteAttestationBootValidationFailure] = true
end
local T = {}

if ConnectionEnableAutoReconnect then
	T = {
		[Enum.ConnectionError.DisconnectConnectionLost] = true,
		[Enum.ConnectionError.DisconnectTimeout] = true,
		[Enum.ConnectionError.DisconnectRaknetErrors] = true,
		[Enum.ConnectionError.DisconnectReceivePacketError] = true,
		[Enum.ConnectionError.DisconnectReceivePacketStreamError] = true,
		[Enum.ConnectionError.DisconnectSendPacketError] = true,
		[Enum.ConnectionError.DisconnectHashTimeout] = true,
		[Enum.ConnectionError.ReplicatorTimeout] = true,
		[Enum.ConnectionError.NetworkTimeout] = true,
		[Enum.ConnectionError.NetworkInternal] = true,
		[Enum.ConnectionError.NetworkSend] = true
	}
	
	if RbxTransportHandleUniqueErrors and RbxTransportUniqueConnectionErrorsEngineFeature then
		T[Enum.ConnectionError.DisconnectTransportIoInternetError] = true
	end
end
local Map = {
	[ReconnectConfig.RECONNECT_PLACELAUNCH] = {
		{
			Text = "Retry",
			LocalizationKey = "InGame.CommonUI.Button.Retry",
			LayoutOrder = 2,
			Primary = true,
			Callback = if FFlagPioneerDeferPlayabilityDenialsToJoin and IsPioneerLaunchFunction() then v108 else Callback1
		},
		{
			Text = "Cancel",
			LocalizationKey = "Feature.SettingsHub.Action.CancelSearch",
			LayoutOrder = 1,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_DISCONNECT] = {
		{
			Text = "Reconnect",
			LocalizationKey = "InGame.ConnectionError.Button.Reconnect",
			LayoutOrder = 2,
			Primary = true,
			Callback = Callback1
		},
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Callback = Callback2
		}
	},
	[ReconnectConfig.TELEPORT_FAILED] = {
		{
			Text = "OK",
			LocalizationKey = "InGame.CommonUI.Button.Ok",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback3
		}
	},
	[ReconnectConfig.RECONNECT_DISABLED_DISCONNECT] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_DISABLED] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback2
		}
	},
	[ReconnectConfig.OUT_OF_MEMORY_KEEPPLAYING_LEAVE] = {
		{
			Text = "Keep Playing",
			LocalizationKey = "InGame.CommonUI.Button.KeepPlaying",
			LayoutOrder = 1,
			Callback = Callback3
		},
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 2,
			Primary = true,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_CONNECT_FAILURE] = {
		{
			Text = "Retry",
			LocalizationKey = "InGame.CommonUI.Button.Retry",
			LayoutOrder = 2,
			Primary = true,
			Callback = Callback1
		},
		{
			Text = "Cancel",
			LocalizationKey = "Feature.SettingsHub.Action.CancelSearch",
			LayoutOrder = 1,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_DISABLED_CONNECT_FAILURE] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback2
		}
	},
	[ReconnectConfig.RECONNECT_AGE_CHECK_REQUIRED] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Callback = Callback2
		},
		{
			LayoutOrder = 2,
			Primary = true,
			Text = ConnectionAmpUpsellOnLeaveModule.PrimaryButtonText,
			LocalizationKey = ConnectionAmpUpsellOnLeaveModule.PrimaryButtonLocalizationKey,
			Callback = ConnectionAmpUpsellOnLeaveModule.createAgeCheckCallback(Config, v108, 9)
		}
	},
	[ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Callback = Callback2
		},
		{
			LayoutOrder = 2,
			Primary = true,
			Text = ConnectionAmpUpsellOnLeaveModule.PrimaryButtonText,
			LocalizationKey = ConnectionAmpUpsellOnLeaveModule.PrimaryButtonLocalizationKey,
			Callback = ConnectionAmpUpsellOnLeaveModule.createParentalApprovalCallback(Config, v108, 9)
		}
	}
}

if FFlagConnectionParentalApprovalLeaveOnly then
	Map[ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED] = {
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Primary = true,
			Callback = Callback2
		}
	}
end
Map[ReconnectConfig.RECONNECT_COLLABORATION_CORE_GATED] = {
	{
		Text = "Ok",
		LocalizationKey = "InGame.ConnectionError.Action.Ok",
		LayoutOrder = 1,
		Callback = Callback2
	},
	{
		Text = "View collaborators",
		LocalizationKey = "InGame.ConnectionError.Action.ViewCollaborators",
		LayoutOrder = 2,
		Primary = true,
		Callback = Callback
	}
}

if ConnectionEnableAutoReconnect then
	Map[ReconnectConfig.AUTO_RECONNECTING] = {
		{
			Text = "Reconnect Now",
			LocalizationKey = "InGame.ConnectionError.Button.ReconnectNow",
			LayoutOrder = 2,
			Primary = true,
			Callback = autoReconnectNowFunction
		},
		{
			Text = "Leave",
			LocalizationKey = "Feature.SettingsHub.Label.LeaveButton",
			LayoutOrder = 1,
			Callback = Callback4
		}
	}
end
if IsPioneerLaunchFunction() then
	for _, Value2 in pairs(Map) do
		for _, Value1 in ipairs(Value2) do
			if Value1.Callback == Callback2 or Value1.Callback == Callback4 then
				Value1.Text = if IsPioneerLaunch then "Back" else "Quit"
				Value1.LocalizationKey = if IsPioneerLaunch then "CommonUI.Controls.Action.Back" else "Feature.SettingsHub.Label.QuitButton"
			end
		end
	end
end
local Methods = {
	[ReconnectConfig.NONE] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = false
		v2.Transparency = 1
	end,
	[ReconnectConfig.RECONNECT_DISCONNECT] = function()
		-- upvalues: VRService (copy), RunService (copy), v2 (copy)
		if VRService.VREnabled then
			RunService:SetRobloxGuiFocused(false)
		else
			RunService:SetRobloxGuiFocused(true)
		end
		v2.Active = true
		v2.Transparency = 1
	end,
	[ReconnectConfig.RECONNECT_PLACELAUNCH] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = true
		v2.Transparency = 0.3
	end,
	[ReconnectConfig.TELEPORT_FAILED] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = true
		v2.Transparency = 0.3
	end,
	[ReconnectConfig.RECONNECT_DISABLED_DISCONNECT] = function()
		-- upvalues: VRService (copy), RunService (copy), v2 (copy)
		if VRService.VREnabled then
			RunService:SetRobloxGuiFocused(false)
		else
			RunService:SetRobloxGuiFocused(true)
		end
		v2.Active = true
		v2.Transparency = 1
	end,
	[ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = true
		v2.Transparency = 0.3
	end,
	[ReconnectConfig.RECONNECT_DISABLED] = function()
		-- upvalues: VRService (copy), RunService (copy), v2 (copy)
		if VRService.VREnabled then
			RunService:SetRobloxGuiFocused(false)
		else
			RunService:SetRobloxGuiFocused(true)
		end
		v2.Active = true
		v2.Transparency = 1
	end,
	[ReconnectConfig.RECONNECT_CONNECT_FAILURE] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = true
		v2.Transparency = 0.3
	end,
	[ReconnectConfig.RECONNECT_DISABLED_CONNECT_FAILURE] = function()
		-- upvalues: RunService (copy), v2 (copy)
		RunService:SetRobloxGuiFocused(false)
		v2.Active = true
		v2.Transparency = 0.3
	end
}
local Method = Methods[ReconnectConfig.RECONNECT_PLACELAUNCH]
Methods[ReconnectConfig.RECONNECT_AGE_CHECK_REQUIRED] = Method
Methods[ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED] = Method

Methods[ReconnectConfig.RECONNECT_COLLABORATION_CORE_GATED] = function()
	-- upvalues: RunService (copy), v2 (copy)
	RunService:SetRobloxGuiFocused(false)
	v2.Active = true
	v2.Transparency = 0.3
end

if ConnectionEnableAutoReconnect then
	Methods[ReconnectConfig.AUTO_RECONNECTING] = Methods[ReconnectConfig.RECONNECT_DISCONNECT]
end
local function onEnter(AutoReconnecting, IsPlacelaunchErrorsMatch)
	-- upvalues: Default (ref), DebugEnableErrorStringTesting (copy), ErrorPromptModule (copy), v2 (copy), X (ref), Y (ref), Methods (copy), Map2 (copy), Map3 (copy), Map (copy), FFlagPioneerDeferPlayabilityDenialsToJoin (copy), Callback2 (copy), returnToPioneerSignIn (copy)
	if not Default then
		Default = ErrorPromptModule.new("Default", {
			MenuIsOpenKey = "ConnectionErrorPrompt",
			PlayAnimation = not DebugEnableErrorStringTesting
		})
		Default:setParent(v2)
		Default:resizeWidthAndHeight(X, Y)
	end
	if Methods[AutoReconnecting] then
		Methods[AutoReconnecting]()
	end
	Default:setErrorTitle(Map2[AutoReconnecting], Map3[AutoReconnecting])
	local Entry = Map[AutoReconnecting]
	
	if FFlagPioneerDeferPlayabilityDenialsToJoin and IsPlacelaunchErrorsMatch and Entry then
		for i, Value in ipairs(Entry) do
			if Value.Callback == Callback2 then
				local Copy = table.clone(Value)
				Copy.Text = "Back"
				Copy.LocalizationKey = "CommonUI.Controls.Action.Back"
				Copy.Callback = returnToPioneerSignIn
				Entry = table.clone(Entry)
				Entry[i] = Copy
				break
			end
		end
	end
	Default:updateButtons(Entry)
end

local function onExit(None) --[[ Line: 1083 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ReconnectConfig (copy), Default (ref)
	if None == ReconnectConfig.IS_RECONNECTING then
		Default:primaryShimmerStop()
	end
end

local function stateTransit(ConnectionError, ConnectionError1, None)
	-- upvalues: ReconnectConfig (copy), ReconnectDisabledFFlag (copy), CurrentTime (ref), NewCurrentTime (ref), v1 (copy), Ok (ref), Set (copy), TelemetryService (copy), Config (copy), RbxAnalyticsService (copy), FFlagConnectionRelaunchBuildPlaytest (copy), PlaytestReconnectModule (ref), ConnectionEnableAutoReconnect (copy), T (ref), ConnectionAmpUpsellOnLeaveModule (copy), FFlagConnectionUpsellAnalytics (copy), PlacelaunchCollaborationCoreGated (copy), PotentialClientTimeoutSeconds (copy), Config1 (copy), ConnectionAutoReconnectMaxDurationSeconds (copy)
	if ConnectionError1 == Enum.ConnectionError.OK then
		return ReconnectConfig.NONE
	end
	if None == ReconnectConfig.NONE then
		if ReconnectDisabledFFlag then
			return ReconnectConfig.RECONNECT_DISABLED
		end
		CurrentTime = tick()
		assert(ConnectionError1 ~= Enum.ConnectionError.OK)
		
		if ConnectionError == Enum.ConnectionError.OK then
			return ReconnectConfig.RECONNECT_DISCONNECT
		end
		if ConnectionError == Enum.ConnectionError.ConnectErrors then
			NewCurrentTime = tick() + v1
			Ok = Enum.ConnectionError.ConnectErrors
			
			if Set[ConnectionError1] then
				return ReconnectConfig.RECONNECT_DISABLED_CONNECT_FAILURE
			else
				TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ConnectError" } }, 1)
				TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ConnectFailed" } }, 1)
				
				return ReconnectConfig.RECONNECT_CONNECT_FAILURE
			end
		elseif ConnectionError == Enum.ConnectionError.DisconnectErrors then
			NewCurrentTime = tick() + v1
			Ok = Enum.ConnectionError.DisconnectErrors
			
			if ConnectionError1 == Enum.ConnectionError.DisconnectOutOfMemoryKeepPlayingLeave then
				return ReconnectConfig.OUT_OF_MEMORY_KEEPPLAYING_LEAVE
			elseif Set[ConnectionError1] then
				return ReconnectConfig.RECONNECT_DISABLED_DISCONNECT
			else
				TelemetryService:LogCounter(Config, { customFields = { selectedItem = "Disconnected" } }, 1)
				RbxAnalyticsService:ReportCounter("ReconnectPrompt-Disconnect")
				
				return if FFlagConnectionRelaunchBuildPlaytest and PlaytestReconnectModule.getRelaunchPlaceId() ~= nil then ReconnectConfig.RECONNECT_DISCONNECT elseif ConnectionEnableAutoReconnect and T[ConnectionError1] then ReconnectConfig.AUTO_RECONNECTING else ReconnectConfig.RECONNECT_DISCONNECT
			end
		elseif ConnectionError == Enum.ConnectionError.PlacelaunchErrors then
			Ok = Enum.ConnectionError.PlacelaunchErrors
			local AgeVerificationRequiredEnum = ConnectionAmpUpsellOnLeaveModule.AgeVerificationRequiredEnum
			
			if AgeVerificationRequiredEnum and ConnectionError1 == AgeVerificationRequiredEnum then
				TelemetryService:LogCounter(Config, {
					customFields = { selectedItem = "PlaceLaunchAgeVerificationRequired" }
				}, 1)
				
				if FFlagConnectionUpsellAnalytics then
					ConnectionAmpUpsellOnLeaveModule.fireImpressionAgeCheck(Config, game.PlaceId)
				end
				return ReconnectConfig.RECONNECT_AGE_CHECK_REQUIRED
			else
				local ParentalApprovalRequiredEnum = ConnectionAmpUpsellOnLeaveModule.ParentalApprovalRequiredEnum
				
				if ParentalApprovalRequiredEnum and ConnectionError1 == ParentalApprovalRequiredEnum then
					TelemetryService:LogCounter(Config, {
						customFields = { selectedItem = "PlaceLaunchParentalApprovalRequired" }
					}, 1)
					
					if FFlagConnectionUpsellAnalytics then
						ConnectionAmpUpsellOnLeaveModule.fireImpressionParentalApproval(Config, game.PlaceId)
					end
					return ReconnectConfig.RECONNECT_PARENT_APPROVAL_REQUIRED
				elseif PlacelaunchCollaborationCoreGated and ConnectionError1 == PlacelaunchCollaborationCoreGated then
					TelemetryService:LogCounter(Config, {
						customFields = { selectedItem = "PlaceLaunchCollaborationCoreGated" }
					}, 1)
					
					return ReconnectConfig.RECONNECT_COLLABORATION_CORE_GATED
				elseif Set[ConnectionError1] then
					return ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH
				else
					TelemetryService:LogCounter(Config, { customFields = { selectedItem = "PlaceLaunchError" } }, 1)
					RbxAnalyticsService:ReportCounter("ReconnectPrompt-PlaceLaunch")
					
					return ReconnectConfig.RECONNECT_PLACELAUNCH
				end
			end
		elseif ConnectionError == Enum.ConnectionError.TeleportErrors then
			TelemetryService:LogCounter(Config, { customFields = { selectedItem = "TeleportError" } }, 1)
			RbxAnalyticsService:ReportCounter("ReconnectPrompt-TeleportFailed")
			
			return ReconnectConfig.TELEPORT_FAILED
		end
	end
	if None == ReconnectConfig.IS_RECONNECTING then
		TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ReconnectFailed" } }, 1)
		RbxAnalyticsService:ReportCounter("ReconnectPrompt-ReconnectFailed")
		
		if ConnectionError == Enum.ConnectionError.TeleportErrors then
			if CurrentTime + PotentialClientTimeoutSeconds < tick() then
				TelemetryService:LogCounter(Config, { customFields = { selectedItem = "ReconnectTimedOut" } }, 1)
				
				return if Ok == Enum.ConnectionError.PlacelaunchErrors then ReconnectConfig.RECONNECT_DISABLED_PLACELAUNCH else ReconnectConfig.RECONNECT_DISABLED_DISCONNECT
			end
			if Ok == Enum.ConnectionError.PlacelaunchErrors then
				TelemetryService:LogCounter(Config, {
					customFields = { selectedItem = "PlaceLaunchReconnectFailed" }
				}, 1)
				
				return ReconnectConfig.RECONNECT_PLACELAUNCH
			end
			if Ok == Enum.ConnectionError.DisconnectErrors then
				TelemetryService:LogCounter(Config, {
					customFields = { selectedItem = "DisconnectReconnectFailed" }
				}, 1)
				
				if ConnectionEnableAutoReconnect and Config1.active then
					if ConnectionAutoReconnectMaxDurationSeconds <= 0 or tick() <= CurrentTime + ConnectionAutoReconnectMaxDurationSeconds then
						return ReconnectConfig.AUTO_RECONNECTING
					end
					TelemetryService:LogCounter(Config, {
						customFields = { selectedItem = "AutoReconnectExhausted" }
					}, 1)
				end
				return ReconnectConfig.RECONNECT_DISCONNECT
			elseif Ok == Enum.ConnectionError.ConnectErrors then
				TelemetryService:LogCounter(Config, {
					customFields = { selectedItem = "ConnectReconnectFailed" }
				}, 1)
				
				return ReconnectConfig.RECONNECT_CONNECT_FAILURE
			end
		end
	end
	return if ConnectionEnableAutoReconnect and None == ReconnectConfig.AUTO_RECONNECTING then if ReconnectDisabledFFlag then ReconnectConfig.RECONNECT_DISABLED elseif ConnectionError == Enum.ConnectionError.DisconnectErrors and Set[ConnectionError1] then ReconnectConfig.RECONNECT_DISABLED_DISCONNECT else None else None
end

local function getCreatorBanString(p1)
	-- upvalues: GuiService (copy), translateString (copy)
	local ErrorDetails = GuiService:GetErrorDetails()
	
	if not ErrorDetails then
		return p1
	end
	local InGameConnectionErrorCreatorBanNoTime = nil
	if ErrorDetails.time then
		local Minutes = ErrorDetails.minutes
		local Hours: number = ErrorDetails.hours
		local Days: number = ErrorDetails.days
		local InGameConnectionErrorCreatorBanMinutesSingular = if Minutes == 1 then translateString("InGame.ConnectionError.CreatorBanMinutesSingular") else translateString("InGame.ConnectionError.CreatorBanMinutesPlural", { RBX_TIME_MINUTES = Minutes })
		local InGameConnectionErrorCreatorBanHoursSingular = if Hours == 1 then translateString("InGame.ConnectionError.CreatorBanHoursSingular") else translateString("InGame.ConnectionError.CreatorBanHoursPlural", { RBX_TIME_HOURS = Hours })
		local InGameConnectionErrorCreatorBanDaysSingular = if Days == 1 then translateString("InGame.ConnectionError.CreatorBanDaysSingular") else translateString("InGame.ConnectionError.CreatorBanDaysPlural", { RBX_TIME_DAYS = Days })
		
		if InGameConnectionErrorCreatorBanMinutesSingular == "" or InGameConnectionErrorCreatorBanHoursSingular == "" or InGameConnectionErrorCreatorBanDaysSingular == "" then
			return p1
		end
		local InGameConnectionErrorCreatorBanMinutesSingular1: string = InGameConnectionErrorCreatorBanMinutesSingular
		
		if Hours > 0 then
			InGameConnectionErrorCreatorBanMinutesSingular1 = InGameConnectionErrorCreatorBanHoursSingular .. ", " .. InGameConnectionErrorCreatorBanMinutesSingular1
		end
		if Days > 0 then
			InGameConnectionErrorCreatorBanMinutesSingular1 = InGameConnectionErrorCreatorBanDaysSingular .. ", " .. InGameConnectionErrorCreatorBanMinutesSingular1
		end
		InGameConnectionErrorCreatorBanNoTime = translateString("InGame.ConnectionError.CreatorBanWithTime", {
			RBX_TIME_REMAINING = InGameConnectionErrorCreatorBanMinutesSingular1
		})
	else
		InGameConnectionErrorCreatorBanNoTime = translateString("InGame.ConnectionError.CreatorBanNoTime")
	end
	if InGameConnectionErrorCreatorBanNoTime == "" then
		return p1
	end
	local DisplayReason = ErrorDetails.displayReason
	
	if DisplayReason and DisplayReason ~= "" then
		local InGameConnectionErrorCreatorBanMessage = translateString("InGame.ConnectionError.CreatorBanMessage", { RBX_STR = DisplayReason })
		
		return if InGameConnectionErrorCreatorBanMessage == "" then p1 else InGameConnectionErrorCreatorBanNoTime .. " " .. InGameConnectionErrorCreatorBanMessage
	else
		return InGameConnectionErrorCreatorBanNoTime
	end
end

local RemoveRefToMissingLocInConnection = game:DefineFastFlag("RemoveRefToMissingLocInConnection", false)
local Map1 = {
	[Enum.ConnectionError.ConnectErrors] = "InGame.ConnectionError.ConnectErrors",
	[Enum.ConnectionError.AlreadyConnected] = "InGame.ConnectionError.ConnectionFailedWaitAndTry",
	[Enum.ConnectionError.NoFreeIncomingConnections] = "InGame.ConnectionError.ConnectionFailedWaitAndTry",
	[Enum.ConnectionError.IPRecentlyConnected] = "InGame.ConnectionError.ConnectErrors",
	[Enum.ConnectionError.ConnectionBanned] = "InGame.ConnectionError.ConnectionBanned",
	[Enum.ConnectionError.InvalidPassword] = "InGame.ConnectionError.ConnectionFailedRobloxVersion",
	[Enum.ConnectionError.OurSystemRequiresSecurity] = "InGame.ConnectionError.ConnectionFailedRobloxVersion",
	[Enum.ConnectionError.IncompatibleProtocolVersion] = "InGame.ConnectionError.ConnectionFailedRobloxVersion",
	[Enum.ConnectionError.DisconnectErrors] = "InGame.ConnectionError.DisconnectErrors",
	[Enum.ConnectionError.DisconnectBadhash] = "InGame.ConnectionError.DisconnectBadhash",
	[Enum.ConnectionError.DisconnectSecurityKeyMismatch] = "InGame.ConnectionError.DisconnectSecurityKeyMismatch",
	[Enum.ConnectionError.DisconnectProtocolMismatch] = "InGame.ConnectionError.DisconnectProtocolMismatch",
	[Enum.ConnectionError.DisconnectReceivePacketError] = "InGame.ConnectionError.DisconnectReceivePacketError",
	[Enum.ConnectionError.DisconnectReceivePacketStreamError] = "InGame.ConnectionError.DisconnectReceivePacketStreamError",
	[Enum.ConnectionError.DisconnectSendPacketError] = "InGame.ConnectionError.DisconnectSendPacketError",
	[Enum.ConnectionError.DisconnectIllegalTeleport] = "InGame.ConnectionError.DisconnectIllegalTeleport",
	[Enum.ConnectionError.DisconnectDuplicatePlayer] = "InGame.ConnectionError.DisconnectDuplicatePlayer",
	[Enum.ConnectionError.DisconnectDuplicateTicket] = "InGame.ConnectionError.DisconnectDuplicateTicket",
	[Enum.ConnectionError.DisconnectTimeout] = "InGame.ConnectionError.DisconnectTimeout",
	[Enum.ConnectionError.DisconnectLuaKick] = "InGame.ConnectionError.DisconnectLuaKick",
	[Enum.ConnectionError.DisconnectOnRemoteSysStats] = "InGame.ConnectionError.DisconnectOnRemoteSysStats",
	[Enum.ConnectionError.DisconnectHashTimeout] = "InGame.ConnectionError.DisconnectHashTimeout",
	[Enum.ConnectionError.DisconnectCloudEditKick] = "InGame.ConnectionError.DisconnectCloudEditKick",
	[Enum.ConnectionError.DisconnectPlayerless] = "InGame.ConnectionError.DisconnectPlayerless",
	[Enum.ConnectionError.DisconnectNewSecurityKeyMismatch] = "InGame.ConnectionError.DisconnectNewSecurityKeyMismatch",
	[Enum.ConnectionError.DisconnectEvicted] = "InGame.ConnectionError.DisconnectEvicted",
	[Enum.ConnectionError.DisconnectDevMaintenance] = "InGame.ConnectionError.DisconnectDevMaintenance",
	[Enum.ConnectionError.DisconnectRobloxMaintenance] = "InGame.ConnectionError.DisconnectRobloxMaintenance",
	[Enum.ConnectionError.DisconnectRejoin] = "InGame.ConnectionError.DisconnectRejoin",
	[Enum.ConnectionError.DisconnectConnectionLost] = "InGame.ConnectionError.DisconnectConnectionLost",
	[Enum.ConnectionError.DisconnectIdle] = "InGame.ConnectionError.DisconnectIdle",
	[Enum.ConnectionError.DisconnectRaknetErrors] = "InGame.ConnectionError.DisconnectRaknetErrors",
	[Enum.ConnectionError.DisconnectWrongVersion] = "InGame.ConnectionError.DisconnectWrongVersion",
	[Enum.ConnectionError.DisconnectBySecurityPolicy] = "InGame.ConnectionError.DisconnectBlockedConnection",
	[Enum.ConnectionError.DisconnectBlockedIP] = "InGame.ConnectionError.DisconnectBlockedConnection",
	[Enum.ConnectionError.DisconnectClientFailure] = "InGame.ConnectionError.DisconnectClientFailure",
	[Enum.ConnectionError.DisconnectClientRequest] = "InGame.ConnectionError.DisconnectClientRequest",
	[Enum.ConnectionError.DisconnectPrivateServerKickout] = "InGame.ConnectionError.DisconnectPrivateServerKickout",
	[Enum.ConnectionError.DisconnectModeratedGame] = "InGame.ConnectionError.ServerShutdown",
	[Enum.ConnectionError.ServerShutdown] = "InGame.ConnectionError.ServerShutdown",
	[Enum.ConnectionError.ReplicatorTimeout] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.PlayerRemoved] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.DisconnectOutOfMemoryKeepPlayingLeave] = "InGame.ConnectionError.DisconnectOutOfMemoryKeepPlayingLeave",
	[Enum.ConnectionError.DisconnectRomarkEndOfTest] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.DisconnectCollaboratorPermissionRevoked] = "InGame.ConnectionError.DisconnectCollaboratorPermissionRevoked",
	[Enum.ConnectionError.DisconnectCollaboratorUnderage] = "InGame.ConnectionError.DisconnectCollaboratorUnderage",
	[Enum.ConnectionError.NetworkInternal] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.NetworkSend] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.NetworkTimeout] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.NetworkMisbehavior] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.NetworkSecurity] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.ReplacementReady] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.ServerEmpty] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.PhantomFreeze] = "InGame.ConnectionError.DisconnectTryAgain",
	[Enum.ConnectionError.AndroidAnticheatKick] = "InGame.ConnectionError.AndroidAnticheatKick",
	[Enum.ConnectionError.AndroidEmulatorKick] = "InGame.ConnectionError.AndroidEmulatorKick",
	[Enum.ConnectionError.PlacelaunchErrors] = "InGame.ConnectionError.PlacelaunchErrors",
	[Enum.ConnectionError.PlacelaunchDisabled] = "InGame.ConnectionError.PlacelaunchDisabled",
	[Enum.ConnectionError.PlacelaunchError] = "InGame.ConnectionError.PlacelaunchError",
	[Enum.ConnectionError.PlacelaunchGameEnded] = "InGame.ConnectionError.PlacelaunchGameEnded",
	[Enum.ConnectionError.PlacelaunchGameFull] = "InGame.ConnectionError.PlacelaunchGameFull",
	[Enum.ConnectionError.PlacelaunchUserLeft] = "InGame.ConnectionError.PlacelaunchUserLeft",
	[Enum.ConnectionError.PlacelaunchRestricted] = "InGame.ConnectionError.PlacelaunchRestricted",
	[Enum.ConnectionError.PlacelaunchUnauthorized] = "InGame.ConnectionError.PlacelaunchUnauthorized",
	[Enum.ConnectionError.PlacelaunchFlooded] = "InGame.ConnectionError.PlacelaunchFlooded",
	[Enum.ConnectionError.PlacelaunchHashExpired] = "InGame.ConnectionError.PlacelaunchHashExpired",
	[Enum.ConnectionError.PlacelaunchHashException] = "InGame.ConnectionError.PlacelaunchHashException",
	[Enum.ConnectionError.PlacelaunchPartyCannotFit] = "InGame.ConnectionError.PlacelaunchPartyCannotFit",
	[Enum.ConnectionError.PlacelaunchHttpError] = "InGame.ConnectionError.PlacelaunchHttpError",
	[Enum.ConnectionError.PlacelaunchUserPrivacyUnauthorized] = "InGame.ConnectionError.PlacelaunchUserPrivacyUnauthorized",
	[Enum.ConnectionError.PlacelaunchCreatorBan] = "InGame.ConnectionError.CreatorBanNoTime",
	[Enum.ConnectionError.PlacelaunchCustomMessage] = if RemoveRefToMissingLocInConnection then nil else "InGame.ConnectionError.PlacelaunchCustomMessage",
	[Enum.ConnectionError.PlacelaunchOtherError] = "InGame.ConnectionError.PlacelaunchOtherError",
	[Enum.ConnectionError.TeleportErrors] = "InGame.ConnectionError.TeleportErrors",
	[Enum.ConnectionError.TeleportFailure] = "InGame.ConnectionError.TeleportFailure",
	[Enum.ConnectionError.TeleportGameNotFound] = "InGame.ConnectionError.TeleportGameNotFound",
	[Enum.ConnectionError.TeleportGameEnded] = "InGame.ConnectionError.TeleportGameEnded",
	[Enum.ConnectionError.TeleportGameFull] = "InGame.ConnectionError.TeleportGameFull",
	[Enum.ConnectionError.TeleportUnauthorized] = "InGame.ConnectionError.TeleportUnauthorized",
	[Enum.ConnectionError.TeleportFlooded] = "InGame.ConnectionError.TeleportFlooded",
	[Enum.ConnectionError.TeleportIsTeleporting] = if RemoveRefToMissingLocInConnection then nil else "InGame.ConnectionError.TeleportIsTeleporting",
	[Enum.ConnectionError.DisconnectVerboselyModeratedGame] = "InGame.ConnectionError.DisconnectVerboselyModeratedGame"
}

if ShowScreentimeLockoutKickMessage then
	Map1[Enum.ConnectionError.ScreentimeLockoutKick] = "Feature.Screentime.Content.ScreentimeLimitDialog"
end
if AddPlacelaunchDeviceBlock2 then
	Map1[Enum.ConnectionError.PlacelaunchDeviceBlock] = "InGame.ConnectionError.PlacelaunchDeviceBlock"
end
if AddContextualPlayabilityConnectionErrors then
	Map1[Enum.ConnectionError.PlacelaunchAgeVerificationRequired] = "InGame.ConnectionError.Description.AgeCheckRequired"
	Map1[Enum.ConnectionError.PlacelaunchParentalApprovalRequired] = "InGame.ConnectionError.Description.ParentalApprovalRequired"
	Map1[Enum.ConnectionError.PlacelaunchCoreGated] = "InGame.ConnectionError.Description.LockedByAge"
end
if AddVipOwnerNotPresentConnectionError then
	Map1[Enum.ConnectionError.PlacelaunchVipOwnerNotPresent] = "InGame.ConnectionError.Description.VipOwnerNotPresent"
end
if PlacelaunchCollaborationCoreGated then
	Map1[PlacelaunchCollaborationCoreGated] = "InGame.ConnectionError.Description.CollaborationRequiresTrustedFriends"
end
if AddServerOutOfMemoryConnectionError and ConnectionErrorServerOutOfMemoryEngineFeature then
	Map1[Enum.ConnectionError.ServerOutOfMemory] = "InGame.ConnectionError.ServerOutOfMemory"
end
if RAKickLogic2 and Flag then
	Map1[Enum.ConnectionError.DisconnectRemoteAttestationTimeout] = "InGame.ConnectionError.RemoteAttestationTimeout"
	Map1[Enum.ConnectionError.DisconnectRemoteAttestationUnsupported] = "InGame.ConnectionError.RemoteAttestationUnsupported"
	Map1[Enum.ConnectionError.DisconnectRemoteAttestationGeneralFailure] = "InGame.ConnectionError.RemoteAttestationGeneralFailure"
	Map1[Enum.ConnectionError.DisconnectRemoteAttestationOSOutOfDate] = "InGame.ConnectionError.RemoteAttestationOSOutOfDate"
	Map1[Enum.ConnectionError.DisconnectRemoteAttestationBootValidationFailure] = "InGame.ConnectionError.RemoteAttestationBootValidationFailure"
end
if RbxTransportHandleUniqueErrors and RbxTransportUniqueConnectionErrorsEngineFeature then
	Map1[Enum.ConnectionError.DisconnectTransportIoError] = "InGame.ConnectionError.DisconnectTryAgain"
	Map1[Enum.ConnectionError.DisconnectTransportIoInternetError] = "InGame.ConnectionError.DisconnectConnectionLost"
	Map1[Enum.ConnectionError.DisconnectTransportProtocolError] = "InGame.ConnectionError.DisconnectTryAgain"
	Map1[Enum.ConnectionError.DisconnectTransportNgtcp2Error] = "InGame.ConnectionError.DisconnectTryAgain"
	Map1[Enum.ConnectionError.DisconnectTransportQuicError] = "InGame.ConnectionError.DisconnectTryAgain"
	Map1[Enum.ConnectionError.DisconnectTransportRnaError] = "InGame.ConnectionError.DisconnectTryAgain"
end
local function getErrorString(Text: string, ConnectionError, p1)
	-- upvalues: translateString (copy), MaxKickMessageLength (copy), Map1 (copy), MutedErrorFunction (copy), ShouldMuteUnlocalizedError (copy)
	if ConnectionError == Enum.ConnectionError.OK then
		return ""
	end
	if p1 then
		local InGameConnectionErrorReconnectFailed = translateString("InGame.ConnectionError.ReconnectFailed")
		
		return if InGameConnectionErrorReconnectFailed == "" then "Reconnect was unsuccessful. Please try again." else InGameConnectionErrorReconnectFailed
	end
	if ConnectionError == Enum.ConnectionError.DisconnectLuaKick and Text ~= "" then
		Text = Text:sub(1, MaxKickMessageLength)
		local InGameConnectionErrorDisconnectLuaKickWithMessage = translateString("InGame.ConnectionError.DisconnectLuaKickWithMessage", { RBX_STR = Text })
		
		return if InGameConnectionErrorDisconnectLuaKickWithMessage == "" then Text else InGameConnectionErrorDisconnectLuaKickWithMessage
	end
	local Entry = Map1[ConnectionError]
	
	if not Entry then
		MutedErrorFunction("Cannot find localization key for " .. tostring(ConnectionError))
		Entry = "InGame.ConnectionError.UnknownError"
	end
	local TranslateStringResult = if ConnectionError == Enum.ConnectionError.DisconnectIdle then translateString(Entry, { RBX_NUM = tostring(20) }) else translateString(Entry)
	
	return if TranslateStringResult == "" then if ShouldMuteUnlocalizedError then translateString("InGame.ConnectionError.UnknownError") else Text else TranslateStringResult
end

local function updateErrorPrompt(ErrorMessage, ConnectionError, ConnectionError1)
	-- upvalues: GuiService (copy), BuildRobloxExperienceKickContentModule (copy), translateString (copy), ShowFeatureRestrictionDirectModule (copy), Callback2 (copy), TelemetryService (copy), Config (copy), stateTransit (copy), None (ref), ReconnectConfig (copy), Default (ref), onEnter (copy), FFlagPioneerDeferPlayabilityDenialsToJoin (copy), IsPioneerLaunchFunction (copy), ConnectionEnableAutoReconnect (copy), scheduleAutoReconnect (copy), Config1 (copy), getCreatorBanString (copy), getErrorString (copy), Result1_1 (copy), renderAutoReconnectPrompt (copy), GetFFlagDisplayChannelNameOnErrorPromptModule (copy), onExit (copy), cancelAutoReconnect (copy)
	if ConnectionError == Enum.ConnectionError.DisconnectLuaKick then
		local ErrorDetails = GuiService:GetErrorDetails()
		
		if ErrorDetails and ErrorDetails.moderatorType == "roblox" then
			local RobloxExperienceKickContentModule = BuildRobloxExperienceKickContentModule(ErrorMessage, ErrorDetails, translateString)
			ShowFeatureRestrictionDirectModule(RobloxExperienceKickContentModule.abuseVector, RobloxExperienceKickContentModule.moderationDetail, {
				onDismiss = Callback2,
				titleOverride = RobloxExperienceKickContentModule.options.titleOverride,
				bodyOverride = RobloxExperienceKickContentModule.options.bodyOverride
			})
			TelemetryService:LogCounter(Config, { customFields = { selectedItem = "RobloxExperienceKick" } }, 1)
			
			return
		end
	end
	local StateTransitResult = stateTransit(ConnectionError1, ConnectionError, None)
	
	if StateTransitResult ~= None then
		onExit(None)
		None = StateTransitResult
		onEnter(StateTransitResult, if FFlagPioneerDeferPlayabilityDenialsToJoin and IsPioneerLaunchFunction() then ConnectionError1 == Enum.ConnectionError.PlacelaunchErrors else nil)
		
		if ConnectionEnableAutoReconnect then
			if StateTransitResult == ReconnectConfig.AUTO_RECONNECTING then
				scheduleAutoReconnect()
			else
				cancelAutoReconnect()
			end
		end
	end
	local CreatorBanString = nil
	if ConnectionError == Enum.ConnectionError.PlacelaunchCreatorBan then
		CreatorBanString = getCreatorBanString(ErrorMessage)
	elseif ConnectionError1 == Enum.ConnectionError.TeleportErrors and None ~= ReconnectConfig.TELEPORT_FAILED then
		if ConnectionError == Enum.ConnectionError.OK then
			CreatorBanString = ""
		else
			local InGameConnectionErrorReconnectFailed = translateString("InGame.ConnectionError.ReconnectFailed")
			CreatorBanString = if InGameConnectionErrorReconnectFailed == "" then "Reconnect was unsuccessful. Please try again." else InGameConnectionErrorReconnectFailed
		end
	else
		CreatorBanString = getErrorString(ErrorMessage, ConnectionError)
	end
	if None == ReconnectConfig.RECONNECT_DISABLED then
		CreatorBanString = Result1_1
	end
	if ConnectionEnableAutoReconnect and None == ReconnectConfig.AUTO_RECONNECTING then
		if Config1.baseMessage == nil then
			Config1.baseMessage = CreatorBanString
			Config1.errorCode = ConnectionError
		end
		renderAutoReconnectPrompt()
	elseif Default then
		if GetFFlagDisplayChannelNameOnErrorPromptModule() then
			Default:onErrorChanged(CreatorBanString, ConnectionError, true)
			
			return
		end
		Default:onErrorChanged(CreatorBanString, ConnectionError)
	end
end

local function onErrorMessageChanged() --[[ Line: 1555 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy), updateErrorPrompt (copy)
	updateErrorPrompt(GuiService:GetErrorMessage(), GuiService:GetErrorCode(), (GuiService:GetErrorType()))
end

RobloxGui:GetPropertyChangedSignal("AbsoluteSize"):connect(function()
	-- upvalues: Default (ref), RobloxGui (copy), X (ref), Y (ref)
	if not Default then return end
	local X1 = RobloxGui.AbsoluteSize.X
	local Y1 = RobloxGui.AbsoluteSize.Y
	
	if X ~= X1 or Y ~= Y1 then
		X = X1
		Y = Y1
		Default:resizeWidthAndHeight(X, Y)
	end
end)
onErrorMessageChanged()
GuiService.ErrorMessageChanged:connect(onErrorMessageChanged)

if DebugEnableErrorStringTesting then
	for i, Value in pairs((require(RobloxGui.Modules.ErrorTestSets))) do
		for _, Value3 in pairs(Value) do
			updateErrorPrompt("Should show localized strings, please file a jira ticket for missing translation.", Value3, i)
			wait(2)
			
			if ConnectionEnableAutoReconnect then
				cancelAutoReconnect()
			end
			None = ReconnectConfig.NONE
		end
	end
end
if CoreGuiOverflowDetectionEngineFeature then
	GuiService.CoreGuiRenderOverflowed:Connect(function()
		-- upvalues: CoreGui (copy)
		for _, ScreenGui in pairs(CoreGui:GetChildren()) do
			if ScreenGui:IsA("ScreenGui") and ScreenGui.Name ~= "RobloxPromptGui" then
				ScreenGui.Enabled = false
			end
		end
	end)
end
if EnableExperienceGenericChallengeRenderingConnection2 then
	coroutine.wrap(function()
		-- upvalues: CorePackages (copy)
		require(CorePackages.Workspace.Packages.GenericChallenges).Middleware.InitExperienceChallengeInterceptor()
	end)()
end