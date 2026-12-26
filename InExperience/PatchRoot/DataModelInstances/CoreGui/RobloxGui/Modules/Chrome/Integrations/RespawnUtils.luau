-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local MappedSignal = require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal
local Signal = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).Signal
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local FFlagRespawnChromeShortcutTelemetryModule = require(Chrome.Flags.FFlagRespawnChromeShortcutTelemetry)
local IsNameMatch = false
local NewSignal = Signal.new()
local NewMappedSignal = MappedSignal.new(NewSignal, function()
	-- upvalues: IsNameMatch (ref)
	return IsNameMatch
end)
task.defer(function()
	-- upvalues: RobloxGui (copy), IsNameMatch (ref), NewSignal (copy)
	local SettingsHubModule = require(RobloxGui.Modules.Settings.SettingsHub)
	SettingsHubModule.CurrentPageSignal:connect(function(Name)
		-- upvalues: IsNameMatch (upval), SettingsHubModule (copy), NewSignal (upval)
		IsNameMatch = Name == SettingsHubModule.Instance.ResetCharacterPage.Page.Name
		NewSignal:fire()
	end)
end)

return {
	respawnPageOpenSignal = NewMappedSignal,
	respawnPage = function(p1)
		-- upvalues: RobloxGui (copy), IsNameMatch (ref), FFlagRespawnChromeShortcutTelemetryModule (copy)
		local SettingsHubModule = require(RobloxGui.Modules.Settings.SettingsHub)
		local ResetCharacterPage = SettingsHubModule.Instance.ResetCharacterPage
		
		local function switchToRespawnPage() --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: p1 (copy), SettingsHubModule (copy), ResetCharacterPage (copy)
			SettingsHubModule.Instance:SwitchToPage(ResetCharacterPage, true, nil, nil, nil, { used_shortcut = if p1 then p1.usedShortcut else nil })
		end
		
		if SettingsHubModule:GetVisibility() then
			if IsNameMatch then
				SettingsHubModule:SetVisibility(false)
				
				return
			end
			if FFlagRespawnChromeShortcutTelemetryModule then
				switchToRespawnPage()
			else
				SettingsHubModule.Instance:SwitchToPage(ResetCharacterPage, true)
			end
		elseif FFlagRespawnChromeShortcutTelemetryModule then
			SettingsHubModule:SetVisibility(true)
			switchToRespawnPage()
		else
			SettingsHubModule:SetVisibility(true, false, ResetCharacterPage)
		end
	end
}