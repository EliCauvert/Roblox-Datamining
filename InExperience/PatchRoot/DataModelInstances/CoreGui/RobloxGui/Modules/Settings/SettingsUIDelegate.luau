-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local ObservableModule = require(CorePackages.Workspace.Packages.Observable)
local VrSpatialUiModule = require(CorePackages.Workspace.Packages.VrSpatialUi)
local PanelType = VrSpatialUiModule.Constants.PanelType
local UIManager = VrSpatialUiModule.UIManager
local ThemeModule = require(script.Parent.Theme)
local CreateFunction = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local InGameMenu = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.InGameMenu
local _ = require(CorePackages.Packages.UIBlox)
local GetStyleTokensModule = require(RobloxGui.Modules.Chrome.ChromeShared.Utility.GetStyleTokens)
local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)
local CoreScriptVersionEnabledEngineFeature = game:GetEngineFeature("CoreScriptVersionEnabled")
local SpatialUIDarkenBackgroundTransparency = game:DefineFastInt("SpatialUIDarkenBackgroundTransparency", 0)
local SpatialUIVersionTextSizeScaled = game:DefineFastInt("SpatialUIVersionTextSizeScaled", 1400)
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagSpatialUIFixMenuPanelChatExclusiveModule = require(RobloxGui.Modules.Settings.Flags.FFlagSpatialUIFixMenuPanelChatExclusive)
local SpatialUIFixGameInviteChatExclusive = game:DefineFastFlag("SpatialUIFixGameInviteChatExclusive", false)
local Data = {
	HUB_BAR_WIDTH = InGameMenu.HubBarWidth,
	ASPECT_RATIO = InGameMenu.HubBarWidth / InGameMenu.PageMaxHeight
}
local v1 = nil

local function v19() --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (ref), GetStyleTokensModule (copy)
	if v1 == nil then
		v1 = GetStyleTokensModule()
	end
	return v1
end

local function setFieldWithBackup(ClippingShield, OriginalShieldConfig, Key, PanelObject) --[[ Line: 41 | Recovered 3 calls inlined by the compiler ]]
	if OriginalShieldConfig ~= nil then
		OriginalShieldConfig[Key] = ClippingShield[Key]
		ClippingShield[Key] = PanelObject
	end
end

local function restoreFieldFromBackup(ClippingShield, OriginalShieldConfig, Key) --[[ Line: 54 | Recovered 3 calls inlined by the compiler ]]
	if OriginalShieldConfig ~= nil then
		ClippingShield[Key] = OriginalShieldConfig[Key]
	end
end

local Module = {}
Module.__index = Module

