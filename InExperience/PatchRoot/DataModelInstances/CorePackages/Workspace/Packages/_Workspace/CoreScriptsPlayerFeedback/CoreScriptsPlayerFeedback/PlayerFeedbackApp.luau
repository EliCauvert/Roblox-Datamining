-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local PlayerFeedbackPromptsModule = require(CoreScriptsPlayerFeedback.Components.PlayerFeedbackPrompts)
local GetFFlagEnablePlayerSupportPromptModule = require(CoreScriptsPlayerFeedback.Flags.GetFFlagEnablePlayerSupportPrompt)
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:FindFirstChild("RobloxGui") or CoreGui:WaitForChild("RobloxGui")
local FFlagEnablePlayerSupportPromptModule = GetFFlagEnablePlayerSupportPromptModule()
local Result1 = nil
local Success, Result = pcall(function()
	-- upvalues: RobloxGui (copy)
	if RobloxGui then
		return require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
	else
		return nil
	end
end)
Result1 = if Success and Result then Result else function(p1)
	return p1.App
end

return function(p1)
	-- upvalues: Result1 (ref), FFlagEnablePlayerSupportPromptModule (copy), ReactRobloxModule (copy), ReactModule (copy), LocalizationProvider (copy), Localization (copy), PlayerFeedbackPromptsModule (copy)
	local Callback = p1 or Result1
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.IgnoreGuiInset = not FFlagEnablePlayerSupportPromptModule
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.AutoLocalize = false
	ScreenGui.DisplayOrder = -1
	local Root = ReactRobloxModule.createRoot(ScreenGui)
	Root:render((Callback({
		App = ReactModule.createElement(LocalizationProvider, {
			localization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
		}, {
			PlayerFeedbackPrompts = ReactModule.createElement(PlayerFeedbackPromptsModule, { enableInputDelayed = true })
		})
	})))
	
	return {
		instance = ScreenGui,
		unmount = function()
			-- upvalues: Root (copy)
			Root:unmount()
		end
	}
end