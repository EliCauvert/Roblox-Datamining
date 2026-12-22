local Packages = game:GetService("CoreGui").RobloxGui.Modules.Packages
local Watch = require(Packages.ErrorRecovery.watchStartup)((require(Packages.RobloxAppHost.connectScriptErrors)))
local ReactModule = require(Packages.React)
local ReactRobloxModule = require(Packages.ReactRoblox)
local RobloxAppReactModule = require(Packages.RobloxApp.View.React.RobloxAppReact)
local RobloxApp = Instance.new("ScreenGui")
RobloxApp.Name = "RobloxApp"
require(Packages.Adaptivity.Display.configureRootGui)(RobloxApp)
RobloxApp.Parent = game:GetService("CoreGui")
ReactRobloxModule.createRoot(RobloxApp):render((ReactModule.createElement(RobloxAppReactModule, {
	watch = Watch,
	registry = require(Packages.Pages.PagesRoot),
	pageStrings = require(Packages.Pages.PagesStrings)
})))
Watch.markRootMounted()