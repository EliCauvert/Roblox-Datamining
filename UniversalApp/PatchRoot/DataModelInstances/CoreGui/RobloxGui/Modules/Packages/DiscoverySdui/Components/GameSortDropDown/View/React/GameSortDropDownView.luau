local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Chip = FoundationModule.Chip
local Dropdown = FoundationModule.Dropdown
local Icon = {
	name = "icons/actions/truncationExpand_small",
	position = FoundationModule.Enums.IconPosition.Right
}

return TypedReactModule.memo(function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), Chip (copy), Icon (copy), Dropdown (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.shouldUsePeekView)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.selectedSortText)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.isSheetOpen)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.items)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.selectedSortId)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.width)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.maxHeight)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.instanceKey)
	
	return if UseViewModelModuleResultResult then TypedReactModule.createElement(Chip, {
		testId = "--game-sort-dropdown--control",
		icon = Icon,
		text = UseViewModelModuleResultResult1,
		isChecked = UseViewModelModuleResultResult2,
		onActivated = ViewModel.onOpenSheetMenu
	}) else TypedReactModule.createElement(Dropdown.Root, {
		label = "",
		testId = "--game-sort-dropdown",
		items = UseViewModelModuleResultResult3,
		value = UseViewModelModuleResultResult4,
		onItemChanged = ViewModel.onItemChanged,
		width = UseViewModelModuleResultResult5,
		maxHeight = UseViewModelModuleResultResult6,
		scrollingFrameRef = ViewModel.onMenuScroller,
		ref = ViewModel.onControlRef,
		key = UseViewModelModuleResultResult7
	})
end)