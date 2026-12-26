-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.2ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagBuildExperienceInGameShell = SharedFlagsModule.FFlagBuildExperienceInGameShell
local ShouldSkipHistoricalMessageFunction = require(CorePackages.Workspace.Packages.ExpChat).shouldSkipHistoricalMessage
local FFlagAddTopBarScrimModule = require(script.Flags.FFlagAddTopBarScrim)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local DesignTokenProvider = require(CorePackages.Workspace.Packages.Style).DesignTokenProvider
local CrossExperienceVoiceModule = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local ReactSceneUnderstandingModule = require(CorePackages.Packages.ReactSceneUnderstanding)
local ReactModule = require(CorePackages.Packages.React)
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local SignalsModule = if FFlagBuildExperienceInGameShell then require(CorePackages.Packages.Signals) else nil
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local ColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode
local UniversalAppPolicyModule = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local RoactAppPolicy = UniversalAppPolicyModule.RoactAppPolicy
local AppFeaturePolicies = UniversalAppPolicyModule.AppFeaturePolicies
local Constants = UIBloxModule.App.Style.Constants
local DisplayModule = require(CorePackages.Workspace.Packages.Display)
local UiModeStyleProvider = require(CorePackages.Workspace.Packages.Style).UiModeStyleProvider
local VoiceStateContextModule = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local TenFootInterfaceModule = require(RobloxGui.Modules.TenFootInterface)
local IsNewInGameMenuEnabledModule = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local EnabledResult = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local ServiceModule = nil
local TopBarScrimModule = nil

if EnabledResult then
	ServiceModule = require(RobloxGui.Modules.Chrome.Service)
	TopBarScrimModule = require(script.Components.TopBarScrim)
end
local ConstantsModule = require(script.Constants)
local MenuNavigationPromptTokenMapperModule = require(script.TokenMappers.MenuNavigationPromptTokenMapper)
local CoreGuiCommonModule = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeSetCores = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarSignalizeSetCores
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommonModule.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarDeprecateGameInfoRoduxModule = require(script.Flags.FFlagTopBarDeprecateGameInfoRodux)
local FFlagTopBarDeprecateGamepadNavigationDialogRoduxModule = require(script.Flags.FFlagTopBarDeprecateGamepadNavigationDialogRodux)
local CoreScriptsErrorBoundaryModule = require(CorePackages.Workspace.Packages.CoreScriptsErrorBoundary)
local CoreScriptsErrorBoundary = CoreScriptsErrorBoundaryModule.CoreScriptsErrorBoundary
local Surfaces = CoreScriptsErrorBoundaryModule.Surfaces
local FFlagCoreScriptsReactTreeCrashCounter = CoreScriptsErrorBoundaryModule.Flags.FFlagCoreScriptsReactTreeCrashCounter
local FFlagTopBarDeprecateChatRoduxModule = require(script.Flags.FFlagTopBarDeprecateChatRodux)
local FFlagTopBarDeprecateDisplayOptionsRoduxModule = require(script.Flags.FFlagTopBarDeprecateDisplayOptionsRodux)
local FFlagTopBarRefactor = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarRefactor
local FFlagEnablePlaytestModeUnibar = SharedFlagsModule.FFlagEnablePlaytestModeUnibar
local Effect = nil

if EnabledResult then
	if FFlagBuildExperienceInGameShell then
		local DisplayStore = DisplayModule.GetDisplayStore(false)
		DisplayStore.setGuiInset(function(p1)
			-- upvalues: ConstantsModule (copy)
			return {
				left = p1.left,
				top = ConstantsModule.ApplyDisplayScale(ConstantsModule.TopBarHeight),
				right = p1.right,
				bottom = p1.bottom
			}
		end)
		Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: DisplayStore (copy), GuiService (copy)
			local GuiInset = DisplayStore.getGuiInset(p1)
			GuiService:SetGlobalGuiInset(GuiInset.left, GuiInset.top, GuiInset.right, GuiInset.bottom)
		end)
	else
		local function SetGlobalGuiInset()
			-- upvalues: GuiService (copy), ConstantsModule (copy), DisplayModule (copy)
			local GuiInset, GuiInset2 = GuiService:GetGuiInset()
			GuiService:SetGlobalGuiInset(GuiInset.X, ConstantsModule.ApplyDisplayScale(ConstantsModule.TopBarHeight), GuiInset2.X, GuiInset2.Y)
			DisplayModule.GetDisplayStore().setGuiInset({
				left = GuiInset.X,
				top = ConstantsModule.ApplyDisplayScale(ConstantsModule.TopBarHeight),
				right = GuiInset2.X,
				bottom = GuiInset2.Y
			})
		end
		
		SetGlobalGuiInset()
	end
