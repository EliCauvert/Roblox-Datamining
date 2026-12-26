-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local UserInputService = game:GetService("UserInputService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local SignalsModule = require(Parent.Signals)
local ResponsiveModule = require(Parent.Responsive)
local GetInputModeStoreFunction = ResponsiveModule.GetInputModeStore
local Input = ResponsiveModule.Input
local IconName = require(Parent.Foundation).Enums.IconName
local EnumsModule = require(InExperienceSideSheet.Common.Enums)
local ConstantsModule = require(InExperienceSideSheet.Common.Constants)
local _ = require(InExperienceSideSheet.Common.Types)
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagPioneerLeaveLogsOut = SharedFlagsModule.FFlagPioneerLeaveLogsOut
local FFlagShowSwitchServerButton = SharedFlagsModule.FFlagShowSwitchServerButton
local GetPioneerLeaveCopyModule = require(InExperienceSideSheet.Common.getPioneerLeaveCopy)
local GetSwitchServerStoreFunction = require(Parent.SwitchServer).GetSwitchServerStore
local GetActionBindingsStoreModule = require(InExperienceSideSheet.Stores.GetActionBindingsStore)
local FlagsModule = require(InExperienceSideSheet.Flags)
local FFlagPioneerLogoutButtonLabel = FlagsModule.FFlagPioneerLogoutButtonLabel
local FFlagPioneerSwitchServerNextToRespawn = FlagsModule.FFlagPioneerSwitchServerNextToRespawn
local FFlagSideSheetEmphasizeLeave = FlagsModule.FFlagSideSheetEmphasizeLeave
local ButtonWidth = EnumsModule.ButtonWidth
local Map = {
	["rbxasset://textures/ui/Controls/DefaultController/ButtonX@2x.png"] = IconName.XboxX,
	["rbxasset://textures/ui/Controls/DefaultController/ButtonY@2x.png"] = IconName.XboxY,
	["rbxasset://textures/ui/Controls/XboxController/ButtonX@2x.png"] = IconName.XboxX,
	["rbxasset://textures/ui/Controls/XboxController/ButtonY@2x.png"] = IconName.XboxY,
	["rbxasset://textures/ui/Controls/PlayStationController/ButtonSquare@2x.png"] = IconName.PsSquare,
	["rbxasset://textures/ui/Controls/PlayStationController/ButtonTriangle@2x.png"] = IconName.PsTriagle
}

local function getIsSwitchServerButtonHidden(p1): boolean
	-- upvalues: GetSwitchServerStoreFunction (copy)
	return not GetSwitchServerStoreFunction(p1).shouldEnableSwitchServer(p1)
end

local function createRespawnButtonConfig(SessionActionBindings, GetShortcutIcon, SetShortcutIcon)
	-- upvalues: IconName (copy), EnumsModule (copy), FFlagShowSwitchServerButton (copy), IsPioneerLaunchFunction (copy), FFlagPioneerSwitchServerNextToRespawn (copy), ButtonWidth (copy), FFlagSideSheetEmphasizeLeave (copy)
	return {
		name = "RespawnButton",
		label = "CoreScripts.InGameMenu.QuickActions.Respawn",
		keyboardIcon = IconName.SquareTextR,
		gamepadKeyCode = Enum.KeyCode.ButtonY,
		getShortcutIcon = GetShortcutIcon,
		setShortcutIcon = SetShortcutIcon,
		getOnActivated = SessionActionBindings[EnumsModule.ActionBinding.Respawn].getOnActivated,
		getIsEnabled = SessionActionBindings[EnumsModule.ActionBinding.Respawn].getIsEnabled,
		width = if FFlagShowSwitchServerButton or IsPioneerLaunchFunction() and FFlagPioneerSwitchServerNextToRespawn then ButtonWidth.Half else ButtonWidth.Full,
		testId = if FFlagSideSheetEmphasizeLeave then "--in-experience-side-sheet-button-respawn" else nil
	}
end

local function createLeaveButtonConfig(SessionActionBindings, GetShortcutIcon, SetShortcutIcon, p1, IsEmphasized)
	-- upvalues: FFlagPioneerLogoutButtonLabel (copy), GetPioneerLeaveCopyModule (copy), FFlagPioneerLeaveLogsOut (copy), ConstantsModule (copy), IconName (copy), EnumsModule (copy), FFlagShowSwitchServerButton (copy), FFlagPioneerSwitchServerNextToRespawn (copy), ButtonWidth (copy), FFlagSideSheetEmphasizeLeave (copy)
	return {
		name = "LeaveButton",
		label = if FFlagPioneerLogoutButtonLabel then GetPioneerLeaveCopyModule.getPioneerLeaveButtonKey(p1) elseif p1 and not FFlagPioneerLeaveLogsOut then ConstantsModule.LocalizationKeys.QuitButton else "CoreScripts.InGameMenu.LeaveGame",
		keyboardIcon = IconName.SquareTextL,
		gamepadKeyCode = Enum.KeyCode.ButtonX,
		getShortcutIcon = GetShortcutIcon,
		setShortcutIcon = SetShortcutIcon,
		getOnActivated = SessionActionBindings[EnumsModule.ActionBinding.Leave].getOnActivated,
		getIsEnabled = SessionActionBindings[EnumsModule.ActionBinding.Leave].getIsEnabled,
		width = if p1 and not FFlagShowSwitchServerButton and not FFlagPioneerSwitchServerNextToRespawn then ButtonWidth.Half else ButtonWidth.Full,
		isEmphasized = IsEmphasized,
		testId = if FFlagSideSheetEmphasizeLeave then "--in-experience-side-sheet-button-leave" else nil
	}
end

local function createSwitchServerButtonConfig(SessionActionBindings)
	-- upvalues: ConstantsModule (copy), EnumsModule (copy), getIsSwitchServerButtonHidden (copy), ButtonWidth (copy), FFlagSideSheetEmphasizeLeave (copy)
	return {
		label = "CoreScripts.InGameMenu.PeoplePage.SwitchServer",
		name = ConstantsModule.SessionActionButtonNames.SwitchServer,
		getOnActivated = SessionActionBindings[EnumsModule.ActionBinding.SwitchServer].getOnActivated,
		getIsEnabled = SessionActionBindings[EnumsModule.ActionBinding.SwitchServer].getIsEnabled,
		getIsHidden = getIsSwitchServerButtonHidden,
		width = ButtonWidth.Half,
		testId = if FFlagSideSheetEmphasizeLeave then "--in-experience-side-sheet-button-switch-server" else nil
	}
end

return function()
	-- upvalues: GetActionBindingsStoreModule (copy), IsPioneerLaunchFunction (copy), SignalsModule (copy), createLeaveButtonConfig (copy), FFlagSideSheetEmphasizeLeave (copy), createRespawnButtonConfig (copy), FFlagShowSwitchServerButton (copy), FFlagPioneerSwitchServerNextToRespawn (copy), createSwitchServerButtonConfig (copy), GetInputModeStoreFunction (copy), Input (copy), UserInputService (copy), Map (copy)
	local SessionActionBindings = GetActionBindingsStoreModule().sessionActionBindings
	local IsPioneerLaunch = IsPioneerLaunchFunction()
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local LeaveButtonConfig = createLeaveButtonConfig(SessionActionBindings, Signal, Signal2, IsPioneerLaunch, FFlagSideSheetEmphasizeLeave)
	local RespawnButtonConfig = createRespawnButtonConfig(SessionActionBindings, Signal1, Signal2_1)
	local List = {}
	
	if FFlagShowSwitchServerButton or IsPioneerLaunch and FFlagPioneerSwitchServerNextToRespawn then
		if FFlagSideSheetEmphasizeLeave then
			table.insert(List, LeaveButtonConfig)
		end
		table.insert(List, (createSwitchServerButtonConfig(SessionActionBindings)))
		table.insert(List, RespawnButtonConfig)
		
		if not FFlagSideSheetEmphasizeLeave then
			table.insert(List, LeaveButtonConfig)
		end
	else
		if FFlagSideSheetEmphasizeLeave then
			table.insert(List, LeaveButtonConfig)
		else
			table.insert(List, RespawnButtonConfig)
		end
		if IsPioneerLaunch then
			table.insert(List, (createSwitchServerButtonConfig(SessionActionBindings)))
		end
		if FFlagSideSheetEmphasizeLeave then
			table.insert(List, RespawnButtonConfig)
		else
			table.insert(List, LeaveButtonConfig)
		end
	end
	local GamepadConnectedConnection = nil
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: GetInputModeStoreFunction (upval), GamepadConnectedConnection (ref), Input (upval), List (copy), UserInputService (upval), Map (upval)
		local LastInputType = GetInputModeStoreFunction(p1).getLastInputType(p1)
		
		if GamepadConnectedConnection then
			GamepadConnectedConnection:Disconnect()
		end
		if LastInputType == Input.Directional then
			local function setGamepadIcons()
				-- upvalues: List (upval), UserInputService (upval), Map (upval)
				for _, RespawnButtonConfig in List do
					if RespawnButtonConfig.setShortcutIcon and RespawnButtonConfig.gamepadKeyCode then
						RespawnButtonConfig.setShortcutIcon(Map[UserInputService:GetImageForKeyCode(RespawnButtonConfig.gamepadKeyCode)])
					end
				end
			end
			
			GamepadConnectedConnection = UserInputService.GamepadConnected:Connect(function(_)
				-- upvalues: setGamepadIcons (copy)
				setGamepadIcons()
			end)
			setGamepadIcons()
			
			return
		end
		if LastInputType == Input.Pointer then
			for _, RespawnButtonConfig in List do
				if RespawnButtonConfig.keyboardIcon and RespawnButtonConfig.setShortcutIcon then
					RespawnButtonConfig.setShortcutIcon(RespawnButtonConfig.keyboardIcon)
				end
			end
		else
			for _, Value in List do
				if Value.setShortcutIcon then
					Value.setShortcutIcon(nil)
				end
			end
		end
	end)
	
	return {
		sessionActionButtonConfigs = List,
		cleanUp = function()
			-- upvalues: GamepadConnectedConnection (ref), Effect (copy)
			if GamepadConnectedConnection then
				GamepadConnectedConnection:Disconnect()
			end
			if Effect then
				Effect()
			end
		end
	}
end