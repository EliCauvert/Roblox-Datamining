-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local RoactAppExperimentModule = require(script:FindFirstAncestor("EditProfile").Parent.RoactAppExperiment)
local RealNamesInDisplayNamesIXPV1 = game:DefineFastString("RealNamesInDisplayNamesIXP_v1", "Social.DisplayNameSetting")
local RealNamesInDisplayNamesExperimentDefinition = game:DefineFastString("RealNamesInDisplayNamesExperimentDefinition", "can_see_real_names")
local RealNamesInDisplayNamesEnabledForAll = game:DefineFastFlag("RealNamesInDisplayNamesEnabledForAll", false)
local UseUserExperimentFunction = RoactAppExperimentModule.useUserExperiment

local function IsExperimentEnabled(p1): boolean
	-- upvalues: RealNamesInDisplayNamesEnabledForAll (copy), RealNamesInDisplayNamesIXPV1 (copy), RealNamesInDisplayNamesExperimentDefinition (copy)
	return if RealNamesInDisplayNamesEnabledForAll then true else ((p1 or {})[RealNamesInDisplayNamesIXPV1] or {})[RealNamesInDisplayNamesExperimentDefinition] == true
end

return {
	isExperimentEnabled = IsExperimentEnabled,
	useIsExperimentEnabled = function(p1)
		-- upvalues: UseUserExperimentFunction (copy), RealNamesInDisplayNamesIXPV1 (copy), IsExperimentEnabled (copy)
		return UseUserExperimentFunction({ RealNamesInDisplayNamesIXPV1 }, IsExperimentEnabled, p1.isExposureEnabled)
	end
}