local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local ScrollFeedToTopModule = require(script.Parent.scrollFeedToTop)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local CursorType = FoundationModule.Enums.CursorType
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}
local config = { Selectable = true, SelectionOrder = 1000000 }
local Callback = MemoByIdentityModule(function(SelectionImageObject)
	return {
		Selectable = true,
		SelectionOrder = 1000000,
		SelectionImageObject = SelectionImageObject
	}
end)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), CursorType (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), config (copy), StateLayer (copy), ScrollFeedToTopModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseCursorResult = TypedFoundationHooksReactModule.useCursor(CursorType.RoundedRect)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		Size = UDim2.new(1, 0, 0, 70),
		LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder)
	}, {
		BackToTopButton = TypedReactModule.createElement(FoundationModule.View, {
			testId = "BackToTopButton",
			Size = UDim2.new(0.5, 0, 0, 30),
			Position = UDim2.new(0.25, 0, 0, 20),
			selection = if UseCursorResult then Callback(UseCursorResult) else config,
			stateLayer = StateLayer,
			onActivated = function()
				-- upvalues: ViewModel (copy), ScrollFeedToTopModule (upval)
				ViewModel.onActivated(ScrollFeedToTopModule)
			end
		}, {
			Label = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "text-body-large content-emphasis text-align-x-center",
				Text = UseViewModelModuleResult(ViewModel.text),
				Size = UDim2.fromScale(1, 1)
			})
		})
	})
end