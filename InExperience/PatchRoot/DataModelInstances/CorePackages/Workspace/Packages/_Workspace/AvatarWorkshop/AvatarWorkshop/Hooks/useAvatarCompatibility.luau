local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local _ = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local GetExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local GetAvatarCompatibilityStateModule = require(AvatarWorkshop.Utils.AvatarCompatibility.getAvatarCompatibilityState)
local GetInExperienceAvatarSettingsModule = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetExperienceAvatarSupportStoreModule (copy), ReactModule (copy), GetInExperienceAvatarSettingsModule (copy), GetAvatarCompatibilityStateModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local Support = UseSignalStateResult.getSupport()
	local UseSignalStateResult1 = UseSignalStateFunction(Support.status)
	local UseSignalStateResult2 = UseSignalStateFunction(Support.data)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.fetch()
	end, { UseSignalStateResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: GetInExperienceAvatarSettingsModule (upval), GetAvatarCompatibilityStateModule (upval), UseSignalStateResult1 (copy), UseSignalStateResult2 (copy), p1 (copy)
		return {
			state = GetAvatarCompatibilityStateModule(UseSignalStateResult1, UseSignalStateResult2, GetInExperienceAvatarSettingsModule(), p1)
		}
	end, { UseSignalStateResult1, UseSignalStateResult2, p1 })
end