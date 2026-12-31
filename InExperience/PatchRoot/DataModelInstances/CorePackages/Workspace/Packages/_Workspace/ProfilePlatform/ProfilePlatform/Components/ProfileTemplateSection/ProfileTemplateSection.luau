local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider
local FoundationModule = require(Parent.Foundation)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local ReactModule = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local _ = require(ProfilePlatform.Common.Enums)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UseDynamicSizeMarginModule = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local ProfileTemplateSectionsModule = require(script.Parent.profileTemplateSections)
local UseSectionTemplateModule = require(script.Parent.useSectionTemplate)
local _ = require(script.Parent.Types)
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local View = FoundationModule.View

local function useInputDataAsIs(p1)
	return p1
end

return ReactModule.memo(function(p1)
	-- upvalues: ProfileTemplateSectionsModule (copy), UseProfileJsonComponentModule (copy), ReactModule (copy), UseProfileWrapperContextModule (copy), useInputDataAsIs (copy), UseSectionTemplateModule (copy), IXPServiceWrapper (copy), UseProfileAnalyticsContextModule (copy), UseDynamicSizeMarginModule (copy), View (copy), CollectionLayoutStoreProvider (copy), SduiFeatureEntryPoint (copy), AppPage (copy)
	local ProfileTemplateSectionsModuleEntry = ProfileTemplateSectionsModule[p1.section]
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(p1.section)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ProfileTemplateSectionsModuleEntry (copy), UseProfileJsonComponentModuleResult (copy)
		return ProfileTemplateSectionsModuleEntry.getInputData(UseProfileJsonComponentModuleResult)
	end, {
		ProfileTemplateSectionsModuleEntry,
		UseProfileJsonComponentModuleResult
	})
	local ProfileId = UseProfileWrapperContextModule().profileId
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), ProfileTemplateSectionsModuleEntry (copy), ProfileId (copy)
		if UseMemoResult and ProfileTemplateSectionsModuleEntry.loadData then
			ProfileTemplateSectionsModuleEntry.loadData(UseMemoResult, ProfileId)
		end
	end, {
		ProfileTemplateSectionsModuleEntry,
		UseMemoResult,
		ProfileId
	})
	local InputData = (ProfileTemplateSectionsModuleEntry.useInputData or useInputDataAsIs)(UseMemoResult)
	local UseSectionTemplateModuleResult, UseSectionTemplateModuleResult2 = UseSectionTemplateModule({
		section = p1.section,
		robloxComponentType = ProfileTemplateSectionsModuleEntry.robloxComponentType,
		inputData = InputData
	})
	local HasUseSectionTemplateModuleResult: boolean = InputData ~= nil and UseSectionTemplateModuleResult ~= nil
	ReactModule.useEffect(function()
		-- upvalues: HasUseSectionTemplateModuleResult (copy), ProfileTemplateSectionsModuleEntry (copy), IXPServiceWrapper (upval)
		if HasUseSectionTemplateModuleResult and ProfileTemplateSectionsModuleEntry.ixpLayer then
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(ProfileTemplateSectionsModuleEntry.ixpLayer)
		end
	end, {
		ProfileTemplateSectionsModuleEntry,
		HasUseSectionTemplateModuleResult
	})
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseDynamicSizeMarginModuleResult, UseDynamicSizeMarginModuleResult2 = UseDynamicSizeMarginModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return {
			collectionPosition = p1.layoutOrder,
			profileSection = p1.section
		}
	end, { p1.layoutOrder, p1.section })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseProfileAnalyticsContextModuleResult (copy)
		return {
			scrollViewPositionChangedSignal = UseProfileAnalyticsContextModuleResult.scrollViewPositionChangedSignal
		}
	end, {
		UseProfileAnalyticsContextModuleResult.scrollViewPositionChangedSignal
	})
	
	return if InputData and UseSectionTemplateModuleResult then ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		padding = {
			left = UDim.new(0, UseDynamicSizeMarginModuleResult),
			right = UDim.new(0, UseDynamicSizeMarginModuleResult)
		},
		onAbsoluteSizeChanged = UseDynamicSizeMarginModuleResult2
	}, {
		Content = ReactModule.createElement(View, { tag = "size-full-0 auto-y", ref = UseStateResult2 }, {
			CollectionLayoutStoreProvider = ReactModule.createElement(CollectionLayoutStoreProvider, { container = UseStateResult }, {
				SduiFeatureEntryPoint = ReactModule.createElement(SduiFeatureEntryPoint, {
					shouldDisplayLoading = false,
					shouldDisplayError = false,
					appPage = AppPage.ProfilePlatform,
					configKey = UseSectionTemplateModuleResult2,
					additionalAnalyticsData = UseMemoResult1,
					extraLocalProps = UseMemoResult2
				})
			})
		})
	}) else nil
end)