local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local AppStorageService = game:GetService("AppStorageService")
local CaptureService = game:GetService("CaptureService")
local LocalizationService = game:GetService("LocalizationService")
local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local DashModule = require(Parent1.Dash)
local ReactModule = require(Parent1.React)
local RoactModule = require(Parent1.Roact)
local RoduxModule = require(Parent1.Rodux)
local Signal = require(Parent1.AppCommonLib).Signal
local FFlagCapturesInExpLoadUIOnFirstUseModule = require(Parent.Flags.FFlagCapturesInExpLoadUIOnFirstUse)
local AnalyticsServiceModule = require(Parent.Analytics.AnalyticsService)
local CaptureManagerScreenModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.CaptureManager.CaptureManagerScreen)
local CaptureOverlayModule = require(Parent.Components.CoreUI.CaptureOverlay)
local MomentsCreationFlowScreenModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.MomentsCreationFlow.MomentsCreationFlowScreen)
local CapturesActivatedModule = require(Parent.Actions.CapturesActivated)
local CapturesCoreGuiDisabledModule = require(Parent.Actions.CapturesCoreGuiDisabled)
local CapturesCoreGuiEnabledModule = require(Parent.Actions.CapturesCoreGuiEnabled)
local CapturesCoreUIModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.CoreUI.CapturesCoreUI)
local CapturesDeactivatedModule = require(Parent.Actions.CapturesDeactivated)
local CaptureServicePromptsModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.CaptureService.CaptureServicePrompts)
local CapturesPageModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.CoreUI.CapturesPage)
local CapturesPolicyModule = require(Parent.App.CapturesPolicy)
local CapturesToastTypeModule = require(Parent.Enums.CapturesToastType)
local CoreUIListenersModule = require(Parent.Components.CoreUI.CoreUIListeners)
local CarouselScreenModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Components.CapturesCarousel.CarouselScreen)
local ConstantsModule = require(Parent.Constants)
local EngineStateTrackerModule = require(Parent.Utils.EngineStateTracker)
local EventNamesModule = require(Parent.Analytics.EventNames)
local GetLocalUserIdModule = require(Parent.Utils.getLocalUserId)
local GetLatestCaptureStoreModule = require(Parent.Stores.GetLatestCaptureStore)
local GetUserIdsFromStringModule = require(Parent.Utils.getUserIdsFromString)
local InstallReducerModule = require(Parent.installReducer)
local _ = require(Parent.installReducer.installReducer)
local MakeCaptureSavedHandlerModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Utils.makeCaptureSavedHandler)
local MakeVideoCaptureInProgressHandlerModule = require(Parent.Utils.makeVideoCaptureInProgressHandler)
local MakeWrapWithProvidersModule = require(Parent.Utils.makeWrapWithProviders)
local MenuClosedModule = require(Parent.Actions.MenuClosed)
local MenuOpenedModule = require(Parent.Actions.MenuOpened)
local MomentsCreationFlowClosedModule = require(Parent.Actions.MomentsCreationFlowClosed)
local NetworkingModule = require(Parent.App.Networking)
local OnToggleActivationModule = require(Parent.Utils.onToggleActivation)
local OnViewportSizeChangedFunction = require(Parent1.CapturesCommon).Utils.onViewportSizeChanged
local CheckMomentsEligibilityModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Thunks.CheckMomentsEligibility)
local RetrieveCapturesModule = require(Parent.Thunks.RetrieveCaptures)
local ScreenSizeModule = require(Parent.installReducer.ScreenSize)
local ScreenSizeChangedModule = require(Parent.Actions.ScreenSizeChanged)
local ServerTypeModule = require(Parent.installReducer.ServerType)
local ServerTypeDetectedModule = require(Parent.Actions.ServerTypeDetected)
local SetupFireEventModule = require(Parent.Analytics.setupFireEvent)
local TakeCaptureModule = if FFlagCapturesInExpLoadUIOnFirstUseModule then nil else require(Parent.Thunks.TakeCapture)
local _ = require(Parent.Types)
local FFlagCapturesVideoCaptureTriggerHandlerEnabledModule = require(Parent.Flags.FFlagCapturesVideoCaptureTriggerHandlerEnabled)
local FFlagCapturesControlsGalleryButtonModule = require(Parent.Flags.FFlagCapturesControlsGalleryButton)
local FFlagCapturesGalleryScene3DViewerModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewer)
local FFlagCreateMomentsToastModule = require(Parent.Flags.FFlagCreateMomentsToast)
local FFlagCapturesInExpLazyMomentsEligibilityModule = require(Parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagMomentsCaptureEndIxpEnabledModule = require(Parent.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpReportMomentsCreationUIModule = require(Parent.Flags.FFlagCapturesInExpReportMomentsCreationUI)
local FIntCapturesCoreGuiEventsPerMyriadModule = require(Parent.Flags.FIntCapturesCoreGuiEventsPerMyriad)
local SSUIMetaLuaEngineFeature = game:GetEngineFeature("SSUIMetaLua")

return {
	createApp = function(p1)
		-- upvalues: DashModule (copy), AnalyticsServiceModule (copy), AppStorageService (copy), CaptureService (copy), LocalizationService (copy), NotificationService (copy), Players (copy), RbxAnalyticsService (copy), RobloxReplicatedStorage (copy), StarterGui (copy), SetupFireEventModule (copy), ConstantsModule (copy), GetLocalUserIdModule (copy), InstallReducerModule (copy), NetworkingModule (copy), ScreenSizeModule (copy), ServerTypeModule (copy), RoduxModule (copy), RetrieveCapturesModule (copy), FFlagCapturesInExpLazyMomentsEligibilityModule (copy), FFlagCreateMomentsToastModule (copy), FFlagMomentsCaptureEndIxpEnabledModule (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (copy), Parent (copy), CheckMomentsEligibilityModule (copy), MakeCaptureSavedHandlerModule (copy), FFlagCapturesVideoCaptureTriggerHandlerEnabledModule (copy), MakeVideoCaptureInProgressHandlerModule (copy), GetUserIdsFromStringModule (copy), CapturesActivatedModule (copy), CapturesDeactivatedModule (copy), ServerTypeDetectedModule (copy), MenuClosedModule (copy), MenuOpenedModule (copy), FFlagCapturesControlsGalleryButtonModule (copy), GetLatestCaptureStoreModule (copy), TakeCaptureModule (copy), FIntCapturesCoreGuiEventsPerMyriadModule (copy), EventNamesModule (copy), CapturesCoreGuiEnabledModule (copy), CapturesCoreGuiDisabledModule (copy), Signal (copy), SSUIMetaLuaEngineFeature (copy), FFlagCapturesInExpReportMomentsCreationUIModule (copy), OnViewportSizeChangedFunction (copy), ScreenSizeChangedModule (copy), OnToggleActivationModule (copy), MakeWrapWithProvidersModule (copy), CapturesPolicyModule (copy), RoactModule (copy), Parent1 (copy), MomentsCreationFlowClosedModule (copy), ReactModule (copy), CaptureManagerScreenModule (copy), CaptureOverlayModule (copy), FFlagCapturesGalleryScene3DViewerModule (copy), CarouselScreenModule (copy), EngineStateTrackerModule (copy), CoreUIListenersModule (copy), CapturesToastTypeModule (copy), CaptureServicePromptsModule (copy), CapturesCoreUIModule (copy), CapturesPageModule (copy), MomentsCreationFlowScreenModule (copy)
		local config = {
			_momentsCreationFlowDestroyingConnection = nil,
			_momentsCreationFlowHandle = nil,
			_momentsCreationFlowCancelMount = nil,
			_momentsCreationFlowRequest = nil,
			_store = RoduxModule.Store.new(RoduxModule.combineReducers({
				[ConstantsModule.RoduxKey] = InstallReducerModule(),
				NetworkStatus = NetworkingModule.RoduxNetworking.installReducer(),
				ScreenSize = ScreenSizeModule,
				ServerType = ServerTypeModule,
				ShareLinks = NetworkingModule.ShareLinksRodux.installReducer()
			}), {}, { RoduxModule.thunkMiddleware })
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
		config._store:dispatch(RetrieveCapturesModule())
		
		if not FFlagCapturesInExpLazyMomentsEligibilityModule and (FFlagCreateMomentsToastModule or FFlagMomentsCaptureEndIxpEnabledModule) then
			config._store:dispatch((if FFlagCapturesInExpLoadUIOnFirstUseModule then require(Parent.Thunks.CheckMomentsEligibility) else CheckMomentsEligibilityModule)(game.GameId))
		end
		if FFlagCapturesInExpLoadUIOnFirstUseModule then
			local Callback = nil
			JoinResult.CaptureService.CaptureSavedInternal:Connect(function(...)
				-- upvalues: Callback (ref), Parent (upval), config (copy), JoinResult (copy), SetupFireEventModuleResult (copy)
				if Callback == nil then
					Callback = require(Parent.Utils.makeCaptureSavedHandler)(config._store, JoinResult, SetupFireEventModuleResult)
				end
				Callback(...)
			end)
		else
			JoinResult.CaptureService.CaptureSavedInternal:Connect((MakeCaptureSavedHandlerModule(config._store, JoinResult, SetupFireEventModuleResult)))
		end
		if FFlagCapturesVideoCaptureTriggerHandlerEnabledModule then
			JoinResult.CaptureService.VideoCaptureInProgress:Connect((MakeVideoCaptureInProgressHandlerModule(config._store, JoinResult, SetupFireEventModuleResult)))
		end
		JoinResult.AppStorageService:WhenLoaded(function()
			-- upvalues: JoinResult (copy), ConstantsModule (upval), GetUserIdsFromStringModule (upval), GetLocalUserIdModule (upval), config (copy), CapturesActivatedModule (upval), CapturesDeactivatedModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: JoinResult (upval), ConstantsModule (upval)
				return JoinResult.AppStorageService:GetItem(ConstantsModule.CapturesActiveLocalStorageKey)
			end)
			
			if Success and Result ~= "" then
				if GetUserIdsFromStringModule(Result)[GetLocalUserIdModule(JoinResult.Players) or ""] then
					config._store:dispatch(CapturesActivatedModule())
					
					return
				end
				config._store:dispatch(CapturesDeactivatedModule())
			end
		end)
		task.spawn(function()
			-- upvalues: JoinResult (copy), config (copy), ServerTypeDetectedModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: JoinResult (upval)
				return JoinResult.RobloxReplicatedStorage:WaitForChild("GetServerType", 1e999):InvokeServer()
			end)
			
			if Success then
				config._store:dispatch(ServerTypeDetectedModule(Result))
			end
		end)
		
		function config.closeMenu()
			-- upvalues: config (copy), MenuClosedModule (upval)
			config._store:dispatch(MenuClosedModule())
		end
		
		function config.openMenu()
			-- upvalues: config (copy), MenuOpenedModule (upval), FFlagCapturesControlsGalleryButtonModule (upval), GetLatestCaptureStoreModule (upval)
			config._store:dispatch(MenuOpenedModule())
			
			if FFlagCapturesControlsGalleryButtonModule then
				GetLatestCaptureStoreModule(false).clearLatestCapture()
			end
		end
		
		function config.takeCapture(p2)
			-- upvalues: config (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), Parent (upval), TakeCaptureModule (upval)
			config._store:dispatch((if FFlagCapturesInExpLoadUIOnFirstUseModule then require(Parent.Thunks.TakeCapture) else TakeCaptureModule)(p2))
		end
		
		local function maybeSendCoreGuiEvent(AllTypeChanged, p2)
			-- upvalues: FIntCapturesCoreGuiEventsPerMyriadModule (upval), SetupFireEventModuleResult (copy), EventNamesModule (upval)
			if FIntCapturesCoreGuiEventsPerMyriadModule == 0 then return end
			if FIntCapturesCoreGuiEventsPerMyriadModule <= Random.new():NextInteger(1, 10000) then return end
			if p2 then
				SetupFireEventModuleResult(EventNamesModule.CapturesCoreGuiEnabled, { allTypeChanged = AllTypeChanged })
				
				return
			else
				SetupFireEventModuleResult(EventNamesModule.CapturesCoreGuiDisabled, { allTypeChanged = AllTypeChanged })
			end
		end
		
		JoinResult.StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType, Enabled)
			-- upvalues: maybeSendCoreGuiEvent (copy), config (copy), CapturesCoreGuiEnabledModule (upval), CapturesCoreGuiDisabledModule (upval)
			if CoreGuiType ~= Enum.CoreGuiType.All and CoreGuiType ~= Enum.CoreGuiType.Captures then return end
			maybeSendCoreGuiEvent(CoreGuiType == Enum.CoreGuiType.All, Enabled)
			
			if Enabled then
				config._store:dispatch(CapturesCoreGuiEnabledModule())
				
				return
			else
				config._store:dispatch(CapturesCoreGuiDisabledModule())
			end
		end)
		
		if JoinResult.StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
			config._store:dispatch(CapturesCoreGuiEnabledModule())
		else
			config._store:dispatch(CapturesCoreGuiDisabledModule())
		end
		config.onIsActiveChanged = Signal.new()
		
		function config.getIsActive()
			-- upvalues: config (copy), ConstantsModule (upval)
			return config._store:getState()[ConstantsModule.RoduxKey].IsActive or false
		end
		
		config._store.changed:connect(function(Value, p2)
			-- upvalues: ConstantsModule (upval), JoinResult (copy), GetUserIdsFromStringModule (upval), GetLocalUserIdModule (upval), DashModule (upval), config (copy)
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
				config.onIsActiveChanged:fire(IsActive)
			end
		end)
		
		if SSUIMetaLuaEngineFeature then
			pcall(function()
				-- upvalues: JoinResult (copy), config (copy), ConstantsModule (upval), FFlagCapturesInExpReportMomentsCreationUIModule (upval)
				local SafetyService = JoinResult.SafetyService or game:GetService("SafetyService")
				config._store.changed:connect(function(Value, p2)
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
			-- upvalues: config (copy), ScreenSizeChangedModule (upval)
			config._store:dispatch(ScreenSizeChangedModule(p2))
		end)
		
		function config.onToggleActivationFromChrome(...)
			-- upvalues: config (copy), OnToggleActivationModule (upval), SetupFireEventModuleResult (copy), EventNamesModule (upval)
			OnToggleActivationModule(config.getIsActive(), nil, SetupFireEventModuleResult, function(...)
				-- upvalues: config (upval)
				config._store:dispatch(...)
			end, EventNamesModule.CapturesActivatedChrome, EventNamesModule.CapturesDeactivatedChrome)
		end
		
		local WrapWithProvidersModule = MakeWrapWithProvidersModule(config._store, JoinResult)
		local ReadResult = CapturesPolicyModule.PolicyImplementation.read()
		local EligibleForCapturesFeatureResult = if ReadResult then CapturesPolicyModule.Mapper(ReadResult).eligibleForCapturesFeature() else false
		local EnableCapturesBulkManagementResult = if ReadResult then CapturesPolicyModule.Mapper(ReadResult).enableCapturesBulkManagement() else false
		local config1 = { fireAnalyticsEvent = SetupFireEventModuleResult }
		
		local function mountWhenNeeded(Callback, Callback1: () -> ())
			-- upvalues: config (copy), ConstantsModule (upval)
			if Callback(config._store:getState()[ConstantsModule.RoduxKey]) then
				Callback1()
				
				return function() end
			else
				local Flag = false
				local ChangedConnection = nil
				ChangedConnection = config._store.changed:connect(function(Value)
					-- upvalues: Flag (ref), Callback (copy), ConstantsModule (upval), ChangedConnection (ref), Callback1 (copy)
					if not Flag and Callback(Value[ConstantsModule.RoduxKey]) then
						Flag = true
						ChangedConnection:disconnect()
						task.spawn(Callback1)
					end
				end)
				
				return function()
					-- upvalues: Flag (ref), ChangedConnection (ref)
					if not Flag then
						Flag = true
						ChangedConnection:disconnect()
					end
				end
			end
		end
		
		local function unmountMomentsCreationFlow()
			-- upvalues: config (copy), RoactModule (upval), ConstantsModule (upval), Parent1 (upval), MomentsCreationFlowClosedModule (upval)
			local MomentsCreationFlowDestroyingConnection = config._momentsCreationFlowDestroyingConnection
			config._momentsCreationFlowDestroyingConnection = nil
			
			if MomentsCreationFlowDestroyingConnection then
				MomentsCreationFlowDestroyingConnection:Disconnect()
			end
			local MomentsCreationFlowHandle = config._momentsCreationFlowHandle
			config._momentsCreationFlowHandle = nil
			
			if MomentsCreationFlowHandle then
				RoactModule.unmount(MomentsCreationFlowHandle)
			end
			if config._store:getState()[ConstantsModule.RoduxKey].MomentsCreationFlow.IsOpen then
				local MomentsCreationModule = require(Parent1.MomentsCreation)
				MomentsCreationModule.resetCreationFlow(MomentsCreationModule.Enums.CreationFlowState.Preview)
				config._store:dispatch(MomentsCreationFlowClosedModule())
			end
		end
		
		function config.mountCaptureManager(p2)
			-- upvalues: EnableCapturesBulkManagementResult (copy), EligibleForCapturesFeatureResult (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), mountWhenNeeded (copy), config (copy), WrapWithProvidersModule (copy), config1 (copy), ReactModule (upval), Parent (upval), CaptureManagerScreenModule (upval)
			if not EnableCapturesBulkManagementResult then return end
			if not EligibleForCapturesFeatureResult then return end
			if FFlagCapturesInExpLoadUIOnFirstUseModule then
				mountWhenNeeded(function(p3)
					return p3.CaptureManager.IsOpen
				end, function()
					-- upvalues: config (upval), WrapWithProvidersModule (upval), p2 (copy), config1 (upval), ReactModule (upval), Parent (upval)
					config._captureManagerHandle = WrapWithProvidersModule(p2, config1, {
						CaptureManager = ReactModule.createElement(require(Parent.Components.CaptureManager.CaptureManagerScreen))
					})
				end)
				
				return
			else
				config._captureManagerHandle = WrapWithProvidersModule(p2, config1, {
					CaptureManager = ReactModule.createElement(CaptureManagerScreenModule)
				})
			end
		end
		
		function config.mountCaptureOverlay(p2)
			-- upvalues: EligibleForCapturesFeatureResult (copy), ReactModule (upval), CaptureOverlayModule (upval), config (copy), WrapWithProvidersModule (copy), config1 (copy)
			if EligibleForCapturesFeatureResult then
				config._captureOverlayHandle = WrapWithProvidersModule(p2, config1, {
					CaptureOverlay = ReactModule.createElement(CaptureOverlayModule)
				})
				
				return
			end
		end
		
		local Callback1 = nil
		
		function config.mountCarousel(p2)
			-- upvalues: EligibleForCapturesFeatureResult (copy), SetupFireEventModuleResult (copy), FFlagCapturesGalleryScene3DViewerModule (upval), Callback1 (ref), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), mountWhenNeeded (copy), config (copy), WrapWithProvidersModule (copy), ReactModule (upval), Parent (upval), CarouselScreenModule (upval)
			if not EligibleForCapturesFeatureResult then return end
			local config1 = {
				fireAnalyticsEvent = SetupFireEventModuleResult,
				closeSettingsMenu = if FFlagCapturesGalleryScene3DViewerModule then function()
					-- upvalues: Callback1 (upval)
					if Callback1 ~= nil then
						Callback1()
					end
				end else nil
			}
			
			if FFlagCapturesInExpLoadUIOnFirstUseModule then
				mountWhenNeeded(function(p3)
					return p3.Carousel.IsOpen
				end, function()
					-- upvalues: config (upval), WrapWithProvidersModule (upval), p2 (copy), config1 (copy), ReactModule (upval), Parent (upval)
					config._carouselHandle = WrapWithProvidersModule(p2, config1, {
						CarouselScreen = ReactModule.createElement(require(Parent.Components.CapturesCarousel.CarouselScreen))
					})
				end)
				
				return
			else
				config._carouselHandle = WrapWithProvidersModule(p2, config1, {
					CarouselScreen = ReactModule.createElement(CarouselScreenModule)
				})
			end
		end
		
		function config.mountCoreUI(p2, ChromeEnabled, p3)
			-- upvalues: EligibleForCapturesFeatureResult (copy), SetupFireEventModuleResult (copy), FFlagCapturesControlsGalleryButtonModule (upval), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), EngineStateTrackerModule (upval), config (copy), WrapWithProvidersModule (copy), ReactModule (upval), CoreUIListenersModule (upval), mountWhenNeeded (copy), CapturesToastTypeModule (upval), Parent (upval), CaptureServicePromptsModule (upval), CapturesCoreUIModule (upval)
			if not EligibleForCapturesFeatureResult then return end
			local config1 = {
				chromeEnabled = ChromeEnabled,
				fireAnalyticsEvent = SetupFireEventModuleResult,
				openGallery = if FFlagCapturesControlsGalleryButtonModule then p3 else nil
			}
			
			if FFlagCapturesInExpLoadUIOnFirstUseModule then
				EngineStateTrackerModule.start()
				config._coreUiListenersHandle = WrapWithProvidersModule(p2, config1, {
					CoreUIListeners = ReactModule.createElement(CoreUIListenersModule)
				}, "CapturesCoreUIListeners", { withFoundationProvider = false })
				mountWhenNeeded(function(p4): boolean
					-- upvalues: CapturesToastTypeModule (upval)
					return p4.IsActive == true or (p4.Toast.ToastType ~= CapturesToastTypeModule.None or p4.Prompts[1] ~= nil or p4.IsVideoCaptureActive.status == true)
				end, function()
					-- upvalues: config (upval), WrapWithProvidersModule (upval), p2 (copy), config1 (copy), ReactModule (upval), Parent (upval)
					config._coreUiHandle = WrapWithProvidersModule(p2, config1, {
						CaptureServicePrompts = ReactModule.createElement(require(Parent.Components.CaptureService.CaptureServicePrompts)),
						CapturesCoreUI = ReactModule.createElement(require(Parent.Components.CoreUI.CapturesCoreUI))
					}, "CapturesCoreUI")
				end)
				
				return
			else
				config._coreUiHandle = WrapWithProvidersModule(p2, config1, {
					CaptureServicePrompts = ReactModule.createElement(CaptureServicePromptsModule),
					CapturesCoreUI = ReactModule.createElement(CapturesCoreUIModule)
				}, "CapturesCoreUI")
			end
		end
		
		function config.mountMenuPage(p2, CloseSettingsMenu, ChromeEnabled)
			-- upvalues: EligibleForCapturesFeatureResult (copy), SetupFireEventModuleResult (copy), FFlagCapturesGalleryScene3DViewerModule (upval), Callback1 (ref), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), EngineStateTrackerModule (upval), mountWhenNeeded (copy), config (copy), WrapWithProvidersModule (copy), ReactModule (upval), Parent (upval), CapturesPageModule (upval)
			if not EligibleForCapturesFeatureResult then return end
			local config1 = {
				chromeEnabled = ChromeEnabled,
				fireAnalyticsEvent = SetupFireEventModuleResult
			}
			
			if FFlagCapturesGalleryScene3DViewerModule then
				Callback1 = CloseSettingsMenu
			end
			if FFlagCapturesInExpLoadUIOnFirstUseModule then
				EngineStateTrackerModule.start()
				mountWhenNeeded(function(p3)
					return p3.IsMenuOpen
				end, function()
					-- upvalues: config (upval), WrapWithProvidersModule (upval), p2 (copy), config1 (copy), ReactModule (upval), Parent (upval), CloseSettingsMenu (copy)
					config._menuPageHandle = WrapWithProvidersModule(p2, config1, {
						CapturesPage = ReactModule.createElement(require(Parent.Components.CoreUI.CapturesPage), { closeSettingsMenu = CloseSettingsMenu })
					})
				end)
				
				return
			else
				config._menuPageHandle = WrapWithProvidersModule(p2, config1, {
					CapturesPage = ReactModule.createElement(CapturesPageModule, { closeSettingsMenu = CloseSettingsMenu })
				})
			end
		end
		
		function config.mountMomentsCreationFlow(p2)
			-- upvalues: FFlagCreateMomentsToastModule (upval), EligibleForCapturesFeatureResult (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (upval), config (copy), unmountMomentsCreationFlow (copy), mountWhenNeeded (copy), WrapWithProvidersModule (copy), config1 (copy), ReactModule (upval), Parent (upval), MomentsCreationFlowScreenModule (upval)
			if not FFlagCreateMomentsToastModule then return end
			if not EligibleForCapturesFeatureResult then return end
			if FFlagCapturesInExpLoadUIOnFirstUseModule then
				if config._momentsCreationFlowHandle or config._momentsCreationFlowDestroyingConnection then
					unmountMomentsCreationFlow()
				end
				if config._momentsCreationFlowCancelMount then
					config._momentsCreationFlowCancelMount()
				end
				local MomentsCreationFlowRequest = {}
				config._momentsCreationFlowRequest = MomentsCreationFlowRequest
				config._momentsCreationFlowDestroyingConnection = p2.Destroying:Connect(function()
					-- upvalues: config (upval), MomentsCreationFlowRequest (copy), unmountMomentsCreationFlow (upval)
					if config._momentsCreationFlowRequest == MomentsCreationFlowRequest then
						config._momentsCreationFlowRequest = nil
						
						if config._momentsCreationFlowCancelMount then
							config._momentsCreationFlowCancelMount()
							config._momentsCreationFlowCancelMount = nil
						end
					end
					unmountMomentsCreationFlow()
				end)
				config._momentsCreationFlowCancelMount = mountWhenNeeded(function(p3)
					return p3.MomentsCreationFlow.IsOpen
				end, function()
					-- upvalues: config (upval), MomentsCreationFlowRequest (copy), WrapWithProvidersModule (upval), p2 (copy), config1 (upval), ReactModule (upval), Parent (upval)
					if config._momentsCreationFlowRequest == MomentsCreationFlowRequest then
						config._momentsCreationFlowHandle = WrapWithProvidersModule(p2, config1, {
							MomentsCreationFlowScreen = ReactModule.createElement(require(Parent.Components.MomentsCreationFlow.MomentsCreationFlowScreen))
						}, nil, { withFoundationProvider = false })
						
						return
					end
				end)
				
				return
			else
				if config._momentsCreationFlowHandle then
					unmountMomentsCreationFlow()
				end
				config._momentsCreationFlowHandle = WrapWithProvidersModule(p2, config1, {
					MomentsCreationFlowScreen = ReactModule.createElement(MomentsCreationFlowScreenModule)
				}, nil, { withFoundationProvider = false })
				config._momentsCreationFlowDestroyingConnection = p2.Destroying:Connect(unmountMomentsCreationFlow)
			end
		end
		
		return config
	end
}