-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local SafeFlagsModule = require(script:FindFirstAncestor("Foundation").Parent.SafeFlags)
local FoundationEducationalTooltipRefresh = SafeFlagsModule.createGetFFlag("FoundationEducationalTooltipRefresh3")()
local v1 = SafeFlagsModule.createGetFFlag("FoundationSliderRebuild2")()
local FoundationSliderAutoSizeFix = v1 and SafeFlagsModule.createGetFFlag("FoundationSliderAutoSizeFix")()
local FoundationSliderCapture = SafeFlagsModule.createGetFFlag("FoundationSliderCapture")() or FoundationSliderAutoSizeFix
local v2 = FoundationSliderCapture and v1

return {
	FoundationUsePath2DSpinner = SafeFlagsModule.createGetFFlag("FoundationUsePath2DSpinner")(),
	FoundationDisableTokenScaling = SafeFlagsModule.createGetFFlag("FoundationDisableTokenScaling2")(),
	FoundationBaseMenuContentSizing = SafeFlagsModule.createGetFFlag("FoundationBaseMenuContentSizing")(),
	FoundationViewMemoizationChanges = SafeFlagsModule.createGetFFlag("FoundationViewMemoizationChanges")(),
	FoundationWidgetManagerSnapshotFlush = SafeFlagsModule.createGetFFlag("FoundationWidgetManagerSnapshotFlush")(),
	FoundationSegmentedControlBeta = SafeFlagsModule.createGetFFlag("FoundationSegmentedControlBeta")(),
	FoundationPopoverPluginAnchorRefresh = SafeFlagsModule.createGetFFlag("FoundationPopoverPluginAnchorRefresh")(),
	FoundationPopoverContentAnchorFix = SafeFlagsModule.createGetFFlag("FoundationPopoverContentAnchorFix")(),
	FoundationPopoverRecomputeContentSize = SafeFlagsModule.createGetFFlag("FoundationPopoverRecomputeContentSize")(),
	FoundationProviderStableEmptyTable = SafeFlagsModule.createGetFFlag("FoundationProviderStableEmptyTable")(),
	FoundationPluginShadowSize = SafeFlagsModule.createGetFFlag("FoundationPluginShadowSize")(),
	FoundationRemoveDeprecatedSemanticTokens = SafeFlagsModule.createGetFFlag("FoundationRemoveDeprecatedSemanticTokens")(),
	FoundationFixTabsFitGap = SafeFlagsModule.createGetFFlag("FoundationFixTabsFitGap")(),
	FoundationSliderRebuild = v2,
	FoundationAlertUseLink = SafeFlagsModule.createGetFFlag("FoundationAlertUseLink")(),
	FoundationBadgeOverMediaAdaptive = SafeFlagsModule.createGetFFlag("FoundationBadgeOverMediaAdaptive")(),
	FoundationBottomSheetInternalBackdrop = SafeFlagsModule.createGetFFlag("FoundationBottomSheetInternalBackdrop")(),
	FoundationCenterSheetInternalBackdrop = SafeFlagsModule.createGetFFlag("FoundationCenterSheetInternalBackdrop")(),
	FoundationDevOnlyPropAsserts = SafeFlagsModule.createGetFFlag("FoundationDevOnlyPropAsserts")(),
	FoundationDialogInternalBackdrop = SafeFlagsModule.createGetFFlag("FoundationDialogInternalBackdrop")(),
	FoundationEducationalTooltipBodyOnlyContentLayout = FoundationEducationalTooltipRefresh and SafeFlagsModule.createGetFFlag("FoundationEducationalTooltipBodyOnlyContentLayout")(),
	FoundationEducationalTooltipRefresh = FoundationEducationalTooltipRefresh,
	FoundationSideSheetInternalBackdrop = SafeFlagsModule.createGetFFlag("FoundationSideSheetInternalBackdrop")(),
	FoundationInternalNoticeUseLink = SafeFlagsModule.createGetFFlag("FoundationInternalNoticeUseLink")(),
	FoundationNumberInputScrubEndedAlone = SafeFlagsModule.createGetFFlag("FoundationNumberInputScrubEndedAlone")(),
	FoundationSideSheetInternalDrawer = SafeFlagsModule.createGetFFlag("FoundationSideSheetInternalDrawer")(),
	FoundationBottomSheetKeepsSnapPoint = SafeFlagsModule.createGetFFlag("FoundationBottomSheetKeepsSnapPoint")(),
	FoundationFloatingElevationLayer = SafeFlagsModule.createGetFFlag("FoundationFloatingElevationLayer")(),
	FoundationHeaderBarSlotSizing = SafeFlagsModule.createGetFFlag("FoundationHeaderBarSlotSizing")(),
	FoundationMetadataTruncateFallback = SafeFlagsModule.createGetFFlag("FoundationMetadataTruncateFallback")(),
	FoundationPopoverPluginPoolReclaim = SafeFlagsModule.createGetFFlag("FoundationPopoverPluginPoolReclaim")(),
	FoundationScreenRegionProvider = SafeFlagsModule.createGetFFlag("FoundationScreenRegionProvider")(),
	FoundationSharedViewportBreakpoint = SafeFlagsModule.createGetFFlag("FoundationSharedViewportBreakpoint")(),
	FoundationColorPickerSliderRebuild = SafeFlagsModule.createGetFFlag("FoundationColorPickerSliderRebuild")(),
	FoundationPopoverClampOffscreenAnchor = SafeFlagsModule.createGetFFlag("FoundationPopoverClampOffscreenAnchor")(),
	FoundationSliderSharedPieces = v2 and SafeFlagsModule.createGetFFlag("FoundationSliderSharedPieces")(),
	FoundationNumberInputBetterFormatting = SafeFlagsModule.createGetFFlag("FoundationNumberInputBetterFormatting")(),
	FoundationPopoverPluginSettleRenders = SafeFlagsModule.createGetFFlag("FoundationPopoverPluginSettleRenders")(),
	FoundationScrimLayerPixelSnap = SafeFlagsModule.createGetFFlag("FoundationScrimLayerPixelSnap")(),
	FoundationCenterSheetOverlayShadow = SafeFlagsModule.createGetFFlag("FoundationCenterSheetOverlayShadow2")(),
	FoundationDialogOverlayShadow = SafeFlagsModule.createGetFFlag("FoundationDialogOverlayShadow2")(),
	FoundationInputSliderTypedValueSteps = SafeFlagsModule.createGetFFlag("FoundationInputSliderTypedValueSteps")(),
	FoundationShareTokenSets = SafeFlagsModule.createGetFFlag("FoundationShareTokenSets")(),
	FoundationInputSliderVariant = SafeFlagsModule.createGetFFlag("FoundationInputSliderVariant")(),
	FoundationAnimatedHighlightByOrientation = SafeFlagsModule.createGetFFlag("FoundationAnimatedHighlightByOrientation")(),
	FoundationCardActionAffordance = SafeFlagsModule.createGetFFlag("FoundationCardActionAffordance")(),
	FoundationDeprecateCloseAffordance = SafeFlagsModule.createGetFFlag("FoundationDeprecateCloseAffordance")(),
	FoundationNavigationRailPixelSnap = SafeFlagsModule.createGetFFlag("FoundationNavigationRailPixelSnap")(),
	FoundationSliderSharedCapture = SafeFlagsModule.createGetFFlag("FoundationSliderSharedCapture")(),
	FoundationCardSideMediaAspectRatio = SafeFlagsModule.createGetFFlag("FoundationCardSideMediaAspectRatio")(),
	FoundationTileIconMatchHandoff = SafeFlagsModule.createGetFFlag("FoundationTileIconMatchHandoff")(),
	FoundationSliderAutoSizeFix = FoundationSliderAutoSizeFix,
	FoundationSliderCapture = FoundationSliderCapture
}