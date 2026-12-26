-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.2ms ]]

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local AppCommonLibModule = require(CorePackages.Workspace.Packages.AppCommonLib)
local ResponsiveModule = require(CorePackages.Workspace.Packages.Responsive)
local InputModeStore = ResponsiveModule.GetInputModeStore(false)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppUserLayers = require(CorePackages.Workspace.Packages.ExperimentLayers).AppUserLayers
local SignalsModule = require(CorePackages.Packages.Signals)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagShowUnibarOnVirtualCursor = SharedFlagsModule.FFlagShowUnibarOnVirtualCursor
local FFlagConsoleChatUseChromeFocusUtils = SharedFlagsModule.FFlagConsoleChatUseChromeFocusUtils
local FFlagExperienceMenuGamepadExposureEnabled = SharedFlagsModule.FFlagExperienceMenuGamepadExposureEnabled
local PTFBackButtonAlwaysAsButtonBEngineFeature = game:GetEngineFeature("PTFBackButtonAlwaysAsButtonB")
local Parent = script.Parent.Parent.Parent
local TopBar = Parent.TopBar
local FFlagAddTopBarScrimModule = require(TopBar.Flags.FFlagAddTopBarScrim)
local FFlagUseObservableDefaultForChromeFocusedModule = require(TopBar.Flags.FFlagUseObservableDefaultForChromeFocused)
local VRFlatPresentationModeAvailableEngineFeature = require(Parent.Flags.FFlagVRFlatPresentationCoreScripts) and game:GetEngineFeature("VRFlatPresentationModeAvailable")
local VRService = if VRFlatPresentationModeAvailableEngineFeature then game:GetService("VRService") else nil
local IsFlatVRPresentationModule = require(TopBar.IsFlatVRPresentation)
local IsSpatialFunction = AppCommonLibModule.isSpatial
local LogGamepadOpenExperienceControlsMenuFunction = require(TopBar:WaitForChild("Telemetry")).LogGamepadOpenExperienceControlsMenu
local Chrome = Parent.Chrome
local EnabledResult = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local ServiceModule = if EnabledResult then require(Chrome.Service) else nil
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local ObservableValue = if FFlagUseObservableDefaultForChromeFocusedModule or EnabledResult and FFlagEnableConsoleExpControls then ChromeUtilsModule.ObservableValue else nil
local ConstantsModule = if EnabledResult then require(Chrome.ChromeShared.Unibar.Constants) else nil
local ToastNotificationConstants = require(CorePackages.Workspace.Packages.ToastNotification).ToastNotificationConstants
local ConstantsModule1 = require(script.Parent.Parent.Constants)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local PlayerListManagerModule = require(Parent.PlayerList.PlayerListManager)
local MenuIconSelectedSignal = FocusUtils.MenuIconSelectedSignal
local CoreGuiCommonModule = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagEnableUISelector = CoreGuiCommonModule.Flags.FFlagEnableUISelector
local GetUiSelectorSignalStore = if FFlagEnableUISelector then CoreGuiCommonModule.Stores.GetUiSelectorSignalStore else nil
local FocusNavigationStore = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetFocusNavigationStore(false)
local IsSideSheetEnabledModule = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local GetSideSheetVisibilityFunction = require(CorePackages.Workspace.Packages.InExperienceSideSheet).getSideSheetVisibility
local ToastNotification = nil
local ToastNotificationWrapper = nil
local Toast = nil
task.spawn(function()
	-- upvalues: ToastNotification (ref), CoreGui (copy), ToastNotificationWrapper (ref), Toast (ref)
	ToastNotification = CoreGui:WaitForChild("ToastNotification", 3)
	ToastNotificationWrapper = if ToastNotification == nil then nil else ToastNotification:WaitForChild("ToastNotificationWrapper", 3)
	Toast = if ToastNotificationWrapper == nil then nil else ToastNotificationWrapper:FindFirstChild("Toast", true)
end)

