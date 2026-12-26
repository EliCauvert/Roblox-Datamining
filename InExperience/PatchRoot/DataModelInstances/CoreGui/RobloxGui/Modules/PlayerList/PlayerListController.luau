-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.5ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local UtilityModule = require(RobloxGui.Modules.Settings.Utility)
local CachedPolicyServiceModule = require(CorePackages.Workspace.Packages.CachedPolicyService)
local RoactModule = require(CorePackages.Packages.Roact)
local RoduxModule = require(CorePackages.Packages.Rodux)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local FoundationModule = require(CorePackages.Packages.Foundation)
local FoundationProvider = FoundationModule.FoundationProvider
local ColorMode = FoundationModule.Enums.ColorMode
local ReactModule = require(CorePackages.Packages.React)
local UseEventConnectionFunction = require(CorePackages.Packages.ReactUtils).useEventConnection
local Constants = UIBloxModule.App.Style.Constants
local ApolloClientModule = require(CoreGui.RobloxGui.Modules.ApolloClient)
local ApolloProvider = require(CorePackages.Packages.ApolloClient).ApolloProvider
local Parent = script.Parent
local SignalsModule = require(CorePackages.Packages.Signals)
local InExperienceTopBarModule = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local ReducerModule = require(Parent.Reducers.Reducer)
local GlobalConfigModule = require(Parent.GlobalConfig)
local PlayerListSwitcherModule = require(Parent.PlayerListSwitcher)
local MakePlayerInfoRequestsModule = require(Parent.Thunks.MakePlayerInfoRequests)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local PlatformLeaderboardsClientModule = require(CorePackages.Workspace.Packages.PlatformLeaderboardsClient)
local PlayerIconInfoStoreModule = require(CorePackages.Workspace.Packages.PlayerIconInfoStore)
local BlockingUtilityModule = require(CorePackages.Workspace.Packages.BlockingUtility)
local Constants1 = PlayerListModule.Common.Constants
local PlayerRelationshipStore = PlayerListModule.PlayerRelationshipStore
local PlayerListPanel = PlayerListModule.Presentation.PlayerListPanel
local PlayerContextualMenuView = PlayerListModule.Presentation.PlayerContextualMenuView
local LeaderboardScrim = PlayerListModule.Presentation.LeaderboardScrim
local SetPlayerListEnabledModule = require(Parent.Actions.SetPlayerListEnabled)
local SetPlayerListVisibilityModule = require(Parent.Actions.SetPlayerListVisibility)
local SetTempHideKeyModule = require(Parent.Actions.SetTempHideKey)
local SetTenFootInterfaceModule = require(Parent.Actions.SetTenFootInterface)
local SetSmallTouchDeviceModule = require(Parent.Actions.SetSmallTouchDevice)
local SetIsUsingGamepadModule = require(Parent.Actions.SetIsUsingGamepad)
local SetMinimizedModule = require(Parent.Actions.SetMinimized)
local SetSubjectToChinaPoliciesModule = require(Parent.Actions.SetSubjectToChinaPolicies)
local SetSettingsModule = require(Parent.Actions.SetSettings)

if not Players.LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
end
local FStringPlayerListOverrideTypeModule = require(Parent.Flags.FStringPlayerListOverrideType)
local FFlagReplacePlayerIconRoduxWithSignal = require(CorePackages.Workspace.Packages.SharedFlags).FFlagReplacePlayerIconRoduxWithSignal
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagLuaSupportMicroGamepadPreferredInput = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local FFlagEnableMobilePlayerListOnGamepad = PlayerListModule.Flags.FFlagEnableMobilePlayerListOnGamepad
local IsReskinConsoleMobileRouteFunction = PlayerListModule.Common.isReskinConsoleMobileRoute
local FFlagPlatformLeaderboardPersistStoreOnRemount = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlatformLeaderboardPersistStoreOnRemount
local FFlagPlayerListReskin = PlayerListModule.Flags.FFlagPlayerListReskin
local FFlagPlayerListContrastingTeamText = PlayerListModule.Flags.FFlagPlayerListContrastingTeamText
local FFlagPlayerListPersistVisibilityModule = require(Parent.Flags.FFlagPlayerListPersistVisibility)
local PlayerListContainer = PlayerListModule.Container.PlayerListContainer
local LeaderboardStoreInstanceManager = PlayerListModule.LeaderboardStoreInstanceManager
local PlayerListVisibilityStore = PlayerListModule.PlayerListVisibilityStore
local PlayerContextualMenuStore = PlayerListModule.PlayerContextualMenuStore
local PlayerIconInfoStore = PlayerIconInfoStoreModule.PlayerIconInfoStore
local FFlagTopBarSignalizeSetCores = InExperienceTopBarModule.Flags.FFlagTopBarSignalizeSetCores

local function isUnderTestEZ(): boolean --[[ Line: 90 | Recovered 1 call inlined by the compiler ]]
	return _G.__TESTEZ_RUNNING_TEST__ == true
end

local function isTouchOrGamepadInput(PreferredInput): boolean --[[ Line: 96 | Recovered 13 calls inlined by the compiler ]]
	-- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (copy)
	return PreferredInput == Enum.PreferredInput.Touch or (PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput and PreferredInput == Enum.PreferredInput.MicroGamepad)
end

local function isCurrentReskinConsoleMobileRoute(PreferredInput)
	-- upvalues: IsReskinConsoleMobileRouteFunction (copy), GuiService (copy)
	return IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	})
