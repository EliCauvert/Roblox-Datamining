-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CorePackages = game:GetService("CorePackages")
local GameSettings = UserSettings().GameSettings
local CachedPolicyServiceModule = require(CorePackages.Workspace.Packages.CachedPolicyService)
local SettingsServiceModule = require(CorePackages.Workspace.Packages.SettingsService)
local ValueChangedSignal = SettingsServiceModule.ValueChangedSignal

local function PerfStatsValue()
	-- upvalues: ValueChangedSignal (copy), GameSettings (copy)
	local NewValueChangedSignal = ValueChangedSignal.new(GameSettings.PerformanceStatsVisible)
	NewValueChangedSignal:connect(function(PerformanceStatsVisible)
		-- upvalues: GameSettings (upval)
		if GameSettings.PerformanceStatsVisible ~= PerformanceStatsVisible then
			GameSettings.PerformanceStatsVisible = PerformanceStatsVisible
		end
	end)
	GameSettings.PerformanceStatsVisibleChanged:Connect(function()
		-- upvalues: NewValueChangedSignal (copy), GameSettings (upval)
		NewValueChangedSignal:set(GameSettings.PerformanceStatsVisible)
	end)
	
	return NewValueChangedSignal
end

return {
	id = "perf-stats",
	alreadyLocalized = false,
	label = "CoreScripts.InGameMenu.GameSettings.ShowPerfStats",
	field_type = SettingsServiceModule.SettingEnum.Toggle,
	onChanged = PerfStatsValue(),
	availability = SettingsServiceModule.AvailabilitySignal.new(not CachedPolicyServiceModule:IsSubjectToChinaPolicies()),
	layoutOrder = require(script:FindFirstAncestor("Settings").Integrations.Constants).GAMESETTINGS.LAYOUT_ORDER.PerformanceStatsFrame
}