local function createSelectedCoreObject()
	-- upvalues: ObservableValue (copy), GuiService (copy)
	local NewObservableValue = ObservableValue.new(GuiService.SelectedCoreObject)
	GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
		-- upvalues: NewObservableValue (copy), GuiService (upval)
		NewObservableValue:set(GuiService.SelectedCoreObject)
	end)
	
	return NewObservableValue
end

local function isInputGamepad(p1): boolean
	-- upvalues: ConstantsModule1 (copy)
	for _, GamepadInputType in ConstantsModule1.GamepadInputTypes do
		if p1 == GamepadInputType then
			return true
		end
	end
	return false
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: GuiService (copy), ServiceModule (copy), FFlagUseObservableDefaultForChromeFocusedModule (copy), ObservableValue (copy), EnabledResult (copy), FFlagEnableConsoleExpControls (copy), UserInputService (copy), ConstantsModule1 (copy), SettingsShowSignal (copy), PlayerListManagerModule (copy), IsSpatialFunction (copy), FFlagEnableUISelector (copy), GetUiSelectorSignalStore (copy), FFlagShowUnibarOnVirtualCursor (copy), GamepadService (copy), IsFlatVRPresentationModule (copy), VRService (copy), MenuIconSelectedSignal (copy), FFlagAddTopBarScrimModule (copy), SignalsModule (copy), Module (copy)
	local Data = {
		_loggedExperienceMenuGamepadExposure = false,
		_devSetCoreGuiNavEnabled = GuiService.CoreGuiNavigationEnabled,
		_chromeFocused = if ServiceModule then ServiceModule:inFocusNav() elseif FFlagUseObservableDefaultForChromeFocusedModule then ObservableValue.new(false) else false,
		_lastMenuButtonPress = 0,
		_dismissFocusConnections = {}
	}
	local NewResult = nil
	
	if EnabledResult and FFlagEnableConsoleExpControls then
		NewResult = ObservableValue.new(GuiService.SelectedCoreObject)
		GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
			-- upvalues: NewResult (copy), GuiService (upval)
			NewResult:set(GuiService.SelectedCoreObject)
		end)
	else
		NewResult = nil
	end
	Data._selectedCoreObject = NewResult
	Data._connections = {}
	
	if EnabledResult and FFlagEnableConsoleExpControls then
		local NewFunction = ObservableValue.new
		local LastInputType = UserInputService:GetLastInputType()
		local Flag = false
		
		for _, GamepadInputType in ConstantsModule1.GamepadInputTypes do
			if LastInputType == GamepadInputType then
				Flag = true
				break
			end
		end
		Data._gamepadActive = NewFunction(Flag)
		Data._tiltMenuOpen = ObservableValue.new(false)
		Data._playerListModalOpen = ObservableValue.new(false)
		Data._showTopBar = ObservableValue.new(true)
		UserInputService.LastInputTypeChanged:Connect(function(LastInputType)
			-- upvalues: Data (copy), ConstantsModule1 (upval)
			local GamepadActive = Data._gamepadActive
			local Flag = false
			
			for _, GamepadInputType in ConstantsModule1.GamepadInputTypes do
				if LastInputType == GamepadInputType then
					Flag = true
					break
				end
			end
			GamepadActive:set(Flag)
		end)
		SettingsShowSignal:connect(function(p2)
			-- upvalues: Data (copy)
			Data._tiltMenuOpen:set(p2)
		end)
		PlayerListManagerModule:GetVisibilityChangedEvent().Event:Connect(function()
			-- upvalues: PlayerListManagerModule (upval), Data (copy)
			Data._playerListModalOpen:set(PlayerListManagerModule:GetIsModal() and PlayerListManagerModule:GetVisibility())
		end)
		
		if not IsSpatialFunction() then
			local function Callback()
				-- upvalues: Data (copy), FFlagEnableUISelector (upval), GetUiSelectorSignalStore (upval), UserInputService (upval), FFlagShowUnibarOnVirtualCursor (upval), GamepadService (upval), IsFlatVRPresentationModule (upval), VRService (upval), GuiService (upval)
				local Inverted = not Data._gamepadActive:get() or (Data._chromeFocused:get() or ((if Data._selectedCoreObject:get() == nil then UserInputService.TouchEnabled else not FFlagEnableUISelector or (not GetUiSelectorSignalStore(false).getVisibility() or UserInputService.TouchEnabled)) or (Data._tiltMenuOpen:get() or (Data._playerListModalOpen:get() or (FFlagShowUnibarOnVirtualCursor and GamepadService.GamepadCursorEnabled or (GamepadService.GamepadCursorEnabled or IsFlatVRPresentationModule(VRService)))))))
				Data._showTopBar:set(Inverted)
				
				if Inverted then
					GuiService.CoreGuiNavigationEnabled = true
				else
					GuiService.CoreGuiNavigationEnabled = Data._devSetCoreGuiNavEnabled
				end
			end
			
			Data._selectedCoreObject:connect(Callback)
			Data._chromeFocused:connect(Callback)
			Data._tiltMenuOpen:connect(Callback)
			GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(Callback)
			
			if VRService then
				VRService:GetPropertyChangedSignal("VRSessionActive"):Connect(Callback)
				VRService:GetPropertyChangedSignal("VREnabled"):Connect(Callback)
			end
			Data._gamepadActive:connect(Callback, true)
		end
	end
	if FFlagEnableConsoleExpControls then
		GuiService:GetPropertyChangedSignal("CoreGuiNavigationEnabled"):Connect(function()
			-- upvalues: Data (copy), GuiService (upval)
			Data._devSetCoreGuiNavEnabled = GuiService.CoreGuiNavigationEnabled
		end)
	end
	function Data._isTopBarFocused()
		-- upvalues: GamepadService (upval), Data (copy), MenuIconSelectedSignal (upval)
		return not GamepadService.GamepadCursorEnabled and (Data._chromeFocused:get() or MenuIconSelectedSignal:get())
	end
	
	if FFlagAddTopBarScrimModule then
		local Signal, Signal2 = SignalsModule.createSignal((Data._isTopBarFocused()))
		Data._topBarFocused = Signal
		Data._setTopBarFocused = Signal2
	end
	return (setmetatable(Data, Module))