function Module.new(_settingsHub)
	-- upvalues: Module (copy)
	local Data = {
		_originalShieldConfig = nil,
		_backgroundUICorner = nil,
		_vrEnabled = false,
		_surfaceGuiEnabledConnection = nil,
		_topBarConnection = nil,
		_userGui = nil,
		_openVRMenuHandler = nil,
		_settingsHub = _settingsHub,
		_windowsVisibilityValues = {},
		_windowsDisconnectCallbacks = {},
		_originalVersionTextSizes = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:enableVR()
	-- upvalues: PanelType (copy), UIManager (copy), ObservableModule (copy), CreateFunction (copy), ThemeModule (copy), CorePackages (copy), RobloxGui (copy), setFieldWithBackup (copy)
	local UI = UIManager.getInstance():createUI({
		panelType = PanelType.MoreMenu,
		screenGuiProps = {
			Name = "MoreMenu",
			ResetOnSpawn = false,
			DisplayOrder = -1,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}
	})
	
	if UI == nil then return end
	local PanelObject = UI.panelObject
	local NewResult = ObservableModule.ObservableValue.new(self._settingsHub.Visible)
	self._surfaceGuiEnabledConnection = NewResult:connect(function()
		-- upvalues: PanelObject (copy), NewResult (copy)
		PanelObject.Enabled = NewResult:get()
	end)
	self:connectWindowsVisibility(NewResult)
	UIManager.getInstance():connectPanelVisibility(PanelType.MoreMenu, NewResult)
	self._originalShieldConfig = {}
	local ClippingShield = self._settingsHub.ClippingShield
	local OriginalShieldConfig = self._originalShieldConfig
	setFieldWithBackup(ClippingShield, OriginalShieldConfig, "Parent", PanelObject)
	local ClippingShield1 = self._settingsHub.ClippingShield
	local OriginalShieldConfig1 = self._originalShieldConfig
	local _UDim2 = UDim2.new(1, 0, 1, 0)
	setFieldWithBackup(ClippingShield1, OriginalShieldConfig1, "Size", _UDim2)
	local ClippingShield2 = self._settingsHub.ClippingShield
	local OriginalShieldConfig2 = self._originalShieldConfig
	local _UDim21 = UDim2.new(0, 0, 0, 0)
	setFieldWithBackup(ClippingShield2, OriginalShieldConfig2, "Position", _UDim21)
	if self._settingsHub.DarkenBackground then
		self._backgroundUICorner = CreateFunction("UICorner")({
			CornerRadius = ThemeModule.MenuContainerCornerRadius,
			Parent = self._settingsHub.DarkenBackground
		})
	end
	self._vrEnabled = true
	
	if self._topBarConnection == nil then
		local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
		local NewResult1 = ObservableModule.ObservableValue.new(VRHub.ShowTopBar)
		self._topBarConnection = VRHub.ShowTopBarChanged.Event:connect(function()
			-- upvalues: NewResult1 (copy), VRHub (copy)
			NewResult1:set(VRHub.ShowTopBar)
		end)
		UIManager.getInstance():connectTopBarVisibility(NewResult1)
		local ServiceModule = require(RobloxGui.Modules.Chrome.ChromeShared.Service)
		ServiceModule:onTriggerVRToggleButton():connect(function(p1)
			-- upvalues: VRHub (copy)
			VRHub:SetShowTopBar(p1)
		end)
		ServiceModule:connectTopBarVisibility(NewResult1)
	end
	self:setVersionTextSize()
end

function Module:isInputEventNeededBySettings(p1, p2, Input): boolean
	-- upvalues: RobloxGui (copy)
	if self._vrEnabled then
		if self._userGui == nil then
			self._userGui = require(RobloxGui.Modules.VR.UserGui)
		end
		if self._userGui:isInputNeededForOpenVRMenu(Input) then
			if self._openVRMenuHandler == nil then
				self._openVRMenuHandler = self._userGui:getOpenVRMenuHandler()
			end
			self._openVRMenuHandler(p1, p2, Input)
			
			return false
		elseif Input.KeyCode == Enum.KeyCode.Thumbstick2 then
			return true
		end
	end
	return false
end

function Module:disableVR()
	-- upvalues: UIManager (copy), PanelType (copy), restoreFieldFromBackup (copy)
	if not self._vrEnabled then return end
	local ClippingShield = self._settingsHub.ClippingShield
	local OriginalShieldConfig = self._originalShieldConfig
	restoreFieldFromBackup(ClippingShield, OriginalShieldConfig, "Parent")
	local ClippingShield1 = self._settingsHub.ClippingShield
	local OriginalShieldConfig1 = self._originalShieldConfig
	restoreFieldFromBackup(ClippingShield1, OriginalShieldConfig1, "Size")
	local ClippingShield2 = self._settingsHub.ClippingShield
	local OriginalShieldConfig2 = self._originalShieldConfig
	restoreFieldFromBackup(ClippingShield2, OriginalShieldConfig2, "Position")
	self._originalShieldConfig = nil
	
	if self._backgroundUICorner then
		self._backgroundUICorner.Parent = nil
		self._backgroundUICorner = nil
	end
	if self._surfaceGuiEnabledConnection ~= nil then
		self._surfaceGuiEnabledConnection:disconnect()
	end
	self._openVRMenuHandler = nil
	self:disconnectWindowsVisibility()
	UIManager.getInstance():disconnectPanelVisibility(PanelType.MoreMenu)
	self:restoreVersionTextSize()
	self._vrEnabled = false
end

function Module:getAspectRatio()
	-- upvalues: UIManager (copy), PanelType (copy), Data (copy)
	if self._vrEnabled then
		local PanelSizeInPixel = UIManager.getInstance():getPanelSizeInPixel(PanelType.MoreMenu)
		
		return PanelSizeInPixel.X / PanelSizeInPixel.Y
	else
		return Data.ASPECT_RATIO
	end
end

function Module:getHubBarSize()
	-- upvalues: ThemeModule (copy), UIManager (copy), PanelType (copy), Data (copy)
	if not self._vrEnabled then
		return Data.HUB_BAR_WIDTH
	end
	local HubPaddingResult = ThemeModule.HubPadding()
	local NewOffset = 0
	
	if HubPaddingResult and HubPaddingResult.PaddingLeft then
		NewOffset += HubPaddingResult.PaddingLeft.Offset
	end
	if HubPaddingResult and HubPaddingResult.PaddingRight then
		NewOffset += HubPaddingResult.PaddingRight.Offset
	end
	return UIManager.getInstance():getPanelSizeInPixel(PanelType.MoreMenu).X - NewOffset
end

function Module.getMenuContainerPositionOverride(p1)
	return if p1._vrEnabled then {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X
	} else nil
end

function Module.getFullScreenSize(p1)
	-- upvalues: UIManager (copy), PanelType (copy), RobloxGui (copy)
	return if p1._vrEnabled then UIManager.getInstance():getPanelSizeInPixel(PanelType.MoreMenu).Y else RobloxGui.AbsoluteSize.y
end

function Module:getDarkBackgroundTheme()
	-- upvalues: v1 (ref), GetStyleTokensModule (copy), SpatialUIDarkenBackgroundTransparency (copy), ThemeModule (copy), v19 (copy)
	if not self._vrEnabled then
		return {
			Color = ThemeModule.color("DarkenBackground"),
			Transparency = ThemeModule.transparency("DarkenBackground")
		}
	end
	return {
		Color = v19().Color.OverMedia.OverMedia_100.Color3,
		Transparency = math.min(math.max(SpatialUIDarkenBackgroundTransparency, 0), 100) / 100
	}
end

function Module.updatePanelVisibility(p1, p2)
	-- upvalues: InExperienceUIVRIXP (copy), FFlagSpatialUIFixMenuPanelChatExclusiveModule (copy), ChatSelectorModule (copy), PanelType (copy)
	for _, WindowsVisibilityValue in p1._windowsVisibilityValues do
		if WindowsVisibilityValue then
			if InExperienceUIVRIXP:isMovePanelToCenter() and FFlagSpatialUIFixMenuPanelChatExclusiveModule then
				ChatSelectorModule:HideTemp(PanelType.MoreMenu, true)
			end
			p2:set(true)
			
			return
		end
	end
	if InExperienceUIVRIXP:isMovePanelToCenter() and FFlagSpatialUIFixMenuPanelChatExclusiveModule then
		ChatSelectorModule:HideTemp(PanelType.MoreMenu, false)
	end
	p2:set(false)
end

local function v22(Callback)
	-- upvalues: CorePackages (copy), InExperienceUIVRIXP (copy), SpatialUIFixGameInviteChatExclusive (copy), ChatSelectorModule (copy)
	local EventConnection = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager.ToggleGameInviteModalEvent.Event:Connect(function(p3)
		-- upvalues: Callback (copy), InExperienceUIVRIXP (upval), SpatialUIFixGameInviteChatExclusive (upval), ChatSelectorModule (upval)
		Callback("GameInvite", p3)
		
		if InExperienceUIVRIXP:isMovePanelToCenter() and SpatialUIFixGameInviteChatExclusive then
			if p3 then
				ChatSelectorModule:HideTemp("SettingsMenu", true)
				
				return
			end
			ChatSelectorModule:HideTemp("SettingsMenu", false)
		end
	end)
	
	return function()
		-- upvalues: EventConnection (ref)
		if EventConnection then
			EventConnection:Disconnect()
			EventConnection = nil
		end
	end
end

local function v23(Callback)
	local GuiService = game:GetService("GuiService")
	local InspectPlayerFromUserIdWithCtxRequestConnection = GuiService.InspectPlayerFromUserIdWithCtxRequest:Connect(function()
		-- upvalues: Callback (copy)
		Callback("InspectAndBuy", true)
	end)
	local CloseInspectMenuRequestConnection = GuiService.CloseInspectMenuRequest:Connect(function()
		-- upvalues: Callback (copy)
		Callback("InspectAndBuy", false)
	end)
	local InspectMenuEnabledChangedSignalConnection = GuiService.InspectMenuEnabledChangedSignal:Connect(function(Enabled)
		-- upvalues: Callback (copy)
		if not Enabled then
			Callback("InspectAndBuy", false)
		end
	end)
	
	return function()
		-- upvalues: InspectPlayerFromUserIdWithCtxRequestConnection (ref), CloseInspectMenuRequestConnection (ref), InspectMenuEnabledChangedSignalConnection (ref)
		if InspectPlayerFromUserIdWithCtxRequestConnection then
			InspectPlayerFromUserIdWithCtxRequestConnection:Disconnect()
			InspectPlayerFromUserIdWithCtxRequestConnection = nil
		end
		if CloseInspectMenuRequestConnection then
			CloseInspectMenuRequestConnection:Disconnect()
			CloseInspectMenuRequestConnection = nil
		end
		if InspectMenuEnabledChangedSignalConnection then
			InspectMenuEnabledChangedSignalConnection:Disconnect()
			InspectMenuEnabledChangedSignalConnection = nil
		end
	end
end

function Module:connectWindowsVisibility(NewResult)
	-- upvalues: v22 (copy), v23 (copy)
	local function v54(p3, p4)
		-- upvalues: self (copy), NewResult (copy)
		self._windowsVisibilityValues[p3] = p4
		self:updatePanelVisibility(NewResult)
	end
	
	for _, Value in {
		function(Callback)
			-- upvalues: self (copy)
			local SettingsShowSignalConnection = self._settingsHub.SettingsShowSignal:connect(function(p3)
				-- upvalues: Callback (copy)
				Callback("SettingsHub", p3)
			end)
			
			return function()
				-- upvalues: SettingsShowSignalConnection (ref)
				if SettingsShowSignalConnection then
					SettingsShowSignalConnection:Disconnect()
					SettingsShowSignalConnection = nil
				end
			end
		end,
		v22,
		v23
	} do
		table.insert(self._windowsDisconnectCallbacks, (Value(v54)))
	end
end

function Module:disconnectWindowsVisibility()
	for _, WindowsDisconnectCallback in self._windowsDisconnectCallbacks do
		WindowsDisconnectCallback()
	end
	self._windowsDisconnectCallbacks = {}
	self._windowsVisibilityValues = {}
end

function Module:isOpenCloseAnimationAllowed(): boolean
	return not self._vrEnabled
end

function Module:getMenuContainerExtraSpace()
	if self._vrEnabled then
		local MenuContainerPadding = self._settingsHub.MenuContainerPadding
		
		return MenuContainerPadding.PaddingTop.Offset + MenuContainerPadding.PaddingBottom.Offset
	else
		return 0
	end
end

local function refreshVersionTextLabelSize(Label) --[[ Line: 367 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: CoreScriptVersionEnabledEngineFeature (copy)
	local _UDim2 = UDim2.new(0.2, -6, 1, 0)
	Label.Size = if CoreScriptVersionEnabledEngineFeature then UDim2.new(0, Label.TextBounds.X + 6, 1, 0) else _UDim2
end

function Module:setVersionTextSize()
	-- upvalues: ThemeModule (copy), SpatialUIVersionTextSizeScaled (copy), CoreScriptVersionEnabledEngineFeature (copy), refreshVersionTextLabelSize (copy)
	for _, Label in self._settingsHub.VersionContainer:GetChildren() do
		if Label:IsA("TextLabel") then
			self._originalVersionTextSizes[Label] = Label.TextSize
			Label.TextSize = ThemeModule.textSize(SpatialUIVersionTextSizeScaled / 100)
			refreshVersionTextLabelSize(Label)
		end
	end
end

function Module:restoreVersionTextSize()
	-- upvalues: CoreScriptVersionEnabledEngineFeature (copy), refreshVersionTextLabelSize (copy)
	for _, Label in self._settingsHub.VersionContainer:GetChildren() do
		if Label:IsA("TextLabel") and self._originalVersionTextSizes[Label] then
			Label.TextSize = self._originalVersionTextSizes[Label]
			refreshVersionTextLabelSize(Label)
			self._originalVersionTextSizes[Label] = nil
		end
	end
	self._originalVersionTextSizes = {}
end

return Module