-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local UseBrowserTrackerExperimentFunction = require(Parent.RoactAppExperiment).useBrowserTrackerExperiment
local AppBtidLayers = require(Parent.ExperimentLayers).AppBtidLayers
local SharedFlagsModule = require(Parent.SharedFlags)
local ResolveBirthdaySelectVariantFunction = require(Parent.AuthSignup).Util.resolveBirthdaySelectVariant
local GetFFlagSignUpBirthdayPickerRequireManualSelectionFunction = SharedFlagsModule.GetFFlagSignUpBirthdayPickerRequireManualSelection
local GetFIntSignUpBirthdayPickerManualSelectVariantOverrideFunction = SharedFlagsModule.GetFIntSignUpBirthdayPickerManualSelectVariantOverride

return function()
	-- upvalues: UseBrowserTrackerExperimentFunction (copy), AppBtidLayers (copy), ResolveBirthdaySelectVariantFunction (copy), GetFFlagSignUpBirthdayPickerRequireManualSelectionFunction (copy), GetFIntSignUpBirthdayPickerManualSelectVariantOverrideFunction (copy)
	local UseBrowserTrackerExperimentResult = UseBrowserTrackerExperimentFunction({ AppBtidLayers.SignupLayer }, function(p1)
		-- upvalues: AppBtidLayers (upval)
		return {
			birthdayManualSelectVariant = (p1[AppBtidLayers.SignupLayer] or {}).birthdayManualSelectVariant
		}
	end, false)
	
	return ResolveBirthdaySelectVariantFunction(GetFFlagSignUpBirthdayPickerRequireManualSelectionFunction(), GetFIntSignUpBirthdayPickerManualSelectVariantOverrideFunction(), UseBrowserTrackerExperimentResult.birthdayManualSelectVariant)
end