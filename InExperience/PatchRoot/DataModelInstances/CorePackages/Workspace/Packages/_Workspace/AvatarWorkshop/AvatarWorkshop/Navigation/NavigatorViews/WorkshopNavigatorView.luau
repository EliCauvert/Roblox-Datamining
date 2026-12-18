local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local RoactNavigationModule = require(Parent.RoactNavigation)
local ReactModule = require(Parent.React)
local _ = require(AvatarWorkshop.Navigation.NavigationTypes)
local WorkshopWindowContextModule = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local HorizontalLayoutModule = require(AvatarWorkshop.Components.HorizontalLayout)
local VerticalLayoutModule = require(AvatarWorkshop.Components.VerticalLayout)
local TopBarModule = require(AvatarWorkshop.Components.TopBar)
local CurrentAvatarPreviewModule = require(AvatarWorkshop.Components.AvatarPreview.CurrentAvatarPreview)
local SaveAvatarFlowModule = require(AvatarWorkshop.Components.SaveAvatarFlow.SaveAvatarFlow)
local WorkshopFocusRootModule = require(AvatarWorkshop.Components.WorkshopFocusRoot)
local WorkshopToastHostModule = require(AvatarWorkshop.Components.WorkshopToastHost.WorkshopToastHost)
local ScreenTitlesModule = require(AvatarWorkshop.Constants.ScreenTitles)
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local UseAvatarCompatibilityModule = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local GetActiveLeafRouteModule = require(AvatarWorkshop.Navigation.getActiveLeafRoute)
local GetActiveRouteModule = require(AvatarWorkshop.Navigation.getActiveRoute)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local FFlagAvatarWorkshopPreviewCategoryFocusModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local UseWorkshopSessionCountersModule = require(AvatarWorkshop.Telemetry.useWorkshopSessionCounters)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local FFlagAvatarWorkshopAlignCloseRightModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopAlignCloseRight)
local FFlagAlignSideSheetWindowCloseRight1 = FFlagAlignSideSheetWindowCloseRight or FFlagAvatarWorkshopAlignCloseRightModule
local FFlagAvatarWorkshopCustomizeCloseButtonModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCustomizeCloseButton)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local SendUnifiedEventModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.sendUnifiedEvent) else nil
local UnifiedEventElementsModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.UnifiedEventElements) else nil
local FFlagAvatarWorkshopCustomizeCloseButtonModule1 = FFlagAvatarWorkshopAlignCloseRightModule and FFlagAvatarWorkshopCustomizeCloseButtonModule

local function withFocusRoot(GoBack, Content, RouteName, Element)
	-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (copy), ReactModule (copy), WorkshopFocusRootModule (copy), WorkshopToastHostModule (copy)
	return if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.createElement(WorkshopFocusRootModule, { onBack = GoBack, content = Content, pageKey = RouteName }, {
		Layout = Element,
		Toast = ReactModule.createElement(WorkshopToastHostModule)
	}) else Element
end

