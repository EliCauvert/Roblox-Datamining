local Settings = script:FindFirstAncestor("Settings")
local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local GuiService = game:GetService("GuiService")
local SettingsServiceModule = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local ConstantsModule = require(Settings.Integrations.Constants)
local UtilsModule = require(Settings.Integrations.Utils)
local WindowFullscreen = require(CorePackages.Workspace.Packages.AppCommonLib).WindowFullscreen
local FFlagLuaAppWindowProtocolFullscreen = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaAppWindowProtocolFullscreen
local LAYOUTORDER = ConstantsModule.GAMESETTINGS.LAYOUT_ORDER

local function _(): boolean
	-- upvalues: UtilsModule (copy)
	return UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Desktop or UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Unknown
end

return {
	id = "fullscreen",
	label = "CoreScripts.InGameMenu.GameSettings.FullScreen",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle,
	layoutOrder = LAYOUTORDER.FullScreenFrame,
	onChanged = (function()
		-- upvalues: ValueChangedSignal (copy), GameSettings (copy), FFlagLuaAppWindowProtocolFullscreen (copy), WindowFullscreen (copy), GuiService (copy)
		local NewValueChangedSignal = ValueChangedSignal.new(GameSettings:InFullScreen())
		
		if FFlagLuaAppWindowProtocolFullscreen then
			NewValueChangedSignal:connect(function(IsMainWindowFullscreen)
				-- upvalues: WindowFullscreen (upval)
				if IsMainWindowFullscreen ~= WindowFullscreen.isMainWindowFullscreen() then
					WindowFullscreen.requestMainWindowFullscreen(IsMainWindowFullscreen, "InGameMenu")
					
					return
				end
			end)
		else
			NewValueChangedSignal:connect(function(p1)
				-- upvalues: GameSettings (upval), GuiService (upval)
				if p1 ~= GameSettings:InFullScreen() then
					GuiService:ToggleFullscreen()
					
					return
				end
			end, true)
		end
		GameSettings.FullscreenChanged:Connect(function(IsFullscreen)
			-- upvalues: FFlagLuaAppWindowProtocolFullscreen (upval), NewValueChangedSignal (copy), WindowFullscreen (upval)
			if FFlagLuaAppWindowProtocolFullscreen then
				NewValueChangedSignal:set(WindowFullscreen.isMainWindowFullscreen())
				
				return
			else
				NewValueChangedSignal:set(IsFullscreen)
			end
		end)
		
		return NewValueChangedSignal
	end)(),
	availability = AvailabilitySignal.new(UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Desktop or UtilsModule.getDeviceType() == UtilsModule.DeviceTypes.Unknown)
}