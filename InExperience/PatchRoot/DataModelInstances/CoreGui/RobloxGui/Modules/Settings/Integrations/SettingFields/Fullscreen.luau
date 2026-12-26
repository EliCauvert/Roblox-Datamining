-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Settings = script:FindFirstAncestor("Settings")
local GameSettings = UserSettings().GameSettings
local GuiService = game:GetService("GuiService")
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local ConstantsModule = require(Settings.Integrations.Constants)
local UtilsModule = require(Settings.Integrations.Utils)
local LayoutOrder = ConstantsModule.GAMESETTINGS.LAYOUT_ORDER

local function initAvailability(): boolean --[[ Line: 45 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UtilsModule (copy)
	return UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Desktop or UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Unknown
end

local function FullScreenValue()
	-- upvalues: ValueChangedSignal (copy), GameSettings (copy), GuiService (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(GameSettings:InFullScreen())
	NewValueChangedSignal:connect(function(p1)
		-- upvalues: GameSettings (upval), GuiService (upval)
		if p1 ~= GameSettings:InFullScreen() then
			GuiService:ToggleFullscreen()
		end
	end, true)
	GameSettings.FullscreenChanged:Connect(function(IsFullscreen)
		-- upvalues: NewValueChangedSignal (copy)
		NewValueChangedSignal:set(IsFullscreen)
	end)
	
	return NewValueChangedSignal
end

return {
	id = "fullscreen",
	label = "CoreScripts.InGameMenu.GameSettings.FullScreen",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle,
	layoutOrder = LayoutOrder.FullScreenFrame,
	onChanged = FullScreenValue(),
	availability = AvailabilitySignal.new(initAvailability())
}