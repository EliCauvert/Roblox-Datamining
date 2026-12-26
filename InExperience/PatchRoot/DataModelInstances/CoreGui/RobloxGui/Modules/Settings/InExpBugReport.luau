-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local BugReporterInExpApp = require(CorePackages.Workspace.Packages.BugReporting).BugReporterInExpApp
local InExpBugReport = Instance.new("ScreenGui")
InExpBugReport.Name = "InExpBugReport"
InExpBugReport.AutoLocalize = false
InExpBugReport.DisplayOrder = 7
InExpBugReport.IgnoreGuiInset = true
InExpBugReport.ResetOnSpawn = false
InExpBugReport.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
InExpBugReport.Parent = CoreGui
local Root = ReactRobloxModule.createRoot(InExpBugReport)
Root:render(ReactModule.createElement(CoreScriptsRootProvider, nil, {
	BugReporterInExpApp = ReactModule.createElement(BugReporterInExpApp)
}))

return Root