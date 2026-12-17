local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)
local SettingsServiceModule = require(game:GetService("CorePackages").Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal
local AvailabilitySignal = SettingsServiceModule.AvailabilitySignal
local SettingEnum = SettingsServiceModule.SettingEnum
local FFlagDevConsoleLoadOnFirstUseModule = require(RobloxGui.Modules.Flags.FFlagDevConsoleLoadOnFirstUse)
local DevConsoleMasterModule = if FFlagDevConsoleLoadOnFirstUseModule then nil else require(script.Parent.Parent.Parent.Parent.DevConsoleMaster)
local DevConsoleLauncherModule = if FFlagDevConsoleLoadOnFirstUseModule then require(RobloxGui.Modules.DevConsole.DevConsoleLauncher) else nil
local LAYOUTORDER = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER

local function _()
	-- upvalues: ValueChangedSignal (copy), FFlagDevConsoleLoadOnFirstUseModule (copy), DevConsoleLauncherModule (copy), DevConsoleMasterModule (copy)
	local NewValueChangedSignal = ValueChangedSignal.new()
	NewValueChangedSignal:connect(function()
		-- upvalues: FFlagDevConsoleLoadOnFirstUseModule (upval), DevConsoleLauncherModule (upval), DevConsoleMasterModule (upval)
		if if FFlagDevConsoleLoadOnFirstUseModule then DevConsoleLauncherModule else DevConsoleMasterModule then
			(if FFlagDevConsoleLoadOnFirstUseModule then DevConsoleLauncherModule else DevConsoleMasterModule):SetVisibility(true)
			local SettingsHubModule = require(script.Parent.Parent.Parent.SettingsHub)
			
			if SettingsHubModule then
				SettingsHubModule:SetVisibility(false)
			end
		end
	end)
	
	return NewValueChangedSignal
end

local function DeveloperConsoleAvailability()
	-- upvalues: AvailabilitySignal (copy), RunService (copy), PlayerPermissionsModule (copy), Players (copy)
	local NewAvailabilitySignal = AvailabilitySignal.new(false)
	
	if RunService:IsStudio() then
		NewAvailabilitySignal:set(true)
		
		return NewAvailabilitySignal
	else
		spawn(function()
			-- upvalues: PlayerPermissionsModule (upval), Players (upval), NewAvailabilitySignal (copy)
			NewAvailabilitySignal:set((PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer)))
		end)
		
		return NewAvailabilitySignal
	end
end

local NewValueChangedSignal = ValueChangedSignal.new()
NewValueChangedSignal:connect(function()
	-- upvalues: FFlagDevConsoleLoadOnFirstUseModule (copy), DevConsoleLauncherModule (copy), DevConsoleMasterModule (copy)
	if if FFlagDevConsoleLoadOnFirstUseModule then DevConsoleLauncherModule else DevConsoleMasterModule then
		(if FFlagDevConsoleLoadOnFirstUseModule then DevConsoleLauncherModule else DevConsoleMasterModule):SetVisibility(true)
		local SettingsHubModule = require(script.Parent.Parent.Parent.SettingsHub)
		
		if SettingsHubModule then
			SettingsHubModule:SetVisibility(false)
		end
	end
end)

return {
	id = "developer-console",
	label = "CoreScripts.InGameMenu.GameSettings.DeveloperConsole",
	text = "CoreScripts.InGameMenu.GameSettings.Open",
	alreadyLocalized = false,
	field_type = SettingEnum.TextButton,
	onActivated = NewValueChangedSignal,
	layoutOrder = LAYOUTORDER.DeveloperConsoleButton,
	availability = DeveloperConsoleAvailability()
}