local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), UseImpressionsFrameModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.message)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.impressionStamp)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.layoutOrder)
	local UseTokensResult = UseTokensFunction()
	local UseImpressionsFrameModuleResult = UseImpressionsFrameModule(UseViewModelModuleResultResult1, 1, true)
	
	return if UseViewModelModuleResultResult == nil or UseViewModelModuleResultResult == "" then nil else TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-xy",
		LayoutOrder = UseViewModelModuleResultResult2
	}, {
		Text = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium text-wrap text-align-x-left",
			textStyle = UseTokensResult.Color.Content.Emphasis,
			Text = UseViewModelModuleResultResult,
			ref = UseImpressionsFrameModuleResult
		})
	})
end