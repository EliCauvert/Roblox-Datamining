-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local GetDefaultQualityLevelFunction = require(game:GetService("CorePackages").Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local SendAnalyticsModule = require(Parent.Utility.SendAnalytics)
local ConstantsModule = require(Parent.Resources.Constants)

return function()
	-- upvalues: SendAnalyticsModule (copy), ConstantsModule (copy), GuiService (copy), RunService (copy), GetDefaultQualityLevelFunction (copy)
	SendAnalyticsModule(ConstantsModule.AnalyticsInGameMenuName, ConstantsModule.AnalyticsLeaveGameName, { confirmed = ConstantsModule.AnalyticsConfirmedName })
	GuiService.SelectedCoreObject = nil
	RunService.RenderStepped:Wait()
	RunService.RenderStepped:Wait()
	game:Shutdown()
	settings().Rendering.QualityLevel = GetDefaultQualityLevelFunction()
end