end

local function isLargeConsoleLayout(PreferredInput) --[[ Line: 115 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: IsReskinConsoleMobileRouteFunction (copy), GuiService (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), isTouchOrGamepadInput (copy)
	return IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	}) or GuiService.ViewportDisplaySize == Enum.DisplaySize.Large and isTouchOrGamepadInput(PreferredInput)
end

local function isSmallTouchScreen(PreferredInput) --[[ Line: 120 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy), UtilityModule (copy), IsReskinConsoleMobileRouteFunction (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), FStringPlayerListOverrideTypeModule (copy), isTouchOrGamepadInput (copy)
	local IsViewportDisplaySizeMatch = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
	
	return UtilityModule:IsSmallTouchScreen() or ((if IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	}) then IsReskinConsoleMobileRouteFunction({
		displaySize = GuiService.ViewportDisplaySize,
		preferredInput = PreferredInput
	}) else GuiService.ViewportDisplaySize == Enum.DisplaySize.Large and isTouchOrGamepadInput(PreferredInput)) or (IsViewportDisplaySizeMatch and isTouchOrGamepadInput(PreferredInput) or FStringPlayerListOverrideTypeModule == "mobile"))
end

local function setupSettings(Store)
	-- upvalues: SetSettingsModule (copy), UserGameSettings (copy)
	local function updateSettings() --[[ Line: 129 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Store (copy), SetSettingsModule (upval), UserGameSettings (upval)
		Store:dispatch(SetSettingsModule({
			reducedMotion = UserGameSettings.ReducedMotion,
			preferredTransparency = UserGameSettings.PreferredTransparency
		}))
	end
	
	updateSettings()
	UserGameSettings:GetPropertyChangedSignal("PreferredTransparency"):Connect(function()
		-- upvalues: Store (copy), SetSettingsModule (upval), UserGameSettings (upval), updateSettings (copy)
		updateSettings()
	end)
	UserGameSettings:GetPropertyChangedSignal("ReducedMotion"):Connect(function()
		-- upvalues: Store (copy), SetSettingsModule (upval), UserGameSettings (upval), updateSettings (copy)
		updateSettings()
	end)
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), FFlagPlayerListReskin (copy), GlobalConfigModule (copy), RoactModule (copy), RoduxModule (copy), ReducerModule (copy), setupSettings (copy), StarterGui (copy), SetPlayerListEnabledModule (copy), SetSmallTouchDeviceModule (copy), UserInputService (copy), GuiService (copy), UtilityModule (copy), IsReskinConsoleMobileRouteFunction (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), FStringPlayerListOverrideTypeModule (copy), SetTenFootInterfaceModule (copy), SetSubjectToChinaPoliciesModule (copy), CachedPolicyServiceModule (copy), ColorMode (copy), Constants (copy), RoactRoduxModule (copy), PlayerListSwitcherModule (copy), ApolloProvider (copy), ApolloClientModule (copy), SetIsUsingGamepadModule (copy), LeaderboardStoreInstanceManager (copy), FFlagReplacePlayerIconRoduxWithSignal (copy), PlayerIconInfoStore (copy), PlayerListContainer (copy), RobloxGui (copy), CoreGui (copy), FFlagTopBarSignalizeSetCores (copy), SignalsModule (copy), InExperienceTopBarModule (copy), isTouchOrGamepadInput (copy), isSmallTouchScreen (copy)
	local Meta = setmetatable({}, Module)
	
	if FFlagPlayerListReskin then
		return Meta:_setupReskin()
	end
	if GlobalConfigModule.propValidation then
		RoactModule.setGlobalConfig({ propValidation = true })
	end
	if GlobalConfigModule.elementTracing then
		RoactModule.setGlobalConfig({ elementTracing = true })
	end
	Meta.layerCollectorRef = RoactModule.createRef()
	Meta.store = RoduxModule.Store.new(ReducerModule, nil, { RoduxModule.thunkMiddleware })
	setupSettings(Meta.store)
	
	if not StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList) then
		Meta.store:dispatch(SetPlayerListEnabledModule(false))
	end
	coroutine.wrap(function()
		-- upvalues: Meta (copy), SetSmallTouchDeviceModule (upval), UserInputService (upval), GuiService (upval), UtilityModule (upval), IsReskinConsoleMobileRouteFunction (upval), FFlagLuaSupportMicroGamepadPreferredInput (upval), FStringPlayerListOverrideTypeModule (upval), isTouchOrGamepadInput (upval), isSmallTouchScreen (upval)
		local PreferredInput = UserInputService.PreferredInput
		Meta.store:dispatch(SetSmallTouchDeviceModule(isSmallTouchScreen(PreferredInput)))
	end)()
	Meta.store:dispatch(SetTenFootInterfaceModule(false))
	coroutine.wrap(function()
		-- upvalues: Meta (copy), SetSubjectToChinaPoliciesModule (upval), CachedPolicyServiceModule (upval)
		Meta.store:dispatch(SetSubjectToChinaPoliciesModule(CachedPolicyServiceModule:IsSubjectToChinaPolicies()))
	end)()
	Meta:_trackEnabled()
	Meta.root = RoactModule.createElement(RoactRoduxModule.StoreProvider, { store = Meta.store }, {
		Switcher = RoactModule.createElement(PlayerListSwitcherModule, {
			appStyleForUiModeStyleProvider = {
				themeName = ColorMode.Dark,
				fontName = Constants.FontName.Gotham
			},
			setLayerCollectorEnabled = function(Enabled)
				-- upvalues: Meta (copy)
				if Meta.layerCollectorRef.current then
					Meta.layerCollectorRef.current.Enabled = Enabled
				end
			end
		})
	})
	Meta.root = RoactModule.createElement(ApolloProvider, { client = ApolloClientModule }, { StoreProvider = Meta.root })
	
	function Meta._setIsUsingGamepad()
		-- upvalues: UserInputService (upval), Meta (copy), SetIsUsingGamepadModule (upval)
		local LastInputType = UserInputService:GetLastInputType()
		local Gamepad = LastInputType and LastInputType.Name:find("Gamepad")
		Meta.store:dispatch(SetIsUsingGamepadModule(Gamepad ~= nil))
	end
	
	function Meta._mountLeaderboardStore()
		-- upvalues: LeaderboardStoreInstanceManager (upval)
		LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
	end
	
	function Meta._unmountLeaderboardStore()
		-- upvalues: LeaderboardStoreInstanceManager (upval)
		LeaderboardStoreInstanceManager.cleanUpInstance()
	end
	
	Meta._unmountPlayerIconInfoStore = if FFlagReplacePlayerIconRoduxWithSignal then function()
		-- upvalues: PlayerIconInfoStore (upval)
		PlayerIconInfoStore.cleanUp()
	end else nil
	Meta._mountLeaderboardStore()
	Meta._setIsUsingGamepad()
	Meta.root = RoactModule.createElement(PlayerListContainer, {
		leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
		TopBarConstants = require(RobloxGui.Modules.TopBar.Constants)
	}, { PlayerListRoot = Meta.root })
	Meta.root = RoactModule.createElement("ScreenGui", {
		AutoLocalize = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		[RoactModule.Ref] = Meta.layerCollectorRef
	}, { PlayerListRoot = Meta.root })
	Meta.element = RoactModule.mount(Meta.root, CoreGui, "PlayerList")
	Meta.topBarEnabled = true
	Meta.mounted = true
	Meta.coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
	Meta:_updateMounted()
	Meta.SetVisibleChangedEvent = Instance.new("BindableEvent")
	Meta.VisibilityChangedEvent = Instance.new("BindableEvent")
	
	if FFlagTopBarSignalizeSetCores then
		Meta.disposeEffect = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceTopBarModule (upval), Meta (copy)
			local GetTopBarStoreFunction = InExperienceTopBarModule.Stores.GetTopBarStore
			
			if GetTopBarStoreFunction then
				Meta:SetTopBarEnabled(GetTopBarStoreFunction(p1).getTopBarCoreGuiEnabled(p1))
			end
		end)
	end
	Meta.store.changed:connect(function(Value, p1)
		-- upvalues: Meta (copy)
		if Value.displayOptions.setVisible ~= p1.displayOptions.setVisible then
			Meta.SetVisibleChangedEvent:Fire(Value.displayOptions.setVisible)
		end
		if Value.displayOptions.isVisible ~= p1.displayOptions.isVisible then
			Meta.VisibilityChangedEvent:Fire(Value.displayOptions.isVisible)
		end
	end)
	
	return Meta
