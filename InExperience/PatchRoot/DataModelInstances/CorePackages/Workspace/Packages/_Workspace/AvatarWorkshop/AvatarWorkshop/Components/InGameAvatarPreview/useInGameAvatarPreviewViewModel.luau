local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local CreateAvatarSettingsFilterModule = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)
local CreateExperienceAvatarSupportFilterModule = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)
local GetExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local GetInExperienceAvatarSettingsModule = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local _ = require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
local DataStatus = DataHydrationModule.DataStatus
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function readInExperienceAvatarSettings()
	-- upvalues: GetInExperienceAvatarSettingsModule (copy)
	return GetInExperienceAvatarSettingsModule()
end

return function(Frame: Frame)
	-- upvalues: ReactModule (copy), readInExperienceAvatarSettings (copy), UseSignalStateFunction (copy), GetExperienceAvatarSupportStoreModule (copy), CreateExperienceAvatarSupportFilterModule (copy), CreateAvatarSettingsFilterModule (copy), DataStatus (copy)
	local UseStateResult = ReactModule.useState(readInExperienceAvatarSettings)
	local UseSignalStateResult = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local Support = UseSignalStateResult.getSupport()
	local UseSignalStateResult1 = UseSignalStateFunction(Support.status)
	local UseSignalStateResult2 = UseSignalStateFunction(Support.data)
	local ForcedRigType = if UseSignalStateResult2 then UseSignalStateResult2.forcedRigType else nil
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.fetch()
	end, { UseSignalStateResult })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateExperienceAvatarSupportFilterModule (upval), ForcedRigType (copy)
		return CreateExperienceAvatarSupportFilterModule(ForcedRigType)
	end, { ForcedRigType })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CreateAvatarSettingsFilterModule (upval), UseStateResult (copy)
		return CreateAvatarSettingsFilterModule(UseStateResult)
	end, { UseStateResult })
	local PreBuildFilters = Frame.preBuildFilters
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: PreBuildFilters (copy), UseMemoResult (copy), UseMemoResult1 (copy)
		local Copy = if PreBuildFilters then table.clone(PreBuildFilters) else {}
		table.insert(Copy, UseMemoResult)
		table.insert(Copy, UseMemoResult1)
		
		return Copy
	end, { PreBuildFilters, UseMemoResult, UseMemoResult1 })
	local IsUseSignalStateResultMatch: boolean = UseSignalStateResult1 == DataStatus.Ready or UseSignalStateResult1 == DataStatus.Failed
	
	return {
		previewProps = if IsUseSignalStateResultMatch then {
			avatarState = Frame.avatarState,
			preBuildFilters = UseMemoResult2,
			LayoutOrder = Frame.LayoutOrder
		} else nil,
		LayoutOrder = Frame.LayoutOrder
	}
end