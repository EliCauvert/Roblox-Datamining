-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(Parent.UniversalAppPolicy)
local IsVRAppBuildFunction = AppCommonLibModule.IsVRAppBuild
local IsTenFootInterfaceFunction = AppCommonLibModule.isTenFootInterface
local FFlagAppNavMyStatsTab = SharedFlagsModule.FFlagAppNavMyStatsTab
local FFlagEnableBuildTabOverride = SharedFlagsModule.FFlagEnableBuildTabOverride

return function(p1): boolean
	-- upvalues: FFlagEnableBuildTabOverride (copy), FFlagAppNavMyStatsTab (copy), IsVRAppBuildFunction (copy), IsTenFootInterfaceFunction (copy)
	return if FFlagEnableBuildTabOverride then not IsVRAppBuildFunction() and not IsTenFootInterfaceFunction() else FFlagAppNavMyStatsTab and (p1.getCanViewBuild() and (not IsVRAppBuildFunction() and not IsTenFootInterfaceFunction()))
end