-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GameSettings = UserSettings().GameSettings
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local LayoutOrder = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER

local function CameraInvertedValue()
	-- upvalues: ValueChangedSignal (copy), GameSettings (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.CameraYInverted)
	NewValueChangedSignal:connect(function(CameraYInverted)
		-- upvalues: GameSettings (upval)
		if GameSettings.CameraYInverted ~= CameraYInverted then
			GameSettings.CameraYInverted = CameraYInverted
		end
	end, true)
	
	return NewValueChangedSignal
end

local function CameraInvertedAvailability()
	-- upvalues: AvailabilitySignal (copy), GameSettings (copy)
	local NewAvailabilitySignal = AvailabilitySignal.new(GameSettings.IsUsingCameraYInverted)
	GameSettings.Changed:Connect(function(p1)
		-- upvalues: NewAvailabilitySignal (copy), GameSettings (upval)
		if p1 == "IsUsingCameraYInverted" then
			NewAvailabilitySignal:set(GameSettings.IsUsingCameraYInverted)
		end
	end)
	
	return NewAvailabilitySignal
end

local Module = {
	id = "camera-inverted",
	label = "CoreScripts.InGameMenu.GameSettings.InvertedCamera",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle
}
local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.CameraYInverted)
NewValueChangedSignal:connect(function(CameraYInverted)
	-- upvalues: GameSettings (copy)
	if GameSettings.CameraYInverted ~= CameraYInverted then
		GameSettings.CameraYInverted = CameraYInverted
	end
end, true)
Module.onChanged = NewValueChangedSignal
local NewAvailabilitySignal = AvailabilitySignal.new(GameSettings.IsUsingCameraYInverted)
GameSettings.Changed:Connect(function(p1)
	-- upvalues: NewAvailabilitySignal (copy), GameSettings (copy)
	if p1 == "IsUsingCameraYInverted" then
		NewAvailabilitySignal:set(GameSettings.IsUsingCameraYInverted)
	end
end)
Module.availability = NewAvailabilitySignal
Module.layoutOrder = LayoutOrder.CameraInvertedFrame

return Module