end

function Module:connectToTopbar()
	-- upvalues: EnabledResult (copy), FFlagEnableConsoleExpControls (copy), ContextActionService (copy), PTFBackButtonAlwaysAsButtonBEngineFeature (copy), GuiService (copy), FFlagAddTopBarScrimModule (copy), ServiceModule (copy), ConstantsModule (copy), MenuIconSelectedSignal (copy)
	if EnabledResult then
		if FFlagEnableConsoleExpControls then
			self:disconnectFromTopbar()
		end
		ContextActionService:BindCoreAction("FocusGamepadToTopbar", self:_bindSelf(self._toggleTopbar), false, Enum.KeyCode.ButtonStart)
		
		if PTFBackButtonAlwaysAsButtonBEngineFeature then
			ContextActionService:BindCoreAction("ToggleUISelector", self:_bindSelf(self._toggleUiSelector), false, Enum.KeyCode.ButtonB)
		end
		local function v59()
			-- upvalues: self (copy), GuiService (upval), FFlagAddTopBarScrimModule (upval), ServiceModule (upval), ConstantsModule (upval)
			local IsTopBarFocused = self:_isTopBarFocused()
			GuiService:SetMenuIsOpen(IsTopBarFocused, "TopbarMenu")
			
			if FFlagAddTopBarScrimModule then
				self._setTopBarFocused(IsTopBarFocused)
			end
			if IsTopBarFocused then
				ServiceModule:setShortcutBar(ConstantsModule.UNIBAR_SHORTCUTBAR_ID)
				self:_addDismissFocusConnections()
			else
				self:_removeDismissFocusConnections()
			end
		end
		
		table.insert(self._connections, self._chromeFocused:connect(v59))
		table.insert(self._connections, MenuIconSelectedSignal:connect(v59))
	end
end

