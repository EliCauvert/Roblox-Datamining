-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppCommonLibModule = require(script:FindFirstAncestor("MomentsCommon").Parent.AppCommonLib)
local IsVRAppBuildFunction = AppCommonLibModule.IsVRAppBuild
local IsTenFootInterfaceFunction = AppCommonLibModule.isTenFootInterface

return function(): boolean
	-- upvalues: IsVRAppBuildFunction (copy), IsTenFootInterfaceFunction (copy)
	return not IsVRAppBuildFunction() and not IsTenFootInterfaceFunction()
end