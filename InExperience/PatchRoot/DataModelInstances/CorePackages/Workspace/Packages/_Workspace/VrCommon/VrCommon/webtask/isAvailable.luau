-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local VrCommon = script:FindFirstAncestor("VrCommon")
local IsVRAppBuildFunction = require(VrCommon.Parent.AppCommonLib).IsVRAppBuild
local FFlagEnableQuestWebTasksModule = require(VrCommon.Flags.FFlagEnableQuestWebTasks)

return function()
	-- upvalues: FFlagEnableQuestWebTasksModule (copy), IsVRAppBuildFunction (copy)
	return FFlagEnableQuestWebTasksModule and IsVRAppBuildFunction()
end