-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local PeoplePickerEmptyStateModule = require(script.Parent.PeoplePickerEmptyState)
local PeoplePickerVirtualizedListModule = require(script.Parent.PeoplePickerVirtualizedList)
local UsePeoplePickerListViewModelModule = require(script.Parent.usePeoplePickerListViewModel)
local _ = require(ShareSheet.Components.PeoplePicker.usePeoplePickerPagination)
local View = FoundationModule.View

return function(Frame)
	-- upvalues: UsePeoplePickerListViewModelModule (copy), ReactModule (copy), View (copy), PeoplePickerVirtualizedListModule (copy), PeoplePickerEmptyStateModule (copy)
	local UsePeoplePickerListViewModelModuleResult = UsePeoplePickerListViewModelModule(Frame)
	
	return ReactModule.createElement(View, {
		testId = "share-sheet-people-picker-list",
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.fromScale(1, 1)
	}, {
		List = ReactModule.createElement(PeoplePickerVirtualizedListModule, {
			scrollResetQuery = Frame.scrollResetQuery,
			items = UsePeoplePickerListViewModelModuleResult.items,
			onConversationActivated = Frame.onConversationActivated,
			paginationProps = Frame.paginationProps,
			skeletonCount = UsePeoplePickerListViewModelModuleResult.skeletonCount
		}),
		EmptyState = if UsePeoplePickerListViewModelModuleResult.shouldShowEmptyState then ReactModule.createElement(PeoplePickerEmptyStateModule, { testId = "share-sheet-people-picker-empty-state" }) else nil
	})
end