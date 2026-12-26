-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local GameSettings = UserSettings().GameSettings
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local SettingEnum = SettingsServiceModule.SettingEnum
local Flags = { ON = true, OFF = false }
local Config = { MAX = 1, MIN = 0 }

local function HapticValue()
	-- upvalues: GameSettings (copy), ValueChangedSignal (copy), Config (copy), Flags (copy)
	local function _(): boolean
		-- upvalues: GameSettings (upval)
		return GameSettings.HapticStrength ~= 0
	end
	
	local NewValueChangedSignal = ValueChangedSignal.new(if GameSettings.HapticStrength == Config.MIN then Flags.OFF else Flags.ON)
	NewValueChangedSignal:connect(function(Enabled)
		-- upvalues: GameSettings (upval), Config (upval), Flags (upval)
		if (if GameSettings.HapticStrength == Config.MIN then Flags.OFF else Flags.ON) ~= Enabled then
			GameSettings.HapticStrength = if Enabled == true then 1 else 0
		end
	end)
	
	return NewValueChangedSignal
end

return {
	id = "haptics",
	label = "CoreScripts.InGameMenu.GameSettings.Haptics",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle,
	layoutOrder = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER.HapticsFrame,
	onChanged = HapticValue()
}