local function WorkshopLayout(p1)
	-- upvalues: ReactModule (copy), WorkshopWindowContextModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), UseAvatarCompatibilityModule (copy), GetActiveRouteModule (copy), FFlagAvatarWorkshopPreviewCategoryFocusModule (copy), GetActiveLeafRouteModule (copy), FFlagAlignSideSheetWindowCloseRight1 (copy), FFlagAvatarWorkshopCustomizeCloseButtonModule1 (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), SendUnifiedEventModule (copy), UnifiedEventElementsModule (copy), ScreensModule (copy), TelemetryModule (copy), TopBarModule (copy), ScreenTitlesModule (copy), RoactNavigationModule (copy), AvatarCompatibilityStateModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), withFocusRoot (copy), VerticalLayoutModule (copy), CurrentAvatarPreviewModule (copy), FoundationModule (copy), HorizontalLayoutModule (copy)
	local UseContextResult = ReactModule.useContext(WorkshopWindowContextModule)
	local UseAvatarCompatibilityModuleResult = if FFlagAvatarWorkshopCompatibilityWarningsModule then UseAvatarCompatibilityModule() else nil
	local Navigation = p1.navigation
	local ActiveRouteModule = GetActiveRouteModule(Navigation)
	local RouteName = ActiveRouteModule.routeName
	local RouteName1 = Navigation.state.routes[1].routeName
	local v1 = nil
	
	if FFlagAvatarWorkshopPreviewCategoryFocusModule then
		local Params = GetActiveLeafRouteModule(Navigation.state).params
		v1 = { pageData = if Params then Params.pageData else nil }
	end
	local FFlagAvatarWorkshopCustomizeCloseButtonModule1_1 = FFlagAlignSideSheetWindowCloseRight1 and (not UseContextResult.verticalLayout and (FFlagAvatarWorkshopCustomizeCloseButtonModule1 or RouteName == RouteName1))
	local OnCloseFunction = UseContextResult.onClose
	
	local function goBack()
		-- upvalues: RouteName (copy), RouteName1 (copy), OnCloseFunction (copy), Navigation (copy)
		if RouteName == RouteName1 then
			OnCloseFunction()
			
			return
		else
			Navigation.navigate(RouteName1)
		end
	end
	
	local UseResult = if FFlagAvatarWorkshopUnifiedEventsModule then ReactModule.useCallback(function()
		-- upvalues: SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), RouteName (copy), ScreensModule (upval), TelemetryModule (upval), OnCloseFunction (copy)
		SendUnifiedEventModule(UnifiedEventElementsModule.CLOSE_BUTTON, {
			view = if RouteName == ScreensModule.Workshop.Customize then TelemetryModule.Views.Customize else TelemetryModule.Views.YourAvatars
		})
		OnCloseFunction()
	end, { OnCloseFunction, RouteName }) else nil
	local Element = ReactModule.createElement(TopBarModule, {
		titleKey = ScreenTitlesModule[RouteName],
		onClose = if FFlagAvatarWorkshopUnifiedEventsModule then UseResult else OnCloseFunction,
		onBack = if RouteName == RouteName1 then nil else goBack,
		hideClose = if FFlagAlignSideSheetWindowCloseRight1 then FFlagAvatarWorkshopCustomizeCloseButtonModule1_1 else nil
	})
	local Element1 = ReactModule.createElement(RoactNavigationModule.RobloxSwitchView, p1)
	local Descriptor = p1.descriptors[ActiveRouteModule.key]
	local Options = if Descriptor then Descriptor.options else nil
	local ActionBar = if Options then Options.actionBar else nil
	local IsStateMatch: boolean = FFlagAvatarWorkshopCompatibilityWarningsModule and (UseAvatarCompatibilityModuleResult ~= nil and UseAvatarCompatibilityModuleResult.state == AvatarCompatibilityStateModule.PresetAvatars)
	local Element2 = if ActionBar and not IsStateMatch then ReactModule.createElement(ActionBar) else nil
	local Content = nil
	local Ref = nil
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		Content, Ref = ReactModule.useState(nil)
	end
	return if UseContextResult.verticalLayout then withFocusRoot(goBack, Content, RouteName, ReactModule.createElement(VerticalLayoutModule, {
		headerSlot = Element,
		topItemSlot = ReactModule.createElement(CurrentAvatarPreviewModule, v1),
		bottomItemSlot = ReactModule.createElement(FoundationModule.View, { tag = "size-full-full padding-top-xlarge", ref = Ref }, { Content = Element1 }),
		footerSlot = if Element2 then ReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y padding-top-medium padding-x-xlarge padding-bottom-large"
		}, { ActionBar = Element2 }) else nil
	})) else withFocusRoot(goBack, Content, RouteName, ReactModule.createElement(HorizontalLayoutModule, {
		headerSlot = Element,
		onClose = if FFlagAvatarWorkshopCustomizeCloseButtonModule1_1 then if FFlagAvatarWorkshopUnifiedEventsModule then UseResult else OnCloseFunction else nil,
		leftItemSlot = ReactModule.createElement(FoundationModule.View, { tag = "size-full-full", ref = Ref }, { Content = Element1 }),
		rightItemSlot = ReactModule.createElement(FoundationModule.View, { tag = "col size-full-full" }, {
			Preview = ReactModule.createElement(FoundationModule.View, { tag = "fill size-full-0", LayoutOrder = 1 }, {
				AvatarPreview = ReactModule.createElement(CurrentAvatarPreviewModule, v1)
			}),
			ActionBar = if Element2 then ReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y padding-medium",
				LayoutOrder = 2
			}, { ActionBar = Element2 }) else nil
		})
	}))
end

return function(p1)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), UseWorkshopSessionCountersModule (copy), GetActiveRouteModule (copy), ReactModule (copy), FoundationModule (copy), WorkshopLayout (copy), SaveAvatarFlowModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), WorkshopToastHostModule (copy)
	if FFlagAvatarWorkshopTelemetryModule then
		UseWorkshopSessionCountersModule(GetActiveRouteModule(p1.navigation).routeName)
	end
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full-full" }, {
		Layout = ReactModule.createElement(WorkshopLayout, p1),
		SaveAvatarFlow = ReactModule.createElement(SaveAvatarFlowModule),
		Toast = if FFlagAvatarWorkshopGamepadSupportModule then nil else ReactModule.createElement(WorkshopToastHostModule)
	})
end