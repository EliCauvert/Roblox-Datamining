-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserInputService = game:GetService("UserInputService")
local GameSettings = UserSettings().GameSettings
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local LayoutOrder = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER

local function UINavValue()
	-- upvalues: ValueChangedSignal (copy), GameSettings (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.UiNavigationKeyBindEnabled)
	NewValueChangedSignal:connect(function(UiNavigationKeyBindEnabled)
		-- upvalues: GameSettings (upval)
		if GameSettings.UiNavigationKeyBindEnabled ~= UiNavigationKeyBindEnabled then
			GameSettings.UiNavigationKeyBindEnabled = UiNavigationKeyBindEnabled
		end
	end)
	
	return NewValueChangedSignal
end

local function UINavAvailability()
	-- upvalues: AvailabilitySignal (copy), UserInputService (copy)
	local NewAvailabilitySignal = AvailabilitySignal.new(UserInputService.KeyboardEnabled)
	UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
		-- upvalues: NewAvailabilitySignal (copy), UserInputService (upval)
		NewAvailabilitySignal:set(UserInputService.KeyboardEnabled)
	end)
	
	return NewAvailabilitySignal
end

local Module = {
	id = "ui-nav-toggle",
	label = "CoreScripts.InGameMenu.GameSettings.UINavToggle",
	description = "CoreScripts.InGameMenu.GameSettings.UINavToggleDescription",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle
}
local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.UiNavigationKeyBindEnabled)
NewValueChangedSignal:connect(function(UiNavigationKeyBindEnabled)
	-- upvalues: GameSettings (copy)
	if GameSettings.UiNavigationKeyBindEnabled ~= UiNavigationKeyBindEnabled then
		GameSettings.UiNavigationKeyBindEnabled = UiNavigationKeyBindEnabled
	end
end)
Module.onChanged = NewValueChangedSignal
local NewAvailabilitySignal = AvailabilitySignal.new(UserInputService.KeyboardEnabled)
UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(function()
	-- upvalues: NewAvailabilitySignal (copy), UserInputService (copy)
	NewAvailabilitySignal:set(UserInputService.KeyboardEnabled)
end)
Module.availability = NewAvailabilitySignal
Module.layoutOrder = LayoutOrder.UiNavigationKeyBindEnabledFrame

return Module