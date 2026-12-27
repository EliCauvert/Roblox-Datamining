local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local _ = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local GetExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local CreateAvatarSettingsFilterModule = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)
local CreateExperienceAvatarSupportFilterModule = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local GetAppliedExperienceAvatarSupportModule = require(AvatarWorkshop.Utils.AvatarCompatibility.getAppliedExperienceAvatarSupport)
local GetAvatarCompatibilityStateModule = require(AvatarWorkshop.Utils.AvatarCompatibility.getAvatarCompatibilityState)
local IsAvatarStateAffectedModule = require(AvatarWorkshop.Utils.AvatarCompatibility.isAvatarStateAffected)
local _ = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)
local _ = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local GetInExperienceAvatarSettingsModule = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function _(p1): boolean
	return p1 ~= nil and ((if p1.unobservedAssetTypes == nil then p1.isLayeredClothingObserved == false else #p1.unobservedAssetTypes > 0 or p1.isLayeredClothingObserved == false) or p1.isFacialAnimationObserved == false)
end

local _ = function(p1, p2): boolean
	local AnimationPacksMode = p1.animationPacksMode
	
	return p1.scaleLimits ~= nil or (p2 ~= nil and ((if p2.unobservedAssetTypes == nil then p2.isLayeredClothingObserved == false else #p2.unobservedAssetTypes > 0 or p2.isLayeredClothingObserved == false) or p2.isFacialAnimationObserved == false) or AnimationPacksMode ~= nil and (AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR15 or AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6))
end

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetExperienceAvatarSupportStoreModule (copy), ReactModule (copy), GetInExperienceAvatarSettingsModule (copy), GetAvatarCompatibilityStateModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), GetAppliedExperienceAvatarSupportModule (copy), CreateExperienceAvatarSupportFilterModule (copy), CreateAvatarSettingsFilterModule (copy), AvatarCompatibilityStateModule (copy), IsAvatarStateAffectedModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local Support = UseSignalStateResult.getSupport()
	local UseSignalStateResult1 = UseSignalStateFunction(Support.status)
	local UseSignalStateResult2 = UseSignalStateFunction(Support.data)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.fetch()
	end, { UseSignalStateResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: GetInExperienceAvatarSettingsModule (upval), GetAvatarCompatibilityStateModule (upval), UseSignalStateResult1 (copy), UseSignalStateResult2 (copy), p1 (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (upval), GetAppliedExperienceAvatarSupportModule (upval), CreateExperienceAvatarSupportFilterModule (upval), CreateAvatarSettingsFilterModule (upval), AvatarCompatibilityStateModule (upval), IsAvatarStateAffectedModule (upval)
		local InExperienceAvatarSettingsModule = GetInExperienceAvatarSettingsModule()
		local AvatarCompatibilityStateModule1 = GetAvatarCompatibilityStateModule(UseSignalStateResult1, UseSignalStateResult2, InExperienceAvatarSettingsModule, p1)
		
		if not FFlagAvatarWorkshopCompatibilityWarningsModule then
			return { state = AvatarCompatibilityStateModule1 }
		end
		local AppliedExperienceAvatarSupportModule = GetAppliedExperienceAvatarSupportModule(UseSignalStateResult2)
		local AnimationPacksMode = InExperienceAvatarSettingsModule.animationPacksMode
		local HasScaleLimits: boolean = InExperienceAvatarSettingsModule.scaleLimits ~= nil or (AppliedExperienceAvatarSupportModule ~= nil and ((if AppliedExperienceAvatarSupportModule.unobservedAssetTypes == nil then AppliedExperienceAvatarSupportModule.isLayeredClothingObserved == false else #AppliedExperienceAvatarSupportModule.unobservedAssetTypes > 0 or AppliedExperienceAvatarSupportModule.isLayeredClothingObserved == false) or AppliedExperienceAvatarSupportModule.isFacialAnimationObserved == false) or AnimationPacksMode ~= nil and (AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR15 or AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6))
		local list = {
			CreateExperienceAvatarSupportFilterModule(AppliedExperienceAvatarSupportModule),
			CreateAvatarSettingsFilterModule(InExperienceAvatarSettingsModule)
		}
		local IsAvatarCompatibilityStateModuleMatch = AvatarCompatibilityStateModule1 == AvatarCompatibilityStateModule.Modified
		local Assets = nil
		
		if IsAvatarCompatibilityStateModuleMatch then
			Assets = "full"
		else
			local IsNotIsLayeredClothingObserved: boolean = AppliedExperienceAvatarSupportModule ~= nil and ((if AppliedExperienceAvatarSupportModule.unobservedAssetTypes == nil then AppliedExperienceAvatarSupportModule.isLayeredClothingObserved == false else #AppliedExperienceAvatarSupportModule.unobservedAssetTypes > 0 or AppliedExperienceAvatarSupportModule.isLayeredClothingObserved == false) or AppliedExperienceAvatarSupportModule.isFacialAnimationObserved == false)
			Assets = if IsNotIsLayeredClothingObserved then "assets" else "inPlace"
		end
		local HasScaleLimits1: boolean = not IsAvatarCompatibilityStateModuleMatch and (AvatarCompatibilityStateModule1 ~= nil and (AvatarCompatibilityStateModule1 ~= AvatarCompatibilityStateModule.PresetAvatars and HasScaleLimits))
		local t = {}
		setmetatable(t, { __mode = "k" })
		
		return {
			state = AvatarCompatibilityStateModule1,
			isAvatarAffected = function(Key)
				-- upvalues: IsAvatarCompatibilityStateModuleMatch (copy), HasScaleLimits1 (copy), t (copy), IsAvatarStateAffectedModule (upval), list (copy), Assets (copy)
				if not IsAvatarCompatibilityStateModuleMatch and not HasScaleLimits1 then
					return false
				end
				local Entry = t[Key]
				
				if Entry == nil then
					Entry = IsAvatarStateAffectedModule(Key, list, Assets)
					t[Key] = Entry
				end
				return Entry
			end
		}
	end, { UseSignalStateResult1, UseSignalStateResult2, p1 })
end