-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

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

local function dropsClassifiedParts(p1): boolean --[[ Line: 41 | Recovered 3 calls inlined by the compiler ]]
	return p1 ~= nil and ((if p1.unobservedAssetTypes == nil then p1.isLayeredClothingObserved == false else #p1.unobservedAssetTypes > 0 or p1.isLayeredClothingObserved == false) or p1.isFacialAnimationObserved == false)
end

local function changesAvatarInPlace(p1, p2): boolean --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: dropsClassifiedParts (copy)
	local AnimationPacksMode = p1.animationPacksMode
	
	return p1.scaleLimits ~= nil or (dropsClassifiedParts(p2) or AnimationPacksMode ~= nil and (AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR15 or AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6))
end

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetExperienceAvatarSupportStoreModule (copy), ReactModule (copy), GetInExperienceAvatarSettingsModule (copy), GetAvatarCompatibilityStateModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), GetAppliedExperienceAvatarSupportModule (copy), CreateExperienceAvatarSupportFilterModule (copy), CreateAvatarSettingsFilterModule (copy), AvatarCompatibilityStateModule (copy), IsAvatarStateAffectedModule (copy), dropsClassifiedParts (copy), changesAvatarInPlace (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local Support = UseSignalStateResult.getSupport()
	local UseSignalStateResult1 = UseSignalStateFunction(Support.status)
	local UseSignalStateResult2 = UseSignalStateFunction(Support.data)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.fetch()
	end, { UseSignalStateResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: GetInExperienceAvatarSettingsModule (upval), GetAvatarCompatibilityStateModule (upval), UseSignalStateResult1 (copy), UseSignalStateResult2 (copy), p1 (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (upval), GetAppliedExperienceAvatarSupportModule (upval), CreateExperienceAvatarSupportFilterModule (upval), CreateAvatarSettingsFilterModule (upval), AvatarCompatibilityStateModule (upval), IsAvatarStateAffectedModule (upval), dropsClassifiedParts (upval), changesAvatarInPlace (upval)
		local InExperienceAvatarSettingsModule = GetInExperienceAvatarSettingsModule()
		local AvatarCompatibilityStateModule1 = GetAvatarCompatibilityStateModule(UseSignalStateResult1, UseSignalStateResult2, InExperienceAvatarSettingsModule, p1)
		
		if not FFlagAvatarWorkshopCompatibilityWarningsModule then
			return { state = AvatarCompatibilityStateModule1 }
		end
		local AppliedExperienceAvatarSupportModule = GetAppliedExperienceAvatarSupportModule(UseSignalStateResult2)
		local ChangesAvatarInPlaceResult: boolean = changesAvatarInPlace(InExperienceAvatarSettingsModule, AppliedExperienceAvatarSupportModule)
		local List = {
			CreateExperienceAvatarSupportFilterModule(AppliedExperienceAvatarSupportModule),
			CreateAvatarSettingsFilterModule(InExperienceAvatarSettingsModule)
		}
		local IsAvatarCompatibilityStateModuleMatch = AvatarCompatibilityStateModule1 == AvatarCompatibilityStateModule.Modified
		local Assets = nil
		
		if IsAvatarCompatibilityStateModuleMatch then
			Assets = "full"
		else
			local DropsClassifiedPartsResult: boolean = dropsClassifiedParts(AppliedExperienceAvatarSupportModule)
			Assets = if DropsClassifiedPartsResult then "assets" else "inPlace"
		end
		local ChangesAvatarInPlaceResult1: boolean = not IsAvatarCompatibilityStateModuleMatch and (AvatarCompatibilityStateModule1 ~= nil and (AvatarCompatibilityStateModule1 ~= AvatarCompatibilityStateModule.PresetAvatars and ChangesAvatarInPlaceResult))
		local T = {}
		setmetatable(T, { __mode = "k" })
		
		return {
			state = AvatarCompatibilityStateModule1,
			isAvatarAffected = function(Key)
				-- upvalues: IsAvatarCompatibilityStateModuleMatch (copy), ChangesAvatarInPlaceResult1 (copy), T (copy), IsAvatarStateAffectedModule (upval), List (copy), Assets (copy)
				if not IsAvatarCompatibilityStateModuleMatch and not ChangesAvatarInPlaceResult1 then
					return false
				end
				local Entry = T[Key]
				
				if Entry == nil then
					Entry = IsAvatarStateAffectedModule(Key, List, Assets)
					T[Key] = Entry
				end
				return Entry
			end
		}
	end, { UseSignalStateResult1, UseSignalStateResult2, p1 })
end