end
local TopBarAppModule = if FFlagTopBarRefactor then require(script.ComponentsV2.TopBarApp) else require(script.Components.TopBarApp)
local ReducerModule = require(script.Reducer)
local SetSmallTouchDeviceModule = require(script.Actions.SetSmallTouchDevice)
local SetInspectMenuOpenModule = require(script.Actions.SetInspectMenuOpen)
local SetGamepadMenuOpenModule = require(script.Actions.SetGamepadMenuOpen)
local SetGamepadNavigationDialogOpenModule = require(script.Actions.SetGamepadNavigationDialogOpen)
local UpdateUnreadMessagesBadgeModule = require(script.Actions.UpdateUnreadMessagesBadge)
local GetCanChatModule = require(script.Thunks.GetCanChat)
local GetGameNameModule = require(script.Thunks.GetGameName)
local RegisterSetCoresModule = require(script.registerSetCores)
local GlobalConfigModule = require(script.GlobalConfig)
local RoactAppExperimentModule = require(CorePackages.Packages.RoactAppExperiment)
local FFlagAddMenuNavigationToggleDialog = SharedFlagsModule.FFlagAddMenuNavigationToggleDialog
local FFlagGamepadNavigationDialogABTestModule = require(script.Flags.FFlagGamepadNavigationDialogABTest)
local GetFFlagEnableCrossExpVoiceFunction = SharedFlagsModule.GetFFlagEnableCrossExpVoice
local Component = CrossExperienceVoiceModule.Component
local Ftux = RobloxGui.Modules.FTUX
local GetFFlagEnableVRFTUXExperienceModule = require(Ftux.Flags.GetFFlagEnableVRFTUXExperience)
local GetFFlagDebugEnableVRFTUXExperienceInStudioModule = require(Ftux.Flags.GetFFlagDebugEnableVRFTUXExperienceInStudio)
local PlatformEnumModule = require(Ftux.Enums.PlatformEnum)
local IsFTUXExperienceModule = require(Ftux.Utility.IsFTUXExperience)
local FtuxModule = require(script.Parent.FTUX)
local IsRunningInStudioFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isRunningInStudio
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local ConnectToIsSpatialChangedFunction = require(CorePackages.Workspace.Packages.AppCommonLib).connectToIsSpatialChanged
local FFlagStudioDeviceSimVRSwitchFixes = SharedFlagsModule.FFlagStudioDeviceSimVRSwitchFixes

local function SpatialRemountGate()
	-- upvalues: ReactModule (copy), IsSpatialFunction (copy), ConnectToIsSpatialChangedFunction (copy), TopBarAppModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(IsSpatialFunction())
	ReactModule.useEffect(function()
		-- upvalues: ConnectToIsSpatialChangedFunction (upval), UseStateResult2 (copy)
		local ConnectToIsSpatialChangedResult = ConnectToIsSpatialChangedFunction(UseStateResult2, true)
		
		return function()
			-- upvalues: ConnectToIsSpatialChangedResult (copy)
			ConnectToIsSpatialChangedResult:Disconnect()
		end
	end, {})
	
	return ReactModule.createElement(ReactModule.Fragment, { key = if UseStateResult then "spatial" else "flat" }, { TopBarApp = ReactModule.createElement(TopBarAppModule) })
end

local Module = {}
Module.__index = Module

if FFlagBuildExperienceInGameShell then
	Module._disposeGlobalGuiInsetEffect = Effect