function Module:disconnectFromTopbar()
	-- upvalues: ContextActionService (copy), PTFBackButtonAlwaysAsButtonBEngineFeature (copy)
	for _, Connection in self._connections do
		Connection:disconnect()
	end
	self._connections = {}
	self:_removeDismissFocusConnections()
	ContextActionService:UnbindCoreAction("FocusGamepadToTopbar")
	
	if PTFBackButtonAlwaysAsButtonBEngineFeature then
		ContextActionService:UnbindCoreAction("ToggleUISelector")
	end
end

function Module:getSelectedCoreObject()
	return self._selectedCoreObject
end

function Module:getShowTopBar()
	return self._showTopBar
end

function Module:getGamepadActive()
	return self._gamepadActive
end

function Module:topBarFocused(p2)
	-- upvalues: FFlagAddTopBarScrimModule (copy)
	if not FFlagAddTopBarScrimModule then return end
	return self._topBarFocused(p2)
end

function Module:_addDismissFocusConnections()
	-- upvalues: UserInputService (copy), InputModeStore (copy), ResponsiveModule (copy)
	self._dismissFocusConnections = {
		(UserInputService.InputEnded:Connect(function(Input, GameProcessed)
			-- upvalues: InputModeStore (upval), ResponsiveModule (upval), self (copy)
			local LastInputType = InputModeStore.getLastInputType(false)
			local IsLastInputTypeMatch = LastInputType == ResponsiveModule.Input.Touch
			
			if LastInputType == ResponsiveModule.Input.Pointer and Input.UserInputType ~= Enum.UserInputType.Keyboard or IsLastInputTypeMatch and not GameProcessed then
				self:_unfocusGamepadFromTopBar()
			end
		end))
	}
end

function Module:_removeDismissFocusConnections()
	for _, DismissFocusConnection in self._dismissFocusConnections do
		DismissFocusConnection:Disconnect()
	end
	self._dismissFocusConnections = {}
end

function Module:_toggleTopbar(p2, UserInputState, p3)
	-- upvalues: EnabledResult (copy), FFlagEnableConsoleExpControls (copy), PTFBackButtonAlwaysAsButtonBEngineFeature (copy), FFlagEnableUISelector (copy), UserInputService (copy), ServiceModule (copy), IsSideSheetEnabledModule (copy), GetSideSheetVisibilityFunction (copy), FocusNavigationStore (copy), LogGamepadOpenExperienceControlsMenuFunction (copy), PlayerListManagerModule (copy)
	if not EnabledResult or self:_focusToastNotification(UserInputState) or (FFlagEnableConsoleExpControls or UserInputState ~= Enum.UserInputState.End) and (not FFlagEnableConsoleExpControls or UserInputState ~= Enum.UserInputState.Begin) then
		return Enum.ContextActionResult.Pass
	end
	if not PTFBackButtonAlwaysAsButtonBEngineFeature and FFlagEnableUISelector and not UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
		return self:_toggleUiSelector(p2, UserInputState, p3)
	end
	if FFlagEnableConsoleExpControls then
		if ServiceModule:integrations().nine_dot == nil then
			return Enum.ContextActionResult.Pass
		end
		if IsSideSheetEnabledModule and GetSideSheetVisibilityFunction() then
			return Enum.ContextActionResult.Pass
		end
		local Inverted = not (self:_isTopBarFocused() or FocusNavigationStore.getChatInputBarFocused(false))
		
		if Inverted then
			self:_focusGamepadToTopBar()
		else
			self:_unfocusGamepadFromTopBar()
		end
		self:_logExperienceMenuGamepadExposure()
		LogGamepadOpenExperienceControlsMenuFunction(Inverted)
	else
		self:_toggleUnibarMenu()
	end
	if PlayerListManagerModule:GetIsModal() and PlayerListManagerModule:GetVisibility() then
		PlayerListManagerModule:SetVisibility(false)
	end
	return Enum.ContextActionResult.Sink
end

