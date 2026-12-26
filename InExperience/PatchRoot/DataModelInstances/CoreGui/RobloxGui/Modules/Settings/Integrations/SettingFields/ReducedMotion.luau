-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local GameSettings = UserSettings().GameSettings
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local SettingEnum = SettingsServiceModule.SettingEnum
local LayoutOrder = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER

local function ReducedMotionValue()
	-- upvalues: GameSettings (copy), ValueChangedSignal (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.ReducedMotion)
	NewValueChangedSignal:connect(function(ReducedMotion)
		-- upvalues: GameSettings (upval)
		if GameSettings.ReducedMotion ~= ReducedMotion then
			GameSettings.ReducedMotion = ReducedMotion
		end
	end)
	
	return NewValueChangedSignal
end

local Module = {
	id = "reduced-motion",
	label = "CoreScripts.InGameMenu.GameSettings.ReduceMotionLabel",
	description = "CoreScripts.InGameMenu.GameSettings.ReduceMotionDescription",
	alreadyLocalized = false,
	field_type = SettingEnum.Toggle
}
local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.ReducedMotion)
NewValueChangedSignal:connect(function(ReducedMotion)
	-- upvalues: GameSettings (copy)
	if GameSettings.ReducedMotion ~= ReducedMotion then
		GameSettings.ReducedMotion = ReducedMotion
	end
end)
Module.onChanged = NewValueChangedSignal
Module.layoutOrder = LayoutOrder.ReducedMotionFrame

return Module