end

function Module:_updateMounted()
	-- upvalues: RoactModule (copy), CoreGui (copy)
	local TopBarEnabled = self.coreGuiEnabled and self.topBarEnabled
	
	if TopBarEnabled and not self.mounted then
		self._mountLeaderboardStore()
		self._setIsUsingGamepad()
		self.element = RoactModule.mount(self.root, CoreGui, "PlayerList")
		self.mounted = true
		
		return
	end
	if not TopBarEnabled and self.mounted then
		RoactModule.unmount(self.element)
		self._unmountLeaderboardStore()
		
		if self._unmountPlayerIconInfoStore then
			self._unmountPlayerIconInfoStore()
		end
		self.mounted = false
		
		if self.inspector then
			self.inspector:destroy()
			self.inspector = nil
		end
	end
end

function Module._trackEnabled(p1)
	-- upvalues: StarterGui (copy), SetPlayerListEnabledModule (copy), GuiService (copy), Constants1 (copy)
	StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType, CoreGuiEnabled)
		-- upvalues: p1 (copy), SetPlayerListEnabledModule (upval), GuiService (upval), Constants1 (upval)
		if CoreGuiType == Enum.CoreGuiType.All or CoreGuiType == Enum.CoreGuiType.PlayerList then
			p1.coreGuiEnabled = CoreGuiEnabled
			p1:_updateMounted()
			p1.store:dispatch(SetPlayerListEnabledModule(CoreGuiEnabled))
			
			if not CoreGuiEnabled then
				GuiService:SetMenuIsOpen(false, Constants1.PLAYER_LIST_MENU)
			end
		end
	end)
end

function Module:GetIsModal()
	-- upvalues: FFlagPlayerListReskin (copy), UserInputService (copy), GuiService (copy), UtilityModule (copy), IsReskinConsoleMobileRouteFunction (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), FStringPlayerListOverrideTypeModule (copy), isTouchOrGamepadInput (copy), isSmallTouchScreen (copy)
	if FFlagPlayerListReskin then
		local PreferredInput = UserInputService.PreferredInput
		
		return isSmallTouchScreen(PreferredInput)
	else
		return self.store:getState().displayOptions.isSmallTouchDevice
	end
end

local PreferredTransparencyPropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")

