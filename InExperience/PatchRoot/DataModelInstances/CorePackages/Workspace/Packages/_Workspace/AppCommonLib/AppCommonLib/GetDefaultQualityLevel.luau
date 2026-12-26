-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local IsVRAppBuildModule = require(script.Parent.IsVRAppBuild)

return function()
	-- upvalues: IsVRAppBuildModule (copy)
	return if IsVRAppBuildModule() then Enum.QualityLevel.Level07 else Enum.QualityLevel.Automatic
end