-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("EditProfile").Parent
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local GetFStringSelfProfileViewFunction = require(Parent.SharedFlags).getFStringSelfProfileView
local UseUserExperimentFunction = RoactAppExperimentModule.useUserExperiment
local FFlagEditProfileSetupNewExperimentFlowModule = require(script.Parent.FFlagEditProfileSetupNewExperimentFlow)
local EditProfileExperimentKey = game:DefineFastString("EditProfileExperimentKey", "can_view_edit_profile")

local function IsExperimentEnabled(p1): boolean
	-- upvalues: GetFStringSelfProfileViewFunction (copy), FFlagEditProfileSetupNewExperimentFlowModule (copy), EditProfileExperimentKey (copy)
	local Entry = (p1 or {})[GetFStringSelfProfileViewFunction()] or {}
	
	return if FFlagEditProfileSetupNewExperimentFlowModule then Entry[EditProfileExperimentKey] == true else Entry.can_view_edit_profile == true
end

return {
	isExperimentEnabled = IsExperimentEnabled,
	useIsExperimentEnabled = function(p1)
		-- upvalues: UseUserExperimentFunction (copy), GetFStringSelfProfileViewFunction (copy), IsExperimentEnabled (copy)
		return UseUserExperimentFunction({ GetFStringSelfProfileViewFunction() }, IsExperimentEnabled, if p1 then p1.isExposureEnabled else nil)
	end
}