local Parent = script:FindFirstAncestor("SearchLanding").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local IconName = FoundationModule.Enums.IconName
local Callback = MemoByIdentityModule(function(p1)
	-- upvalues: IconName (copy)
	return {
		{
			id = "back",
			icon = IconName.ChevronLargeLeft,
			onActivated = p1.onCancel
		}
	}
end)

return function(p1)
	-- upvalues: UseViewModelModule (copy), FoundationModule (copy), TypedReactModule (copy), Callback (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	if UseViewModelModuleResult(ViewModel.isSpotlightContained) then
		return nil
	else
		local HeaderBar = FoundationModule.HeaderBar
		
		return TypedReactModule.createElement(FoundationModule.View, {
			testId = "ShellFoundationContainer.HeaderBar",
			Size = UDim2.new(1, 0, 0, UseViewModelModuleResult(ViewModel.headerHeight))
		}, {
			Bar = TypedReactModule.createElement(HeaderBar.Root, {
				testId = "SearchLandingHeader",
				spatialLayer = FoundationModule.Enums.SpatialLayer.Base
			}, {
				Leading = TypedReactModule.createElement(HeaderBar.Leading, nil, {
					Actions = TypedReactModule.createElement(HeaderBar.Actions, { actions = Callback(ViewModel) })
				}),
				Content = TypedReactModule.createElement(HeaderBar.Content, nil, {
					Field = TypedReactModule.createElement(FoundationModule.View, {
						tag = "size-full-1000 data-testid=SearchLandingFieldRoom"
					})
				})
			})
		})
	end
end