local function ReskinElement(p1)
	-- upvalues: FFlagPlayerListContrastingTeamText (copy), ReactModule (copy), UserGameSettings (copy), UseEventConnectionFunction (copy), PreferredTransparencyPropertyChangedSignal (copy), LeaderboardScrim (copy), FoundationModule (copy), PlayerListContainer (copy), LeaderboardStoreInstanceManager (copy), PlayerListPanel (copy), PlayerContextualMenuView (copy), FoundationProvider (copy), ColorMode (copy)
	assert(FFlagPlayerListContrastingTeamText, "ReskinElement is only supported when FFlagPlayerListContrastingTeamText is on")
	local UseStateResult, UseStateResult2 = ReactModule.useState(UserGameSettings.PreferredTransparency)
	UseEventConnectionFunction(PreferredTransparencyPropertyChangedSignal, function()
		-- upvalues: UseStateResult2 (copy), UserGameSettings (upval)
		UseStateResult2(UserGameSettings.PreferredTransparency)
	end, { PreferredTransparencyPropertyChangedSignal })
	
	return ReactModule.createElement(FoundationProvider, {
		colorMode = ColorMode.Dark,
		device = p1.foundationDevice,
		preferences = { preferredTransparency = UseStateResult }
	}, {
		Scrim = ReactModule.createElement(LeaderboardScrim, { isSmallTouchDevice = p1.isSmallTouchDevice }),
		Container = ReactModule.createElement(FoundationModule.View, p1.resolveContainerProps(), {
			ReskinContainer = ReactModule.createElement(PlayerListContainer, {
				leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
				TopBarConstants = p1.TopBarConstants
			}, {
				PlayerListPanel = ReactModule.createElement(PlayerListPanel, {
					isSmallTouchDevice = p1.isSmallTouchDevice,
					title = p1.leaderboardTitle
				})
			})
		}),
		ContextMenu = ReactModule.createElement(PlayerContextualMenuView, { isSmallTouchDevice = p1.isSmallTouchDevice })
	})
end

local function createReskinElement(p1)
	-- upvalues: ReactModule (copy), ReskinElement (copy)
	return ReactModule.createElement(ReskinElement, p1)
end

