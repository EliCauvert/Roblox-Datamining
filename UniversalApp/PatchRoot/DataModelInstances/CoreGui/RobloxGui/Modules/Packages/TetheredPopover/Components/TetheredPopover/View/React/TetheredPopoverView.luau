local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Popover = require(Parent.Foundation).Popover

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), Popover (copy)
	local ViewModel = p1.viewModel
	local IsOpen = UseViewModelModule(ViewModel)(ViewModel.isOpen)
	local Copy = table.clone(p1.contentProps or {})
	Copy.onPressedOutside = ViewModel.onClose
	Copy.ref = ViewModel.onTetheredRef
	
	return TypedReactModule.createElement(Popover.Root, { testId = "--tethered-popover", isOpen = IsOpen }, {
		Anchor = TypedReactModule.createElement(Popover.Anchor, nil, p1.renderAnchor(ViewModel.onToggle, IsOpen)),
		Content = TypedReactModule.createElement(Popover.Content, Copy, if p1.renderContent == nil then p1.children else p1.renderContent(ViewModel.onClose))
	})
end