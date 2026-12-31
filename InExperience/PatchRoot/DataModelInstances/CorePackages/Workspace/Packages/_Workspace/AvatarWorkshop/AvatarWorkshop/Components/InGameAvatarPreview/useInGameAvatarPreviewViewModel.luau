local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopDisableExperienceAvatarClassification)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local FFlagAvatarWorkshopPreviewAnimationsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local FFlagAvatarWorkshopPreviewPanZoomModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewPanZoom)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local CreateAvatarSettingsFilterModule = require(AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter)
local CreateExperienceAvatarSupportFilterModule = require(AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter)
local _ = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)
local GetExperienceAvatarSupportStoreModule = require(AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore)
local GetAppliedExperienceAvatarSupportModule = require(AvatarWorkshop.Utils.AvatarCompatibility.getAppliedExperienceAvatarSupport)
local GetInExperienceAvatarSettingsModule = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.getInExperienceAvatarSettings)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local UseIsDialogPreviewActiveModule = require(AvatarWorkshop.Hooks.useIsDialogPreviewActive)
local _ = require(AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel)
local DataStatus = DataHydrationModule.DataStatus
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function readInExperienceAvatarSettings()
	-- upvalues: GetInExperienceAvatarSettingsModule (copy)
	return GetInExperienceAvatarSettingsModule()
end

return function(Frame: Frame)
	-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (copy), UseIsDialogPreviewActiveModule (copy), ReactModule (copy), readInExperienceAvatarSettings (copy), UseSignalStateFunction (copy), GetExperienceAvatarSupportStoreModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), GetAppliedExperienceAvatarSupportModule (copy), FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule (copy), CreateExperienceAvatarSupportFilterModule (copy), CreateAvatarSettingsFilterModule (copy), DataStatus (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), FFlagAvatarWorkshopPreviewPanZoomModule (copy), FFlagAvatarWorkshopPreviewAnimationsModule (copy)
	local UseIsDialogPreviewActiveModuleResult = if FFlagAvatarWorkshopGamepadSupportModule then UseIsDialogPreviewActiveModule() else false
	local AvatarWorkshopPreviewGamepad = if FFlagAvatarWorkshopGamepadSupportModule and not UseIsDialogPreviewActiveModuleResult then "AvatarWorkshopPreviewGamepad" else nil
	local UseStateResult = ReactModule.useState(readInExperienceAvatarSettings)
	local UseSignalStateResult = UseSignalStateFunction(GetExperienceAvatarSupportStoreModule)
	local Support = UseSignalStateResult.getSupport()
	local UseSignalStateResult1 = UseSignalStateFunction(Support.status)
	local UseSignalStateResult2 = UseSignalStateFunction(Support.data)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagAvatarWorkshopCompatibilityWarningsModule (upval), GetAppliedExperienceAvatarSupportModule (upval), UseSignalStateResult2 (copy), FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule (upval)
		return if FFlagAvatarWorkshopCompatibilityWarningsModule then GetAppliedExperienceAvatarSupportModule(UseSignalStateResult2) elseif UseSignalStateResult2 and FFlagAvatarWorkshopDisableExperienceAvatarClassificationModule then {
			supportType = UseSignalStateResult2.supportType,
			forcedRigType = UseSignalStateResult2.forcedRigType
		} else UseSignalStateResult2
	end, { UseSignalStateResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy)
		UseSignalStateResult.fetch()
	end, { UseSignalStateResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CreateExperienceAvatarSupportFilterModule (upval), UseMemoResult (copy)
		return CreateExperienceAvatarSupportFilterModule(UseMemoResult)
	end, { UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: CreateAvatarSettingsFilterModule (upval), UseStateResult (copy)
		return CreateAvatarSettingsFilterModule(UseStateResult)
	end, { UseStateResult })
	local PreBuildFilters = Frame.preBuildFilters
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: PreBuildFilters (copy), UseMemoResult1 (copy), UseMemoResult2 (copy)
		local Copy = if PreBuildFilters then table.clone(PreBuildFilters) else {}
		table.insert(Copy, UseMemoResult1)
		table.insert(Copy, UseMemoResult2)
		
		return Copy
	end, { PreBuildFilters, UseMemoResult1, UseMemoResult2 })
	local IsUseSignalStateResultMatch: boolean = UseSignalStateResult1 == DataStatus.Ready or UseSignalStateResult1 == DataStatus.Failed
	
	return {
		previewProps = if IsUseSignalStateResultMatch then {
			avatarState = Frame.avatarState,
			preBuildFilters = UseMemoResult3,
			gamepadActionName = AvatarWorkshopPreviewGamepad,
			followsCategory = if FFlagAvatarWorkshopPreviewCategoryFocusModule then true else nil,
			pageData = if FFlagAvatarWorkshopPreviewCategoryFocusModule then Frame.pageData else nil,
			allowsPanZoom = if FFlagAvatarWorkshopPreviewPanZoomModule then true else nil,
			playsPreviewAnimations = if FFlagAvatarWorkshopPreviewAnimationsModule then true else nil,
			LayoutOrder = Frame.LayoutOrder
		} else nil,
		LayoutOrder = Frame.LayoutOrder,
		currentRigType = Frame.avatarState.rigType
	}
end