function Module:_setupReskin()
	-- upvalues: CorePackages (copy), RobloxGui (copy), Parent (copy), UserInputService (copy), GuiService (copy), UtilityModule (copy), IsReskinConsoleMobileRouteFunction (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), FStringPlayerListOverrideTypeModule (copy), PlayerContextualMenuStore (copy), PlayerListVisibilityStore (copy), FFlagPlatformLeaderboardPersistStoreOnRemount (copy), PlatformLeaderboardsClientModule (copy), FFlagPlayerListPersistVisibilityModule (copy), SignalsModule (copy), Constants1 (copy), UserGameSettings (copy), LeaderboardScrim (copy), PlayerListContainer (copy), LeaderboardStoreInstanceManager (copy), PlayerListPanel (copy), PlayerContextualMenuView (copy), Players (copy), PlayerRelationshipStore (copy), MakePlayerInfoRequestsModule (copy), PlayerIconInfoStore (copy), BlockingUtilityModule (copy), FFlagBadgeVisibilitySettingEnabled (copy), RobloxReplicatedStorage (copy), CoreGui (copy), FFlagPlayerListContrastingTeamText (copy), ReactModule (copy), ReskinElement (copy), StarterGui (copy), FFlagEnableMobilePlayerListOnGamepad (copy), ContextActionService (copy), FFlagTopBarSignalizeSetCores (copy), InExperienceTopBarModule (copy), isTouchOrGamepadInput (copy), isSmallTouchScreen (copy), isLargeConsoleLayout (copy), isUnderTestEZ (copy)
	local ReactModule1 = require(CorePackages.Packages.React)
	local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
	local ConstantsModule = require(RobloxGui.Modules.TopBar.Constants)
	local FoundationModule = require(CorePackages.Packages.Foundation)
	local FoundationProvider = FoundationModule.FoundationProvider
	local ColorMode = FoundationModule.Enums.ColorMode
	local Device = FoundationModule.Enums.Device
	local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
	local ContextMenuControllerModule = require(Parent.ContextMenuController)
	
	local function translate(p1, p2)
		-- upvalues: RobloxTranslatorModule (copy)
		local Success, Result = pcall(function()
			-- upvalues: RobloxTranslatorModule (upval), p1 (copy)
			return RobloxTranslatorModule:FormatByKey(p1)
		end)
		
		return if Success and Result and Result ~= "" then Result else p2
	end
	
	local Str = "InGame.PlayerList.Leaderboard"
	local Success, Result = pcall(function()
		-- upvalues: RobloxTranslatorModule (copy), Str (copy)
		return RobloxTranslatorModule:FormatByKey(Str)
	end)
	local Result1 = if Success and Result and Result ~= "" then Result else "Leaderboard"
	local PreferredInput = UserInputService.PreferredInput
	local IsSmallTouchScreen = isSmallTouchScreen(PreferredInput)
	local IsLargeConsoleLayout = isLargeConsoleLayout(PreferredInput)
	local Console = if IsLargeConsoleLayout then Device.Console else Device.Unknown
	
	local function restoreVisibilityOnDismiss()
		-- upvalues: PlayerContextualMenuStore (upval), PlayerListVisibilityStore (upval)
		if not PlayerContextualMenuStore.takeSuppressNextDismissRestore() then
			PlayerListVisibilityStore.setVisible(true)
		end
	end
	
	if IsSmallTouchScreen then
		PlayerContextualMenuStore.setOnDismiss(restoreVisibilityOnDismiss)
	end
	PlayerContextualMenuStore.setContextMenuOpener(function(p1, AnchorPosition, p2, p3)
		-- upvalues: ContextMenuControllerModule (copy), PlayerContextualMenuStore (upval), IsSmallTouchScreen (ref)
		task.spawn(function()
			-- upvalues: ContextMenuControllerModule (upval), p1 (copy), PlayerContextualMenuStore (upval), IsSmallTouchScreen (upval), p3 (copy), AnchorPosition (copy), p2 (copy)
			local MenuData = ContextMenuControllerModule.buildMenuData(p1, PlayerContextualMenuStore.closeContextMenu, IsSmallTouchScreen, p3)
			
			if p1.Parent ~= nil then
				MenuData.anchorPosition = AnchorPosition
				PlayerContextualMenuStore.setMenuDataIfCurrent(MenuData, p2)
			end
		end)
	end)
	local PlayerListInitialVisibleStateModule = require(Parent.PlayerListInitialVisibleState)
	PlayerListVisibilityStore.reset()
	
	if FFlagPlatformLeaderboardPersistStoreOnRemount then
		PlatformLeaderboardsClientModule.reset()
	end
	local function setStorePersistVisibility() --[[ Line: 444 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibilityModule (upval), IsSmallTouchScreen (ref)
		PlayerListVisibilityStore.setShouldPersistVisibility(FFlagPlayerListPersistVisibilityModule and not IsSmallTouchScreen)
	end
	
	setStorePersistVisibility()
	PlayerListVisibilityStore.setVisible(PlayerListInitialVisibleStateModule())
	self.SetVisibleChangedEvent = Instance.new("BindableEvent")
	self.VisibilityChangedEvent = Instance.new("BindableEvent")
	
	local function setupVisibilityEffect()
		-- upvalues: self (copy), SignalsModule (upval), PlayerListVisibilityStore (upval)
		local Flag = false
		self._reskinSetVisibleEffect = SignalsModule.createEffect(function(p1)
			-- upvalues: PlayerListVisibilityStore (upval), Flag (ref), self (upval)
			local Visible = PlayerListVisibilityStore.getVisible(p1)
			
			if Flag then
				self.SetVisibleChangedEvent:Fire(Visible)
			else
				Flag = true
			end
		end)
		local Flag1 = false
		self._reskinVisibilityEffect = SignalsModule.createEffect(function(p1)
			-- upvalues: PlayerListVisibilityStore (upval), Flag1 (ref), self (upval)
			local EffectiveVisible = PlayerListVisibilityStore.getEffectiveVisible(p1)
			
			if Flag1 then
				self.VisibilityChangedEvent:Fire(EffectiveVisible)
			else
				Flag1 = true
			end
		end)
	end
	
	local TopBarHeight = ConstantsModule.TopBarHeight
	
	local function computeMobileTopInset(): number --[[ Line: 480 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Constants1 (upval), ConstantsModule (copy)
		local MobileEdgeGap: number = Constants1.MOBILE_EDGE_GAP
		
		return (math.max(MobileEdgeGap, ConstantsModule.ApplyDisplayScale(MobileEdgeGap)))
	end
	
	local function computeMobilePosition(): UDim2
		-- upvalues: TopBarHeight (copy), Constants1 (upval), ConstantsModule (copy), computeMobileTopInset (copy)
		return UDim2.new(0.5, 0, 0, TopBarHeight + computeMobileTopInset())
	end
	
	local Binding, Binding2 = ReactModule1.createBinding(computeMobilePosition())
	
	local function resolveContainerProps()
		-- upvalues: IsSmallTouchScreen (ref), Binding (copy), ConstantsModule (copy), TopBarHeight (copy)
		if IsSmallTouchScreen then
			return {
				tag = "auto-xy",
				AnchorPoint = Vector2.new(0.5, 0),
				Position = Binding,
				Size = UDim2.fromOffset(0, 0)
			}
		else
			local Largest = math.max(4, ConstantsModule.ApplyDisplayScale(4))
			
			return {
				tag = "auto-xy",
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -Largest, 0, Largest + TopBarHeight),
				Size = UDim2.fromOffset(0, 0)
			}
		end
	end
	
	local function buildReskinElement()
		-- upvalues: ReactModule1 (copy), FoundationProvider (copy), ColorMode (copy), Console (ref), UserGameSettings (upval), LeaderboardScrim (upval), IsSmallTouchScreen (ref), FoundationModule (copy), resolveContainerProps (copy), PlayerListContainer (upval), LeaderboardStoreInstanceManager (upval), ConstantsModule (copy), PlayerListPanel (upval), Result1 (copy), PlayerContextualMenuView (upval)
		return ReactModule1.createElement(FoundationProvider, {
			colorMode = ColorMode.Dark,
			device = Console,
			preferences = {
				preferredTransparency = UserGameSettings.PreferredTransparency
			}
		}, {
			Scrim = ReactModule1.createElement(LeaderboardScrim, { isSmallTouchDevice = IsSmallTouchScreen }),
			Container = ReactModule1.createElement(FoundationModule.View, resolveContainerProps(), {
				ReskinContainer = ReactModule1.createElement(PlayerListContainer, {
					leaderboardStore = LeaderboardStoreInstanceManager.getLeaderboardStoreInstance,
					TopBarConstants = ConstantsModule
				}, {
					PlayerListPanel = ReactModule1.createElement(PlayerListPanel, { isSmallTouchDevice = IsSmallTouchScreen, title = Result1 })
				})
			}),
			ContextMenu = ReactModule1.createElement(PlayerContextualMenuView, { isSmallTouchDevice = IsSmallTouchScreen })
		})
	end
	
	local function setupPlayerInfoRequests()
		-- upvalues: Players (upval), PlayerRelationshipStore (upval), MakePlayerInfoRequestsModule (upval), self (copy), PlayerIconInfoStore (upval), PlayerContextualMenuStore (upval), BlockingUtilityModule (upval), FFlagBadgeVisibilitySettingEnabled (upval), RobloxReplicatedStorage (upval)
		local Methods = {
			getState = function()
				-- upvalues: Players (upval)
				return { players = Players:GetPlayers() }
			end,
			dispatch = function(_, p1)
				-- upvalues: PlayerRelationshipStore (upval)
				if type(p1) ~= "table" then return end
				if p1.type == "SetPlayerIsBlocked" and p1.userId then
					PlayerRelationshipStore.patchPlayerRelationship(p1.userId, { isBlocked = p1.isBlocked })
					
					return
				end
				if p1.type == "SetPlayerFriendStatus" and p1.userId then
					PlayerRelationshipStore.patchPlayerRelationship(p1.userId, { friendStatus = p1.friendStatus })
				end
			end
		}
		
		local function request(Player) --[[ Line: 562 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: MakePlayerInfoRequestsModule (upval), Methods (copy)
			MakePlayerInfoRequestsModule(Player)(Methods)
		end
		
		for _, Player in ipairs(Players:GetPlayers()) do
			request(Player)
		end
		self._reskinPlayerAddedConn = Players.PlayerAdded:Connect(request)
		self._reskinPlayerRemovingConn = Players.PlayerRemoving:Connect(function(Player: Player)
			-- upvalues: PlayerIconInfoStore (upval), PlayerRelationshipStore (upval)
			PlayerIconInfoStore.removePlayer(Player.UserId)
			PlayerRelationshipStore.removePlayer(Player.UserId)
		end)
		
		local function refreshOpenMenuForPlayer(Player, FriendStatus) --[[ Line: 573 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: PlayerContextualMenuStore (upval)
			local MenuData = PlayerContextualMenuStore.getMenuData(false)
			
			if MenuData ~= nil and MenuData.player == Player then
				PlayerContextualMenuStore.openContextMenu(Player, MenuData.anchorPosition, FriendStatus)
			end
		end
		
		self._reskinBlockedStatusConn = BlockingUtilityModule:GetBlockedStatusChangedEvent():Connect(function(p1, IsBlocked)
			-- upvalues: PlayerRelationshipStore (upval)
			local Number: number? = tonumber(p1)
			
			if Number then
				PlayerRelationshipStore.patchPlayerRelationship(Number, { isBlocked = IsBlocked })
			end
		end)
		self._reskinFriendStatusConn = Players.LocalPlayer.FriendStatusChanged:Connect(function(Player, FriendStatus)
			-- upvalues: PlayerRelationshipStore (upval), PlayerContextualMenuStore (upval), refreshOpenMenuForPlayer (copy)
			PlayerRelationshipStore.patchPlayerRelationship(Player.UserId, { friendStatus = FriendStatus })
			refreshOpenMenuForPlayer(Player, FriendStatus)
		end)
		
		if FFlagBadgeVisibilitySettingEnabled then
			task.spawn(function()
				-- upvalues: RobloxReplicatedStorage (upval), self (upval), Players (upval), MakePlayerInfoRequestsModule (upval), Methods (copy), request (copy)
				self._reskinProfileSettingsConn = RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", math.huge).OnClientEvent:Connect(function(p1)
					-- upvalues: Players (upval), MakePlayerInfoRequestsModule (upval), Methods (upval), request (upval)
					local Player = Players:GetPlayerByUserId((tonumber(p1)))
					
					if Player then
						request(Player)
					end
				end)
			end)
		end
	end
	
	local function teardownPlayerInfoRequests()
		-- upvalues: self (copy), PlayerRelationshipStore (upval)
		if self._reskinPlayerAddedConn then
			self._reskinPlayerAddedConn:Disconnect()
			self._reskinPlayerAddedConn = nil
		end
		if self._reskinPlayerRemovingConn then
			self._reskinPlayerRemovingConn:Disconnect()
			self._reskinPlayerRemovingConn = nil
		end
		if self._reskinBlockedStatusConn then
			self._reskinBlockedStatusConn:Disconnect()
			self._reskinBlockedStatusConn = nil
		end
		if self._reskinFriendStatusConn then
			self._reskinFriendStatusConn:Disconnect()
			self._reskinFriendStatusConn = nil
		end
		if self._reskinProfileSettingsConn then
			self._reskinProfileSettingsConn:Disconnect()
			self._reskinProfileSettingsConn = nil
		end
		PlayerRelationshipStore.cleanUp()
	end
	
	local function mountReskin()
		-- upvalues: PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibilityModule (upval), IsSmallTouchScreen (ref), CoreGui (upval), ReactRobloxModule (copy), FFlagPlayerListContrastingTeamText (upval), Console (ref), Result1 (copy), ConstantsModule (copy), resolveContainerProps (copy), ReactModule (upval), ReskinElement (upval), buildReskinElement (copy), self (copy), Binding2 (copy), computeMobilePosition (copy), setupPlayerInfoRequests (copy), setStorePersistVisibility (copy), isUnderTestEZ (upval)
		setStorePersistVisibility()
		local PlayerListReskin = Instance.new("ScreenGui")
		PlayerListReskin.Name = "PlayerListReskin"
		PlayerListReskin.AutoLocalize = false
		PlayerListReskin.IgnoreGuiInset = true
		local IsUnderTestEZ: boolean = isUnderTestEZ()
		PlayerListReskin.DisplayOrder = if IsUnderTestEZ then -1 else 1
		PlayerListReskin.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		PlayerListReskin.Parent = CoreGui
		local Root = ReactRobloxModule.createRoot(PlayerListReskin)
		Root:render(if FFlagPlayerListContrastingTeamText then ReactModule.createElement(ReskinElement, {
			isSmallTouchDevice = IsSmallTouchScreen,
			foundationDevice = Console,
			leaderboardTitle = Result1,
			TopBarConstants = ConstantsModule,
			resolveContainerProps = resolveContainerProps
		}) else buildReskinElement())
		self._reskinRoot = Root
		self._reskinScreenGui = PlayerListReskin
		
		if IsSmallTouchScreen then
			local function connectViewport(CurrentCamera)
				-- upvalues: self (upval), Binding2 (upval), computeMobilePosition (upval)
				if self._reskinViewportConn then
					self._reskinViewportConn:Disconnect()
					self._reskinViewportConn = nil
				end
				if CurrentCamera then
					self._reskinViewportConn = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
						-- upvalues: Binding2 (upval), computeMobilePosition (upval)
						Binding2(computeMobilePosition())
					end)
					Binding2(computeMobilePosition())
				end
			end
			
			self._reskinCameraConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
				-- upvalues: connectViewport (copy)
				connectViewport(workspace.CurrentCamera)
			end)
			connectViewport(workspace.CurrentCamera)
		end
		setupPlayerInfoRequests()
	end
	
	local function unmountReskin()
		-- upvalues: PlayerListVisibilityStore (upval), teardownPlayerInfoRequests (copy), self (copy)
		PlayerListVisibilityStore.setShouldPersistVisibility(false)
		teardownPlayerInfoRequests()
		
		if self._reskinCameraConn then
			self._reskinCameraConn:Disconnect()
			self._reskinCameraConn = nil
		end
		if self._reskinViewportConn then
			self._reskinViewportConn:Disconnect()
			self._reskinViewportConn = nil
		end
		if self._reskinRoot then
			self._reskinRoot:unmount()
			self._reskinRoot = nil
		end
		if self._reskinScreenGui then
			self._reskinScreenGui:Destroy()
			self._reskinScreenGui = nil
		end
		if self._reskinVisibilityEffect then
			self._reskinVisibilityEffect()
			self._reskinVisibilityEffect = nil
		end
		if self._reskinSetVisibleEffect then
			self._reskinSetVisibleEffect()
			self._reskinSetVisibleEffect = nil
		end
	end
	
	self.topBarEnabled = true
	self.coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
	self._reskin = {
		mountReskin = mountReskin,
		unmountReskin = unmountReskin,
		setupVisibilityEffect = setupVisibilityEffect
	}
	
	if self.coreGuiEnabled then
		LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
		setupVisibilityEffect()
		mountReskin()
		self.mounted = true
	else
		self.mounted = false
	end
	if FFlagEnableMobilePlayerListOnGamepad then
		local function onPreferredInputChanged(PreferredInput)
			-- upvalues: GuiService (upval), UtilityModule (upval), IsReskinConsoleMobileRouteFunction (upval), FFlagLuaSupportMicroGamepadPreferredInput (upval), FStringPlayerListOverrideTypeModule (upval), IsSmallTouchScreen (ref), PlayerContextualMenuStore (upval), Console (ref), Device (copy), restoreVisibilityOnDismiss (copy), self (copy), unmountReskin (copy), setupVisibilityEffect (copy), mountReskin (copy), PlayerListVisibilityStore (upval), FFlagPlayerListPersistVisibilityModule (upval), PlayerListInitialVisibleStateModule (copy), setStorePersistVisibility (copy), isTouchOrGamepadInput (upval), isLargeConsoleLayout (upval)
			local IsViewportDisplaySizeMatch = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
			local IsSmallTouchScreen1 = UtilityModule:IsSmallTouchScreen() or (isLargeConsoleLayout(PreferredInput) or (IsViewportDisplaySizeMatch and isTouchOrGamepadInput(PreferredInput) or FStringPlayerListOverrideTypeModule == "mobile"))
			
			if IsSmallTouchScreen1 == IsSmallTouchScreen then return end
			if PlayerContextualMenuStore.getMenuData(false) ~= nil then
				PlayerContextualMenuStore.closeContextMenu()
			end
			IsSmallTouchScreen = IsSmallTouchScreen1
			local IsLargeConsoleLayout = isLargeConsoleLayout(PreferredInput)
			Console = if IsLargeConsoleLayout then Device.Console else Device.Unknown
			PlayerContextualMenuStore.setOnDismiss(if IsSmallTouchScreen then restoreVisibilityOnDismiss else nil)
			
			if self.mounted then
				unmountReskin()
				setupVisibilityEffect()
				mountReskin()
			end
			setStorePersistVisibility()
			local PlayerListInitialVisibleStateModuleResult = PlayerListInitialVisibleStateModule(PreferredInput)
			PlayerListVisibilityStore.setVisible(PlayerListInitialVisibleStateModuleResult)
			PlayerListVisibilityStore.setTempHideSnapshot(PlayerListInitialVisibleStateModuleResult)
		end
		
		self._onPreferredInputChanged = onPreferredInputChanged
		self._reskinPreferredInputConn = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
			-- upvalues: onPreferredInputChanged (copy), UserInputService (upval)
			onPreferredInputChanged(UserInputService.PreferredInput)
		end)
	end
	self._reskinCoreGuiConn = StarterGui.CoreGuiChangedSignal:Connect(function(CoreGuiType, CoreGuiEnabled)
		-- upvalues: self (copy)
		if CoreGuiType == Enum.CoreGuiType.All or CoreGuiType == Enum.CoreGuiType.PlayerList then
			self.coreGuiEnabled = CoreGuiEnabled
			self:SetTopBarEnabled(self.topBarEnabled)
		end
	end)
	ContextActionService:BindCoreAction("RbxPlayerListToggle", function(_, UserInputState, _)
		-- upvalues: self (copy), IsSmallTouchScreen (ref), GuiService (upval)
		if not self.mounted then
			return Enum.ContextActionResult.Pass
		elseif IsSmallTouchScreen then
			return Enum.ContextActionResult.Pass
		elseif GuiService.MenuIsOpen then
			return Enum.ContextActionResult.Pass
		elseif UserInputState == Enum.UserInputState.Begin then
			self:SetVisibility(not self:GetVisibility())
			
			return Enum.ContextActionResult.Sink
		else
			return Enum.ContextActionResult.Pass
		end
	end, false, Enum.KeyCode.Tab)
	
	if FFlagTopBarSignalizeSetCores then
		self._reskinTopBarEffect = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceTopBarModule (upval), self (copy)
			local GetTopBarStoreFunction = InExperienceTopBarModule.Stores.GetTopBarStore
			
			if GetTopBarStoreFunction then
				self:SetTopBarEnabled(GetTopBarStoreFunction(p1).getTopBarCoreGuiEnabled(p1))
			end
		end)
	end
	return self
end

function Module:GetVisibility()
	-- upvalues: FFlagPlayerListReskin (copy), PlayerListVisibilityStore (copy)
	if FFlagPlayerListReskin then
		return PlayerListVisibilityStore.getEffectiveVisible(false)
	else
		return self.store:getState().displayOptions.isVisible
	end
end

function Module:GetVisibilityChangedEvent()
	return self.VisibilityChangedEvent
end

function Module:GetSetVisible()
	-- upvalues: FFlagPlayerListReskin (copy), PlayerListVisibilityStore (copy)
	if FFlagPlayerListReskin then
		return PlayerListVisibilityStore.getVisible(false)
	else
		return self.store:getState().displayOptions.setVisible
	end
end

function Module:GetSetVisibleChangedEvent()
	return self.SetVisibleChangedEvent
end

function Module:SetVisibility(p1)
	-- upvalues: FFlagPlayerListReskin (copy), PlayerContextualMenuStore (copy), PlayerListVisibilityStore (copy), SetPlayerListVisibilityModule (copy)
	if not FFlagPlayerListReskin then
		self.store:dispatch(SetPlayerListVisibilityModule(p1))
		
		return
	end
	if not p1 then
		PlayerContextualMenuStore.closeContextMenu()
	end
	PlayerListVisibilityStore.setVisible(p1)
end

function Module:HideTemp(p1, Enabled)
	-- upvalues: FFlagPlayerListReskin (copy), PlayerContextualMenuStore (copy), PlayerListVisibilityStore (copy), SetTempHideKeyModule (copy)
	if FFlagPlayerListReskin then
		if Enabled and PlayerContextualMenuStore.getMenuData(false) ~= nil then
			PlayerContextualMenuStore.closeContextMenu()
		end
		PlayerListVisibilityStore.setTempHide(p1, Enabled)
	else
		if Enabled == false then
			Enabled = nil
		end
		self.store:dispatch(SetTempHideKeyModule(p1, Enabled))
	end
end

function Module:SetTopBarEnabled(TopBarEnabled)
	-- upvalues: FFlagPlayerListReskin (copy), LeaderboardStoreInstanceManager (copy)
	if not FFlagPlayerListReskin then
		self.topBarEnabled = TopBarEnabled
		self:_updateMounted()
		
		return
	end
	self.topBarEnabled = TopBarEnabled
	local TopBarEnabled1 = self.coreGuiEnabled and TopBarEnabled
	
	if TopBarEnabled1 and not self.mounted then
		LeaderboardStoreInstanceManager.createLeaderboardStoreInstance()
		self._reskin.setupVisibilityEffect()
		self._reskin.mountReskin()
		self.mounted = true
		
		return
	end
	if not TopBarEnabled1 and self.mounted then
		self._reskin.unmountReskin()
		LeaderboardStoreInstanceManager.cleanUpInstance()
		self.mounted = false
	end
end

function Module:SetMinimized(p1)
	-- upvalues: FFlagPlayerListReskin (copy), SetMinimizedModule (copy)
	if not FFlagPlayerListReskin then
		self.store:dispatch(SetMinimizedModule(p1))
	end
end

return Module