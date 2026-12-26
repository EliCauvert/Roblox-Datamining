-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local ViewportUtilModule = require(ChromeShared.Service.ViewportUtil)
local UseObservableValueModule = require(ChromeShared.Hooks.useObservableValue)
local ChromeAnalyticsModule = require(script.ChromeAnalytics)
local ReactModule = require(CorePackages.Packages.React)
local FFlagUnibarLuaOcclusionMetrics = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagUnibarLuaOcclusionMetrics()
local OcclusionMetricsManagerModule = require(script.OcclusionMetricsManager)

return function(_)
	-- upvalues: ChromeAnalyticsModule (copy), UseObservableValueModule (copy), ViewportUtilModule (copy), FFlagUnibarLuaOcclusionMetrics (copy), ReactModule (copy), OcclusionMetricsManagerModule (copy)
	ChromeAnalyticsModule.default:setScreenSize((UseObservableValueModule(ViewportUtilModule.screenSize)))
	
	if FFlagUnibarLuaOcclusionMetrics then
		return ReactModule.createElement(OcclusionMetricsManagerModule)
	else
		return nil
	end
end