end
function Module.new()
	-- upvalues: Module (copy), GlobalConfigModule (copy), RoactModule (copy), TenFootInterfaceModule (copy), EnabledResult (copy), GuiService (copy), ConstantsModule (copy), FFlagEnablePlaytestModeUnibar (copy), RoduxModule (copy), ReducerModule (copy), FFlagTopBarSignalizeSetCores (copy), RegisterSetCoresModule (copy), FFlagTopBarDeprecateChatRoduxModule (copy), GetCanChatModule (copy), FFlagTopBarDeprecateGameInfoRoduxModule (copy), GetGameNameModule (copy), GetFFlagDebugEnableVRFTUXExperienceInStudioModule (copy), IsRunningInStudioFunction (copy), FtuxModule (copy), PlatformEnumModule (copy), GetFFlagEnableVRFTUXExperienceModule (copy), IsFTUXExperienceModule (copy), IsNewInGameMenuEnabledModule (copy), RobloxGui (copy), FFlagTopBarDeprecateDisplayOptionsRoduxModule (copy), SetSmallTouchDeviceModule (copy), UtilityModule (copy), ColorMode (copy), Constants (copy), UiModeStyleProvider (copy), FFlagStudioDeviceSimVRSwitchFixes (copy), SpatialRemountGate (copy), TopBarAppModule (copy), FFlagAddMenuNavigationToggleDialog (copy), FFlagGamepadNavigationDialogABTestModule (copy), DesignTokenProvider (copy), MenuNavigationPromptTokenMapperModule (copy), ServiceModule (ref), FFlagAddTopBarScrimModule (copy), ReactModule (copy), TopBarScrimModule (ref), RoactRoduxModule (copy), RoactAppPolicy (copy), AppFeaturePolicies (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), RoactAppExperimentModule (copy), IXPService (copy), GetFFlagEnableCrossExpVoiceFunction (copy), Component (copy), ReactSceneUnderstandingModule (copy), VoiceStateContextModule (copy), FFlagCoreScriptsReactTreeCrashCounter (copy), CoreScriptsErrorBoundary (copy), Surfaces (copy), CorePackages (copy), CoreGui (copy), ShouldSkipHistoricalMessageFunction (copy), UpdateUnreadMessagesBadgeModule (copy), FFlagTopBarDeprecateGamepadNavigationDialogRoduxModule (copy)
	local Meta = setmetatable({}, Module)
	
	if GlobalConfigModule.propValidation then
		RoactModule.setGlobalConfig({ propValidation = true })
	end
	if GlobalConfigModule.elementTracing then
		RoactModule.setGlobalConfig({ elementTracing = true })
	end
	if not TenFootInterfaceModule:IsEnabled() and not EnabledResult then
		GuiService:SetGlobalGuiInset(0, ConstantsModule.TopBarHeight, 0, 0)
	end
	if FFlagEnablePlaytestModeUnibar then
		require(script.initPlaytestMode)()
	end
	Meta.store = RoduxModule.Store.new(ReducerModule, nil, { RoduxModule.thunkMiddleware })
	
	if not FFlagTopBarSignalizeSetCores then
		RegisterSetCoresModule(Meta.store)
	end
	if not FFlagTopBarDeprecateChatRoduxModule then
		Meta.store:dispatch(GetCanChatModule)
	end
	if not FFlagTopBarDeprecateGameInfoRoduxModule then
		Meta.store:dispatch(GetGameNameModule)
	end
	if GetFFlagDebugEnableVRFTUXExperienceInStudioModule() and IsRunningInStudioFunction() then
		FtuxModule.mountFtuxMenu(PlatformEnumModule.QuestVR)
	end
	if GetFFlagEnableVRFTUXExperienceModule() and IsFTUXExperienceModule(PlatformEnumModule.QuestVR) then
		FtuxModule.mountFtuxMenu(PlatformEnumModule.QuestVR)
	end
	if IsNewInGameMenuEnabledModule() then
		require(RobloxGui.Modules.InGameMenuInit).mountInGameMenu()
	end
	if not FFlagTopBarDeprecateDisplayOptionsRoduxModule then
		coroutine.wrap(function()
			-- upvalues: Meta (copy), SetSmallTouchDeviceModule (upval), UtilityModule (upval)
			Meta.store:dispatch(SetSmallTouchDeviceModule(UtilityModule:IsSmallTouchScreen()))
		end)()
	end
	local Style = {
		themeName = ColorMode.Dark,
		fontName = Constants.FontName.Gotham
	}
	
	local function wrapWithUiModeStyleProvider(p1)
		-- upvalues: RoactModule (upval), UiModeStyleProvider (upval), Style (copy)
		return {
			UiModeStyleProvider = RoactModule.createElement(UiModeStyleProvider, { style = Style }, p1)
		}
	end
	
	local Element = if FFlagStudioDeviceSimVRSwitchFixes then RoactModule.createElement(SpatialRemountGate) else RoactModule.createElement(TopBarAppModule)
	
	if FFlagAddMenuNavigationToggleDialog or FFlagGamepadNavigationDialogABTestModule then
		Element = RoactModule.createElement(DesignTokenProvider, {
			tokenMappers = {
				MenuNavigationPrompt = if FFlagGamepadNavigationDialogABTestModule then MenuNavigationPromptTokenMapperModule else nil
			}
		}, { TopBarApp = Element })
	end
	local ScreenGui = ServiceModule and (FFlagAddTopBarScrimModule and ReactModule.createElement("ScreenGui", {
		IgnoreGuiInset = true,
		DisplayOrder = -2,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, {
		TopBarScrim = ReactModule.createElement(TopBarScrimModule)
	}))
	Meta.root = RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = Meta.store }, {
		PolicyProvider = RoactModule.createElement(RoactAppPolicy.Provider, { policy = { AppFeaturePolicies } }, (wrapWithUiModeStyleProvider({
			LocalizationProvider = RoactModule.createElement(LocalizationProvider, {
				localization = Localization.new(LocalizationService.RobloxLocaleId)
			}, {
				ExperimentProvider = RoactModule.createFragment({
					RoactAppExperimentProvider = RoactModule.createElement(RoactAppExperimentModule.Provider, { value = IXPService }, { TopBarApp = Element, TopBarScrim = ScreenGui }),
					CrossExperienceVoice = GetFFlagEnableCrossExpVoiceFunction() and RoactModule.createElement(Component) or nil
				})
			})
		})))
	})
	Meta.root = RoactModule.createElement(ReactSceneUnderstandingModule.SceneAnalysisProvider, nil, Meta.root)
	Meta.root = RoactModule.createElement(VoiceStateContextModule.Provider, nil, Meta.root)
	Meta.root = RoactModule.createElement("Folder", { Name = "TopBarApp" }, Meta.root)
	
	if FFlagCoreScriptsReactTreeCrashCounter then
		Meta.root = RoactModule.createElement(CoreScriptsErrorBoundary, { surface = Surfaces.TopBar }, Meta.root)
	end
	if not require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils).isViewer() then
		Meta.element = RoactModule.mount(Meta.root, CoreGui, "TopBar")
	end
	if not FFlagTopBarDeprecateChatRoduxModule then
		game:GetService("TextChatService").MessageReceived:Connect(function(TextChatMessage)
			-- upvalues: ShouldSkipHistoricalMessageFunction (upval), Meta (copy), UpdateUnreadMessagesBadgeModule (upval)
			if not ShouldSkipHistoricalMessageFunction(TextChatMessage) then
				Meta.store:dispatch(UpdateUnreadMessagesBadgeModule(1))
			end
		end)
	end
	if FFlagGamepadNavigationDialogABTestModule and not FFlagTopBarDeprecateGamepadNavigationDialogRoduxModule then
		local UserInputService = game:GetService("UserInputService")
		local Connection = nil
		
		local function disconnectGamepadConnected() --[[ Line: 333 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
		
		if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
			Meta:setGamepadNavigationDialogOpen(true)
		else
			Connection = UserInputService.GamepadConnected:Connect(function()
				-- upvalues: Meta (copy), Connection (ref), disconnectGamepadConnected (copy)
				Meta:setGamepadNavigationDialogOpen(true)
				disconnectGamepadConnected()
			end)
		end
		GuiService:GetPropertyChangedSignal("MenuIsOpen"):Connect(disconnectGamepadConnected)
	end
	return Meta
end

function Module:setInspectMenuOpen(p1)
	-- upvalues: FFlagTopBarSignalizeMenuOpen (copy), SetInspectMenuOpenModule (copy)
	if not FFlagTopBarSignalizeMenuOpen then
		self.store:dispatch(SetInspectMenuOpenModule(p1))
	end
end

function Module:setGamepadMenuOpen(p1)
	-- upvalues: SetGamepadMenuOpenModule (copy)
	self.store:dispatch(SetGamepadMenuOpenModule(p1))
end

function Module:setGamepadNavigationDialogOpen(p1)
	-- upvalues: FFlagTopBarDeprecateDisplayOptionsRoduxModule (copy), SetGamepadNavigationDialogOpenModule (copy)
	if not FFlagTopBarDeprecateDisplayOptionsRoduxModule then
		self.store:dispatch(SetGamepadNavigationDialogOpenModule(p1))
	end
end

return Module.new()