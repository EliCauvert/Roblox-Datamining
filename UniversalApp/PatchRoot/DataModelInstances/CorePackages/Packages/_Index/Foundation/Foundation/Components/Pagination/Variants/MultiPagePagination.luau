local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseChipVariantsModule = require(Foundation.Components.Chip.useChipVariants)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local ChipVariantModule = require(Foundation.Enums.ChipVariant)
local PaginationSizeModule = require(Foundation.Enums.PaginationSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local EllipsisModule = require(script.Parent.Parent.Nav.Ellipsis)
local PageNumberSlotModule = require(script.Parent.Parent.Nav.PageNumberSlot)
local PaginationSlotsUtilsModule = require(script.Parent.Parent.paginationSlotsUtils)
local PaginationUtilsModule = require(script.Parent.Parent.paginationUtils)
local UsePaginationAnimatedHighlightModule = require(script.Parent.Parent.usePaginationAnimatedHighlight)
local UsePaginationNavModule = require(script.Parent.Parent.usePaginationNav)
local config = {
	hasFirstLastButtons = false,
	testId = "--foundation-pagination",
	size = PaginationSizeModule.Medium
}
local list = {
	function(Entry): UDim2
		return UDim2.fromOffset(Entry[1], Entry[2])
	end,
	function(XOffset): UDim2
		return UDim2.fromOffset(XOffset, 0)
	end,
	{ Selectable = false }
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), PaginationSlotsUtilsModule (copy), ReactModule (copy), UsePaginationNavModule (copy), UsePaginationAnimatedHighlightModule (copy), PaginationSizeModule (copy), ChipSizeModule (copy), UseChipVariantsModule (copy), ChipVariantModule (copy), EllipsisModule (copy), PageNumberSlotModule (copy), PaginationUtilsModule (copy), list (copy), ViewModule (copy)
	local WithDefaultsModuleResult = nil
	local Size = nil
	local UseMemoResult = nil
	local UseStateResult1 = nil
	local UsePaginationNavModuleResult = nil
	local UseRefResult = nil
	local UseMemoResult1 = nil
	local PageSlotId = nil
	local UsePaginationAnimatedHighlightModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Size = WithDefaultsModuleResult.size
	local UseTokensModuleResult = UseTokensModule()
	local IsPageBelow = WithDefaultsModuleResult.page <= 1
	local IsCountBelow = WithDefaultsModuleResult.count <= WithDefaultsModuleResult.page
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PaginationSlotsUtilsModule (upval), WithDefaultsModuleResult (ref)
		return PaginationSlotsUtilsModule.getVisiblePageSlots(WithDefaultsModuleResult.page, WithDefaultsModuleResult.count)
	end, {
		WithDefaultsModuleResult.page,
		WithDefaultsModuleResult.count
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	UseStateResult1 = UseStateResult
	UsePaginationNavModuleResult = UsePaginationNavModule(WithDefaultsModuleResult, {
		hasFirstLastButtons = WithDefaultsModuleResult.hasFirstLastButtons,
		currentPage = WithDefaultsModuleResult.page,
		pageSlots = UseMemoResult,
		disabledState = {
			isBackDisabled = IsPageBelow,
			isFirstDisabled = IsPageBelow,
			isForwardDisabled = IsCountBelow,
			isLastDisabled = IsCountBelow
		}
	}, UseStateResult2)
	local CResultEntry: () -> any = CResult[2]
	local CResultEntry1 = CResult[3]
	
	if CResult[1] ~= UseStateResult then
		CResultEntry = function()
			-- upvalues: UseStateResult1 (ref)
			return UseStateResult1
		end
		
		CResultEntry1 = { UseStateResult1 }
		CResult[1] = UseStateResult
		CResult[2] = CResultEntry
		CResult[3] = CResultEntry1
	end
	ReactModule.useImperativeHandle(p2, CResultEntry, CResultEntry1)
	UseRefResult = ReactModule.useRef(nil)
	UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (ref), PaginationSlotsUtilsModule (upval), UsePaginationNavModuleResult (ref)
		local Refs = {}
		
		for _, value in UseMemoResult do
			if value ~= "ellipsis" then
				local PageSlotId = PaginationSlotsUtilsModule.getPageSlotId(value)
				Refs[PageSlotId] = UsePaginationNavModuleResult.selection.getSlotBindings(PageSlotId).ref
			end
		end
		return Refs
	end, { UseMemoResult, UsePaginationNavModuleResult.selection })
	PageSlotId = PaginationSlotsUtilsModule.getPageSlotId(WithDefaultsModuleResult.page)
	UsePaginationAnimatedHighlightModuleResult = UsePaginationAnimatedHighlightModule(PageSlotId, UseRefResult, UseMemoResult1, Size, UseMemoResult)
	local UseChipVariantsModuleResult = UseChipVariantsModule(UseTokensModuleResult, if Size == PaginationSizeModule.Small then ChipSizeModule.Small else ChipSizeModule.Medium, ChipVariantModule.Utility, true, false, false)
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (ref), ReactModule (upval), EllipsisModule (upval), Size (ref), WithDefaultsModuleResult (ref), PaginationSlotsUtilsModule (upval), UsePaginationNavModuleResult (ref), PageNumberSlotModule (upval)
		local Elements = {}
		
		for LayoutOrder, Page in UseMemoResult do
			if Page == "ellipsis" then
				Elements[if LayoutOrder == 2 then "ellipsis-leading" else "ellipsis-trailing"] = ReactModule.createElement(EllipsisModule, {
					slotSize = Size,
					LayoutOrder = LayoutOrder,
					testId = `{WithDefaultsModuleResult.testId}--ellipsis-{LayoutOrder}`
				})
			else
				local PageSlotId = PaginationSlotsUtilsModule.getPageSlotId(Page)
				local SlotBindings = UsePaginationNavModuleResult.selection.getSlotBindings(PageSlotId)
				Elements[`Page-{Page}`] = ReactModule.createElement(PageNumberSlotModule, {
					slotSize = Size,
					isChecked = Page == WithDefaultsModuleResult.page,
					LayoutOrder = LayoutOrder,
					onPageActivated = WithDefaultsModuleResult.onActivated,
					page = Page,
					testId = `{WithDefaultsModuleResult.testId}--page-{Page}`,
					ref = UsePaginationNavModuleResult.selection.getSlotRef(PageSlotId),
					Selectable = SlotBindings.Selectable,
					NextSelectionLeft = SlotBindings.NextSelectionLeft,
					NextSelectionRight = SlotBindings.NextSelectionRight,
					NextSelectionUp = SlotBindings.NextSelectionUp,
					NextSelectionDown = SlotBindings.NextSelectionDown
				})
			end
		end
		return Elements
	end, {
		UseMemoResult, WithDefaultsModuleResult.page, Size,
		WithDefaultsModuleResult.testId, WithDefaultsModuleResult.onActivated,
		UsePaginationNavModuleResult.selection
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult1 (ref), PageSlotId (ref), UseRefResult (ref), UsePaginationAnimatedHighlightModuleResult (ref)
		local UseMemoResultEntry = UseMemoResult1[PageSlotId]
		
		if UseMemoResultEntry and UseMemoResultEntry.current and UseRefResult.current then
			UsePaginationAnimatedHighlightModuleResult.updateHighlight(UseMemoResultEntry, true)
		end
	end, {
		PageSlotId,
		UseMemoResult1,
		UsePaginationAnimatedHighlightModuleResult.updateHighlight
	})
	local CreateLayoutFunction = UsePaginationNavModuleResult.createLayout
	local config1 = {
		LayoutOrder = 2,
		tag = "auto-xy",
		testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--pages",
		ref = UseRefResult
	}
	local JsxResult = nil
	
	if PaginationUtilsModule.needsWidePageSlot(WithDefaultsModuleResult.page) then
		JsxResult = nil
	else
		local JoinBindingsResult = ReactModule.joinBindings({
			UsePaginationAnimatedHighlightModuleResult.highlightWidth,
			UsePaginationAnimatedHighlightModuleResult.activeItemHeight
		})
		local HighlightPosition = UsePaginationAnimatedHighlightModuleResult.highlightPosition
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			Active = false,
			tag = "radius-circle clip",
			backgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle,
			Size = JoinBindingsResult.map(JoinBindingsResult, list[1]),
			Position = HighlightPosition.map(HighlightPosition, list[2]),
			Visible = UsePaginationAnimatedHighlightModuleResult.isVisible,
			ZIndex = 1,
			selection = list[3],
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--active-page-highlight"
		})
	end
	local Packed = table.pack(CreateLayoutFunction(ReactCompilerRuntimeModule.jsx(ViewModule, config1, {
		ActivePageHighlight = JsxResult,
		PagesRow = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "row gap-xsmall auto-xy",
			LayoutOrder = 1,
			ZIndex = 2,
			onAbsoluteSizeChanged = UseResult
		}, UseMemoResult2)
	}), nil))
	
	return table.unpack(Packed, 1, Packed.n)
end))