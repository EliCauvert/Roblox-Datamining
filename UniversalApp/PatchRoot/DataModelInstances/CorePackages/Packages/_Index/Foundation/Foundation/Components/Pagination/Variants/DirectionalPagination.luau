local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ChipModule = require(Foundation.Components.Chip)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local ChipVariantModule = require(Foundation.Enums.ChipVariant)
local PaginationSizeModule = require(Foundation.Enums.PaginationSize)
local PaginationVariantModule = require(Foundation.Enums.PaginationVariant)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(script.Parent.MultiPagePagination)
local PaginationUtilsModule = require(script.Parent.Parent.paginationUtils)
local UsePaginationNavModule = require(script.Parent.Parent.usePaginationNav)
local config = {
	testId = "--foundation-pagination",
	size = PaginationSizeModule.Medium
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), PaginationVariantModule (copy), ReactModule (copy), UsePaginationNavModule (copy), PaginationUtilsModule (copy), ChipModule (copy), PaginationSizeModule (copy), ChipSizeModule (copy), ChipVariantModule (copy), ViewModule (copy), TextModule (copy)
	local WithDefaultsModuleResult = nil
	local Size = nil
	local IsVariantMatch = nil
	local UseStateResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Size = WithDefaultsModuleResult.size
	local Count = WithDefaultsModuleResult.count
	local IsHasFirstLastButtons: boolean = Count ~= nil and WithDefaultsModuleResult.hasFirstLastButtons == true
	IsVariantMatch = WithDefaultsModuleResult.variant == PaginationVariantModule.SinglePage
	local IsPageBelow: boolean = if WithDefaultsModuleResult.hasPreviousPage == nil then WithDefaultsModuleResult.page <= 1 else WithDefaultsModuleResult.hasPreviousPage ~= true
	local NoHasNextPage: boolean = if Count == nil then WithDefaultsModuleResult.hasNextPage == nil or WithDefaultsModuleResult.hasNextPage ~= true else Count <= WithDefaultsModuleResult.page
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	UseStateResult1 = UseStateResult
	local UsePaginationNavModuleResult = UsePaginationNavModule(WithDefaultsModuleResult, {
		hasFirstLastButtons = IsHasFirstLastButtons,
		currentPage = WithDefaultsModuleResult.page,
		disabledState = {
			isBackDisabled = IsPageBelow,
			isFirstDisabled = IsPageBelow,
			isForwardDisabled = NoHasNextPage,
			isLastDisabled = NoHasNextPage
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
	local Packed = table.pack(UsePaginationNavModuleResult.createLayout((ReactModule.useMemo(function()
		-- upvalues: IsVariantMatch (ref), WithDefaultsModuleResult (ref), PaginationUtilsModule (upval), ReactModule (upval), ChipModule (upval), Size (ref), PaginationSizeModule (upval), ChipSizeModule (upval), ChipVariantModule (upval), ViewModule (upval), TextModule (upval)
		if IsVariantMatch then
			local Text = tostring(WithDefaultsModuleResult.page)
			
			return if PaginationUtilsModule.needsWidePageSlot(WithDefaultsModuleResult.page) then ReactModule.createElement(ChipModule, {
				LayoutOrder = 2,
				isChecked = false,
				isDisabled = true,
				onActivated = function() end,
				size = if Size == PaginationSizeModule.Small then ChipSizeModule.Small else ChipSizeModule.Medium,
				testId = `{WithDefaultsModuleResult.testId}--page-label`,
				text = Text,
				variant = ChipVariantModule.Utility
			}) else ReactModule.createElement(ViewModule, {
				LayoutOrder = 2,
				tag = PaginationUtilsModule.getCircularSlotTag(Size),
				testId = `{WithDefaultsModuleResult.testId}--page-label`
			}, {
				Text = ReactModule.createElement(TextModule, {
					LayoutOrder = 1,
					Text = Text,
					tag = PaginationUtilsModule.getPageLabelTag(Size)
				})
			})
		else
			return nil
		end
	end, {
		IsVariantMatch,
		WithDefaultsModuleResult.page,
		Size,
		WithDefaultsModuleResult.testId
	}))))
	
	return table.unpack(Packed, 1, Packed.n)
end))