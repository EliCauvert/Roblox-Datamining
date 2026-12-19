local Parent = script:FindFirstAncestor("GameFilters").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)
local Chip = FoundationModule.Chip
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local Icon = {
	name = "icons/actions/truncationExpand_small",
	position = FoundationModule.Enums.IconPosition.Right
}

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), UseImpressionsFrameModule (copy), TypedReactModule (copy), FoundationModule (copy), Chip (copy), Icon (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.impressionIndex)
	local UseImpressionsFrameModuleResult = UseImpressionsFrameModule(UseViewModelModuleResult(ViewModel.impressionStamp), UseViewModelModuleResult(ViewModel.impressionIndex), true)
	local OnDropdownRefFunction = ViewModel.onDropdownRef
	local OnChipRefFunction = ViewModel.onChipRef
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseImpressionsFrameModuleResult (copy), OnDropdownRefFunction (copy)
		UseImpressionsFrameModuleResult(p2)
		OnDropdownRefFunction(p2)
	end, { UseImpressionsFrameModuleResult, OnDropdownRefFunction })
	local UseResult1 = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseImpressionsFrameModuleResult (copy), OnChipRefFunction (copy)
		UseImpressionsFrameModuleResult(p2)
		OnChipRefFunction(p2)
	end, { UseImpressionsFrameModuleResult, OnChipRefFunction })
	
	return if UseViewModelModuleResult(ViewModel.shouldUsePeekView) then TypedReactModule.createElement(Chip, {
		testId = "--game-filter-pill--control",
		icon = Icon,
		text = UseViewModelModuleResult(ViewModel.text),
		isChecked = UseViewModelModuleResult(ViewModel.isHighlighted),
		onActivated = ViewModel.onOpenSheetMenu,
		ref = UseResult1,
		LayoutOrder = UseViewModelModuleResultResult
	}) else TypedReactModule.createElement(FoundationModule.Dropdown.Root, {
		label = "",
		testId = "--game-filter-pill",
		items = UseViewModelModuleResult(ViewModel.dropdownItems),
		value = UseViewModelModuleResult(ViewModel.dropdownValue),
		onItemChanged = ViewModel.onDropdownItemChanged,
		width = UDim.new(0, 260 * UseTokensResult.Config.UI.Scale),
		maxHeight = UseViewModelModuleResult(ViewModel.dropdownMaxHeight),
		size = FoundationModule.Enums.InputSize.Small,
		scrollingFrameRef = ViewModel.onMenuScroller,
		ref = UseResult,
		LayoutOrder = UseViewModelModuleResultResult,
		key = UseViewModelModuleResult(ViewModel.instanceKey)
	})
end