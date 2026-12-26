-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.9ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local FFlagCapturesInExpUseMomentsCreationModule = require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation)
local AppStorageService = game:GetService("AppStorageService")
local CaptureService = game:GetService("CaptureService")
local LocalizationService = game:GetService("LocalizationService")
local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local AppCommonLibModule = require(Parent1.AppCommonLib)
local CapturesCommonModule = require(Parent1.CapturesCommon)
local DashModule = require(Parent1.Dash)
local MomentsCreationFlowModule = if FFlagCapturesInExpUseMomentsCreationModule then nil else require(Parent1.MomentsCreationFlow)
local ReactModule = require(Parent1.React)
local RoactModule = require(Parent1.Roact)
local RoduxModule = require(Parent1.Rodux)
local Signal = AppCommonLibModule.Signal
local AnalyticsServiceModule = require(Parent.Analytics.AnalyticsService)
local CaptureManagerScreenModule = require(Parent.Components.CaptureManager.CaptureManagerScreen)
local CaptureOverlayModule = require(Parent.Components.CoreUI.CaptureOverlay)
local MomentsCreationFlowScreenModule = require(Parent.Components.MomentsCreationFlow.MomentsCreationFlowScreen)
local CapturesActivatedModule = require(Parent.Actions.CapturesActivated)
local CapturesCoreGuiDisabledModule = require(Parent.Actions.CapturesCoreGuiDisabled)
local CapturesCoreGuiEnabledModule = require(Parent.Actions.CapturesCoreGuiEnabled)
local CapturesCoreUIModule = require(Parent.Components.CoreUI.CapturesCoreUI)
local CapturesDeactivatedModule = require(Parent.Actions.CapturesDeactivated)
local CaptureServicePromptsModule = require(Parent.Components.CaptureService.CaptureServicePrompts)
local CapturesPageModule = require(Parent.Components.CoreUI.CapturesPage)
local CapturesPolicyModule = require(Parent.App.CapturesPolicy)
local CarouselScreenModule = require(Parent.Components.CapturesCarousel.CarouselScreen)
local ConstantsModule = require(Parent.Constants)
local EventNamesModule = require(Parent.Analytics.EventNames)
local GetLocalUserIdModule = require(Parent.Utils.getLocalUserId)
local GetLatestCaptureStoreModule = require(Parent.Stores.GetLatestCaptureStore)
local GetUserIdsFromStringModule = require(Parent.Utils.getUserIdsFromString)
local InstallReducerModule = require(Parent.installReducer)
local MakeCaptureSavedHandlerModule = require(Parent.Utils.makeCaptureSavedHandler)
local MakeVideoCaptureInProgressHandlerModule = require(Parent.Utils.makeVideoCaptureInProgressHandler)
local MakeWrapWithProvidersModule = require(Parent.Utils.makeWrapWithProviders)
local MenuClosedModule = require(Parent.Actions.MenuClosed)
local MenuOpenedModule = require(Parent.Actions.MenuOpened)
local MomentsCreationFlowClosedModule = require(Parent.Actions.MomentsCreationFlowClosed)
local NetworkingModule = require(Parent.App.Networking)
local OnToggleActivationModule = require(Parent.Utils.onToggleActivation)
local OnViewportSizeChangedFunction = CapturesCommonModule.Utils.onViewportSizeChanged
local CheckMomentsEligibilityModule = require(Parent.Thunks.CheckMomentsEligibility)
local RetrieveCapturesModule = require(Parent.Thunks.RetrieveCaptures)
local ScreenSizeModule = require(Parent.installReducer.ScreenSize)
local ScreenSizeChangedModule = require(Parent.Actions.ScreenSizeChanged)
local ServerTypeModule = require(Parent.installReducer.ServerType)
local ServerTypeDetectedModule = require(Parent.Actions.ServerTypeDetected)
local SetupFireEventModule = require(Parent.Analytics.setupFireEvent)
local TakeCaptureModule = require(Parent.Thunks.TakeCapture)
local _ = require(Parent.Types)
local FFlagCapturesVideoCaptureTriggerHandlerEnabledModule = require(Parent.Flags.FFlagCapturesVideoCaptureTriggerHandlerEnabled)
local FFlagCapturesControlsGalleryButtonModule = require(Parent.Flags.FFlagCapturesControlsGalleryButton)
local FFlagCreateMomentsToastModule = require(Parent.Flags.FFlagCreateMomentsToast)
local FFlagCapturesInExpLazyMomentsEligibilityModule = require(Parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagMomentsCaptureEndIxpEnabledModule = require(Parent.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpReportMomentsCreationUIModule = require(Parent.Flags.FFlagCapturesInExpReportMomentsCreationUI)
local FIntCapturesCoreGuiEventsPerMyriadModule = require(Parent.Flags.FIntCapturesCoreGuiEventsPerMyriad)
local SSUIMetaLuaEngineFeature = game:GetEngineFeature("SSUIMetaLua")

return {
	createApp = function(p1)
		-- upvalues: DashModule (copy), AnalyticsServiceModule (copy), AppStorageService (copy), CaptureService (copy), LocalizationService (copy), NotificationService (copy), Players (copy), RbxAnalyticsService (copy), RobloxReplicatedStorage (copy), StarterGui (copy), SetupFireEventModule (copy), ConstantsModule (copy), GetLocalUserIdModule (copy), InstallReducerModule (copy), NetworkingModule (copy), ScreenSizeModule (copy), ServerTypeModule (copy), MomentsCreationFlowModule (copy), RoduxModule (copy), RetrieveCapturesModule (copy), FFlagCapturesInExpLazyMomentsEligibilityModule (copy), FFlagCreateMomentsToastModule (copy), FFlagMomentsCaptureEndIxpEnabledModule (copy), CheckMomentsEligibilityModule (copy), MakeCaptureSavedHandlerModule (copy), FFlagCapturesVideoCaptureTriggerHandlerEnabledModule (copy), MakeVideoCaptureInProgressHandlerModule (copy), GetUserIdsFromStringModule (copy), CapturesActivatedModule (copy), CapturesDeactivatedModule (copy), ServerTypeDetectedModule (copy), MenuClosedModule (copy), MenuOpenedModule (copy), FFlagCapturesControlsGalleryButtonModule (copy), GetLatestCaptureStoreModule (copy), TakeCaptureModule (copy), FIntCapturesCoreGuiEventsPerMyriadModule (copy), EventNamesModule (copy), CapturesCoreGuiEnabledModule (copy), CapturesCoreGuiDisabledModule (copy), Signal (copy), SSUIMetaLuaEngineFeature (copy), FFlagCapturesInExpReportMomentsCreationUIModule (copy), OnViewportSizeChangedFunction (copy), ScreenSizeChangedModule (copy), OnToggleActivationModule (copy), MakeWrapWithProvidersModule (copy), CapturesPolicyModule (copy), RoactModule (copy), FFlagCapturesInExpUseMomentsCreationModule (copy), Parent1 (copy), MomentsCreationFlowClosedModule (copy), ReactModule (copy), CaptureManagerScreenModule (copy), CaptureOverlayModule (copy), CarouselScreenModule (copy), CaptureServicePromptsModule (copy), CapturesCoreUIModule (copy), CapturesPageModule (copy), MomentsCreationFlowScreenModule (copy)
		local Config = {
			_momentsCreationFlowDestroyingConnection = nil,
			_momentsCreationFlowHandle = nil
		}
		local JoinResult = DashModule.join({
			AnalyticsService = AnalyticsServiceModule,
			AppStorageService = AppStorageService,
			CaptureService = CaptureService,
			LocalizationService = LocalizationService,
			NotificationService = NotificationService,
			Players = Players,
			RbxAnalyticsService = RbxAnalyticsService,
			RobloxReplicatedStorage = RobloxReplicatedStorage,
			StarterGui = StarterGui
		}, p1)
		local SetupFireEventModuleResult = SetupFireEventModule({
			analytics = JoinResult.AnalyticsService,
			infoForAllEvents = {
				isUnder13 = if JoinResult.Players.LocalPlayer then JoinResult.Players.LocalPlayer:GetUnder13() else nil,
				pid = tostring(game.PlaceId),
				source = ConstantsModule.AnalyticsSource,
				uid = GetLocalUserIdModule(JoinResult.Players),
				universeId = tostring(game.GameId)
			}
		})
		local Map = {
			[ConstantsModule.RoduxKey] = InstallReducerModule(),
			NetworkStatus = NetworkingModule.RoduxNetworking.installReducer(),
			ScreenSize = ScreenSizeModule,
			ServerType = ServerTypeModule,
			ShareLinks = NetworkingModule.ShareLinksRodux.installReducer()
		}
		
		if MomentsCreationFlowModule then
			Map[MomentsCreationFlowModule.Constants.RoduxKey] = MomentsCreationFlowModule.installReducer()
		end
		Config._store = RoduxModule.Store.new(RoduxModule.combineReducers(Map), {}, { RoduxModule.thunkMiddleware })
		Config._store:dispatch(RetrieveCapturesModule())
		
		if not FFlagCapturesInExpLazyMomentsEligibilityModule and (FFlagCreateMomentsToastModule or FFlagMomentsCaptureEndIxpEnabledModule) then
			Config._store:dispatch(CheckMomentsEligibilityModule(game.GameId))
		end
		JoinResult.CaptureService.CaptureSavedInternal:Connect((MakeCaptureSavedHandlerModule(Config._store, JoinResult, SetupFireEventModuleResult)))
		
		if FFlagCapturesVideoCaptureTriggerHandlerEnabledModule then
			JoinResult.CaptureService.VideoCaptureInProgress:Connect((MakeVideoCaptureInProgressHandlerModule(Config._store, JoinResult, SetupFireEventModuleResult)))
		end
		JoinResult.AppStorageService:WhenLoaded(function()
			-- upvalues: JoinResult (copy), ConstantsModule (upval), GetUserIdsFromStringModule (upval), GetLocalUserIdModule (upval), Config (copy), CapturesActivatedModule (upval), CapturesDeactivatedModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: JoinResult (upval), ConstantsModule (upval)
				return JoinResult.AppStorageService:GetItem(ConstantsModule.CapturesActiveLocalStorageKey)
			end)
			
			if Success and Result ~= "" then
				if GetUserIdsFromStringModule(Result)[GetLocalUserIdModule(JoinResult.Players) or ""] then
					Config._store:dispatch(CapturesActivatedModule())
					
					return
				end
				Config._store:dispatch(CapturesDeactivatedModule())
			end
		end)
		task.spawn(function()
			-- upvalues: JoinResult (copy), Config (copy), ServerTypeDetectedModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: JoinResult (upval)
				return JoinResult.RobloxReplicatedStorage:WaitForChild("GetServerType", math.huge):InvokeServer()
			end)
			
			if Success then
				Config._store:dispatch(ServerTypeDetectedModule(Result))
			end
		end)
		
		function Config.closeMenu()
			-- upvalues: Config (copy), MenuClosedModule (upval)
			Config._store:dispatch(MenuClosedModule())
		end
		
		function Config.openMenu()
			-- upvalues: Config (copy), MenuOpenedModule (upval), FFlagCapturesControlsGalleryButtonModule (upval), GetLatestCaptureStoreModule (upval)
			Config._store:dispatch(MenuOpenedModule())
			
			if FFlagCapturesControlsGalleryButtonModule then
				GetLatestCaptureStoreModule(false).clearLatestCapture()
			end
		end
		
		function Config.takeCapture(p2)
			-- upvalues: Config (copy), TakeCaptureModule (upval)
			Config._store:dispatch(TakeCaptureModule(p2))
		end
		
		local function maybeSendCoreGuiEvent(AllTypeChanged, p2)
			-- upvalues: FIntCapturesCoreGuiEventsPerMyriadModule (upval), SetupFireEventModuleResult (copy), EventNamesModule (upval)
			if FIntCapturesCoreGuiEventsPerMyriadModule == 0 then return end
			if FIntCapturesCoreGuiEventsPerMyriadModule <= Random.new():NextInteger(1, 10000) then return end
			if p2 then
				SetupFireEventModuleResult(EventNamesModule.CapturesCoreGuiEnabled, { allTypeChanged = AllTypeChanged })
			else
				SetupFireEventModuleResult(EventNamesModule.CapturesCoreGuiDisabled, { allTypeChanged = AllTypeChanged })
			end
		end
		
		JoinResult.StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType, Enabled)
			-- upvalues: maybeSendCoreGuiEvent (copy), Config (copy), CapturesCoreGuiEnabledModule (upval), CapturesCoreGuiDisabledModule (upval)
			if CoreGuiType ~= Enum.CoreGuiType.All and CoreGuiType ~= Enum.CoreGuiType.Captures then return end
			maybeSendCoreGuiEvent(CoreGuiType == Enum.CoreGuiType.All, Enabled)
			
			if Enabled then
				Config._store:dispatch(CapturesCoreGuiEnabledModule())
			else
				Config._store:dispatch(CapturesCoreGuiDisabledModule())
			end
		end)
		
		if JoinResult.StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
			Config._store:dispatch(CapturesCoreGuiEnabledModule())
		else
			Config._store:dispatch(CapturesCoreGuiDisabledModule())
		end
		Config.onIsActiveChanged = Signal.new()
		
		function Config.getIsActive()
			-- upvalues: Config (copy), ConstantsModule (upval)
			return Config._store:getState()[ConstantsModule.RoduxKey].IsActive or false
		end
		
		Config._store.changed:connect(function(Value, p2)
			-- upvalues: ConstantsModule (upval), JoinResult (copy), GetUserIdsFromStringModule (upval), GetLocalUserIdModule (upval), DashModule (upval), Config (copy)
			local IsActive = Value[ConstantsModule.RoduxKey].IsActive
			
			if IsActive ~= p2[ConstantsModule.RoduxKey].IsActive then
				pcall(function()
					-- upvalues: JoinResult (upval), ConstantsModule (upval), GetUserIdsFromStringModule (upval), GetLocalUserIdModule (upval), IsActive (copy), DashModule (upval)
					local UserIdsFromStringModule = GetUserIdsFromStringModule((JoinResult.AppStorageService:GetItem(ConstantsModule.CapturesActiveLocalStorageKey)))
					local LocalUserIdModule = GetLocalUserIdModule(JoinResult.Players) or ""
					
					if IsActive then
						UserIdsFromStringModule[LocalUserIdModule] = true
					else
						UserIdsFromStringModule[LocalUserIdModule] = nil
					end
					JoinResult.AppStorageService:SetItem(ConstantsModule.CapturesActiveLocalStorageKey, (table.concat(DashModule.keys(UserIdsFromStringModule), ",")))
					JoinResult.AppStorageService:Flush()
				end)
				Config.onIsActiveChanged:fire(IsActive)
			end
		end)
		
		if SSUIMetaLuaEngineFeature then
			pcall(function()
				-- upvalues: JoinResult (copy), Config (copy), ConstantsModule (upval), FFlagCapturesInExpReportMomentsCreationUIModule (upval)
				local SafetyService = JoinResult.SafetyService or game:GetService("SafetyService")
				Config._store.changed:connect(function(Value, p2)
					-- upvalues: ConstantsModule (upval), FFlagCapturesInExpReportMomentsCreationUIModule (upval), SafetyService (copy)
					local Entry = Value[ConstantsModule.RoduxKey]
					local v1 = p2[ConstantsModule.RoduxKey]
					local IsMenuOpen = v1.IsMenuOpen or v1.Carousel and v1.Carousel.IsOpen
					local IsMenuOpen1 = Entry.IsMenuOpen or Entry.Carousel and Entry.Carousel.IsOpen
					
					if FFlagCapturesInExpReportMomentsCreationUIModule then
						IsMenuOpen = IsMenuOpen or v1.MomentsCreationFlow.IsOpen
						IsMenuOpen1 = IsMenuOpen1 or Entry.MomentsCreationFlow.IsOpen
					end
					if IsMenuOpen1 and not IsMenuOpen then
						pcall(function()
							-- upvalues: SafetyService (upval)
							SafetyService:ReportCapturesUIOpen()
						end)
						
						return
					end
					if not IsMenuOpen1 and IsMenuOpen then
						pcall(function()
							-- upvalues: SafetyService (upval)
							SafetyService:ReportCapturesUIClose()
						end)
					end
				end)
			end)
		end
		OnViewportSizeChangedFunction(function(p2)
			-- upvalues: Config (copy), ScreenSizeChangedModule (upval)
			Config._store:dispatch(ScreenSizeChangedModule(p2))
		end)
		
		function Config.onToggleActivationFromChrome(...)
			-- upvalues: Config (copy), OnToggleActivationModule (upval), SetupFireEventModuleResult (copy), EventNamesModule (upval)
			OnToggleActivationModule(Config.getIsActive(), nil, SetupFireEventModuleResult, function(...)
				-- upvalues: Config (upval)
				Config._store:dispatch(...)
			end, EventNamesModule.CapturesActivatedChrome, EventNamesModule.CapturesDeactivatedChrome)
		end
		
		local WrapWithProvidersModule = MakeWrapWithProvidersModule(Config._store, JoinResult)
		local ReadResult = CapturesPolicyModule.PolicyImplementation.read()
		local EligibleForCapturesFeatureResult = if ReadResult then CapturesPolicyModule.Mapper(ReadResult).eligibleForCapturesFeature() else false
		local EnableCapturesBulkManagementResult = if ReadResult then CapturesPolicyModule.Mapper(ReadResult).enableCapturesBulkManagement() else false
		local Data = { fireAnalyticsEvent = SetupFireEventModuleResult }
		
		local function unmountMomentsCreationFlow()
			-- upvalues: Config (copy), RoactModule (upval), FFlagCapturesInExpUseMomentsCreationModule (upval), ConstantsModule (upval), Parent1 (upval), MomentsCreationFlowClosedModule (upval)
			local MomentsCreationFlowDestroyingConnection = Config._momentsCreationFlowDestroyingConnection
			Config._momentsCreationFlowDestroyingConnection = nil
			
			if MomentsCreationFlowDestroyingConnection then
				MomentsCreationFlowDestroyingConnection:Disconnect()
			end
			local MomentsCreationFlowHandle = Config._momentsCreationFlowHandle
			Config._momentsCreationFlowHandle = nil
			
			if MomentsCreationFlowHandle then
				RoactModule.unmount(MomentsCreationFlowHandle)
			end
			if FFlagCapturesInExpUseMomentsCreationModule and Config._store:getState()[ConstantsModule.RoduxKey].MomentsCreationFlow.IsOpen then
				local MomentsCreationModule = require(Parent1.MomentsCreation)
				MomentsCreationModule.resetCreationFlow(MomentsCreationModule.Enums.CreationFlowState.Preview)
				Config._store:dispatch(MomentsCreationFlowClosedModule())
			end
		end
		
		function Config.mountCaptureManager(p2)
			-- upvalues: EnableCapturesBulkManagementResult (copy), EligibleForCapturesFeatureResult (copy), Config (copy), WrapWithProvidersModule (copy), Data (copy), ReactModule (upval), CaptureManagerScreenModule (upval)
			if not EnableCapturesBulkManagementResult then return end
			if EligibleForCapturesFeatureResult then
				Config._captureManagerHandle = WrapWithProvidersModule(p2, Data, {
					CaptureManager = ReactModule.createElement(CaptureManagerScreenModule)
				})
			end
		end
		
		function Config.mountCaptureOverlay(p2)
			-- upvalues: EligibleForCapturesFeatureResult (copy), ReactModule (upval), CaptureOverlayModule (upval), Config (copy), WrapWithProvidersModule (copy), Data (copy)
			if EligibleForCapturesFeatureResult then
				Config._captureOverlayHandle = WrapWithProvidersModule(p2, Data, {
					CaptureOverlay = ReactModule.createElement(CaptureOverlayModule)
				})
			end
		end
		
		function Config.mountCarousel(p2)
			-- upvalues: EligibleForCapturesFeatureResult (copy), ReactModule (upval), CarouselScreenModule (upval), Config (copy), WrapWithProvidersModule (copy), Data (copy)
			if EligibleForCapturesFeatureResult then
				Config._carouselHandle = WrapWithProvidersModule(p2, Data, {
					CarouselScreen = ReactModule.createElement(CarouselScreenModule)
				})
			end
		end
		
		function Config.mountCoreUI(p2, ChromeEnabled, p3)
			-- upvalues: EligibleForCapturesFeatureResult (copy), SetupFireEventModuleResult (copy), FFlagCapturesControlsGalleryButtonModule (upval), Config (copy), WrapWithProvidersModule (copy), ReactModule (upval), CaptureServicePromptsModule (upval), CapturesCoreUIModule (upval)
			if EligibleForCapturesFeatureResult then
				Config._coreUiHandle = WrapWithProvidersModule(p2, {
					chromeEnabled = ChromeEnabled,
					fireAnalyticsEvent = SetupFireEventModuleResult,
					openGallery = if FFlagCapturesControlsGalleryButtonModule then p3 else nil
				}, {
					CaptureServicePrompts = ReactModule.createElement(CaptureServicePromptsModule),
					CapturesCoreUI = ReactModule.createElement(CapturesCoreUIModule)
				}, "CapturesCoreUI")
			end
		end
		
		function Config.mountMenuPage(p2, CloseSettingsMenu, ChromeEnabled)
			-- upvalues: EligibleForCapturesFeatureResult (copy), SetupFireEventModuleResult (copy), Config (copy), WrapWithProvidersModule (copy), ReactModule (upval), CapturesPageModule (upval)
			if EligibleForCapturesFeatureResult then
				Config._menuPageHandle = WrapWithProvidersModule(p2, {
					chromeEnabled = ChromeEnabled,
					fireAnalyticsEvent = SetupFireEventModuleResult
				}, {
					CapturesPage = ReactModule.createElement(CapturesPageModule, { closeSettingsMenu = CloseSettingsMenu })
				})
			end
		end
		
		function Config.mountMomentsCreationFlow(p2)
			-- upvalues: FFlagCreateMomentsToastModule (upval), EligibleForCapturesFeatureResult (copy), FFlagCapturesInExpUseMomentsCreationModule (upval), Config (copy), unmountMomentsCreationFlow (copy), WrapWithProvidersModule (copy), Data (copy), ReactModule (upval), MomentsCreationFlowScreenModule (upval)
			if not FFlagCreateMomentsToastModule then return end
			if not EligibleForCapturesFeatureResult then return end
			if FFlagCapturesInExpUseMomentsCreationModule and Config._momentsCreationFlowHandle then
				unmountMomentsCreationFlow()
			end
			Config._momentsCreationFlowHandle = WrapWithProvidersModule(p2, Data, {
				MomentsCreationFlowScreen = ReactModule.createElement(MomentsCreationFlowScreenModule)
			}, nil, {
				withFoundationProvider = not FFlagCapturesInExpUseMomentsCreationModule
			})
			
			if FFlagCapturesInExpUseMomentsCreationModule then
				Config._momentsCreationFlowDestroyingConnection = p2.Destroying:Connect(unmountMomentsCreationFlow)
			end
		end
		
		return Config
	end
}