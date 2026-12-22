local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseAfterCommitModule = require(Parent.PageRuntime.View.React.useAfterCommit)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Callback = require(Parent.DesignTokens.memoByIdentity)(function(TransparencyBinding)
	return {
		transparencyBinding = TransparencyBinding,
		zIndex = 1e999
	}
end)

local function PlaceholderHost(p1)
	-- upvalues: UseBoundModule (copy), Callback (copy), TypedReactModule (copy), SduiNodeModule (copy)
	return TypedReactModule.createElement(SduiNodeModule, {
		node = p1.placeholder,
		props = Callback((UseBoundModule(p1.transparency)))
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), SduiNodeModule (copy), UseAfterCommitModule (copy), PlaceholderHost (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.shouldShowReal)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.real)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.forwardedProps)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.isPlaceholder)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.isPlaceholderMounted)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.placeholder)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.transparency)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.layoutOrder)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.zIndex)
	local Element = if UseViewModelModuleResultResult and UseViewModelModuleResultResult1 then TypedReactModule.createElement(SduiNodeModule, {
		node = UseViewModelModuleResultResult1,
		props = UseViewModelModuleResultResult2
	}) else nil
	local OnRealCommitted = ViewModel.onRealCommitted
	UseAfterCommitModule(OnRealCommitted, {
		UseViewModelModuleResultResult3,
		UseViewModelModuleResultResult4,
		OnRealCommitted
	})
	
	return TypedReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = UseViewModelModuleResultResult7,
		Size = UDim2.fromScale(1, 0),
		ZIndex = UseViewModelModuleResultResult8
	}, {
		Real = Element,
		Placeholder = if UseViewModelModuleResultResult4 and UseViewModelModuleResultResult5 then TypedReactModule.createElement(PlaceholderHost, {
			placeholder = UseViewModelModuleResultResult5,
			transparency = UseViewModelModuleResultResult6
		}) else nil
	})
end