function Module:_toggleUiSelector(_, UserInputState, _)
	-- upvalues: FFlagEnableUISelector (copy), EnabledResult (copy), FFlagEnableConsoleExpControls (copy), UserInputService (copy), GamepadService (copy), GuiService (copy), GetUiSelectorSignalStore (copy)
	if FFlagEnableUISelector and EnabledResult and not self:_focusToastNotification(UserInputState) and (not FFlagEnableConsoleExpControls and UserInputState == Enum.UserInputState.End or FFlagEnableConsoleExpControls and UserInputState == Enum.UserInputState.Begin) and not UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
		if GamepadService.GamepadCursorEnabled or GuiService.SelectedObject ~= nil then
			GamepadService:DisableGamepadCursor()
			GuiService.SelectedObject = nil
			
			return Enum.ContextActionResult.Sink
		end
		local UiSelectorSignalStore = GetUiSelectorSignalStore(false)
		
		if UiSelectorSignalStore.getVisibility(false) then
			UiSelectorSignalStore.setVisibility(false)
			
			return Enum.ContextActionResult.Sink
		elseif not self:_isTopBarFocused() then
			UiSelectorSignalStore.setVisibility(true)
			
			return Enum.ContextActionResult.Sink
		end
	end
	return Enum.ContextActionResult.Pass
end

function Module:_toggleUnibarMenu()
	-- upvalues: FFlagEnableConsoleExpControls (copy), ServiceModule (copy), LogGamepadOpenExperienceControlsMenuFunction (copy)
	local GetResult = self._chromeFocused:get()
	
	if GetResult then
		if FFlagEnableConsoleExpControls then
			self:_unfocusGamepadFromTopBar()
		else
			ServiceModule:disableFocusNav()
		end
	elseif FFlagEnableConsoleExpControls then
		self:_focusGamepadToTopBar()
	else
		ServiceModule:enableFocusNav()
	end
	self:_logExperienceMenuGamepadExposure()
	LogGamepadOpenExperienceControlsMenuFunction(GetResult)
end

function Module:_focusGamepadToTopBar()
	-- upvalues: FocusUtils (copy)
	FocusUtils.FocusOnChrome()
end

function Module:_unfocusGamepadFromTopBar()
	-- upvalues: FocusUtils (copy), FFlagConsoleChatUseChromeFocusUtils (copy), FocusNavigationStore (copy), GuiService (copy)
	FocusUtils.FocusOffChrome(function()
		-- upvalues: FFlagConsoleChatUseChromeFocusUtils (upval), FocusNavigationStore (upval), GuiService (upval)
		if FFlagConsoleChatUseChromeFocusUtils and FocusNavigationStore.getChatInputBarFocused(false) then
			FocusNavigationStore.unfocusChatInputBar()
		end
		GuiService.SelectedCoreObject = nil
	end)
end

function Module:_focusToastNotification(UserInputState): boolean
	-- upvalues: Toast (ref), ToastNotificationConstants (copy)
	local function buttonHoldTime(): number --[[ Line: 442 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: self (copy)
		return tick() - self._lastMenuButtonPress
	end
	
	local Visible = Toast ~= nil and Toast.Visible
	
	if UserInputState == Enum.UserInputState.Begin then
		self._lastMenuButtonPress = tick()
		
		return false
	else
		return UserInputState == Enum.UserInputState.End and (Visible and buttonHoldTime() < ToastNotificationConstants.MenuButtonPressHoldTime)
	end
end

function Module:_logExperienceMenuGamepadExposure()
	-- upvalues: FFlagExperienceMenuGamepadExposureEnabled (copy), IXPServiceWrapper (copy), AppUserLayers (copy)
	if FFlagExperienceMenuGamepadExposureEnabled and not self._loggedExperienceMenuGamepadExposure then
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.ExperienceMenuGamepadExposureLayer)
		self._loggedExperienceMenuGamepadExposure = true
	end
end

function Module._bindSelf(p2, Callback)
	return function(...)
		-- upvalues: Callback (copy), p2 (copy)
		return Callback(p2, ...)
	end
end

return if FFlagEnableConsoleExpControls then Module.new() else Module