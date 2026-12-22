local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function _(Name, LayoutOrder)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Icon, {
		name = Name,
		size = FoundationModule.Enums.IconSize.Small,
		LayoutOrder = LayoutOrder
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), StateLayer (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local XOffset = UseViewModelModuleResult(ViewModel.width)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.shouldOpenProfile)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.thumbnail)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.displayName)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.isVerified)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.isRobloxSubscriber)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.isAvatarOnly)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.focusCursor)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.showMarks)
	
	return if UseViewModelModuleResultResult2 == nil then nil else TypedReactModule.createElement(FoundationModule.View, {
		Size = if UseViewModelModuleResultResult5 then nil else UDim2.fromOffset(XOffset, 0),
		tag = if UseViewModelModuleResultResult5 then "auto-xy row align-y-center data-testid=--topbar-user-info" else "auto-y shrink row align-y-center gap-small data-testid=--topbar-user-info",
		onActivated = if UseViewModelModuleResultResult then ViewModel.onActivated else nil,
		stateLayer = StateLayer,
		cursor = UseViewModelModuleResultResult6
	}, {
		Thumbnail = TypedReactModule.createElement(FoundationModule.Image, {
			tag = "size-900-900 radius-circle bg-shift-200 data-testid=--topbar-user-info-thumbnail",
			LayoutOrder = 1,
			Image = UseViewModelModuleResultResult1
		}),
		DisplayName = if UseViewModelModuleResultResult5 then nil else TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy shrink text-heading-small content-emphasis text-truncate-end text-align-x-left",
			LayoutOrder = 2,
			Text = UseViewModelModuleResultResult2
		}),
		Verified = if UseViewModelModuleResultResult3 and UseViewModelModuleResultResult7 and not UseViewModelModuleResultResult5 then TypedReactModule.createElement(FoundationModule.Icon, {
			LayoutOrder = 3,
			name = FoundationModule.Enums.IconName.VerifiedCheck,
			size = FoundationModule.Enums.IconSize.Small
		}) else nil,
		Subscriber = if UseViewModelModuleResultResult4 and UseViewModelModuleResultResult7 and not UseViewModelModuleResultResult5 then TypedReactModule.createElement(FoundationModule.Icon, {
			LayoutOrder = 4,
			name = FoundationModule.Enums.IconName.RobloxPlus,
			size = FoundationModule.Enums.IconSize.Small
		}) else nil
	})
end