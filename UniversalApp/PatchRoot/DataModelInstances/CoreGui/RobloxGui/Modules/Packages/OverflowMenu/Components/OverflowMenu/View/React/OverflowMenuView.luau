local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconButton = FoundationModule.IconButton
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local Menu = FoundationModule.Menu
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local View = FoundationModule.View

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), View (copy), IconButton (copy), FoundationModule (copy), IconSize (copy), ButtonVariant (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.isVisible)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.layoutOrder)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.anchorPoint)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.anchorPosition)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.hasOverflowButton)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.zIndex)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.buttonTag)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.buttonIconBackgroundStyle)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.buttonIcon)
	local UseViewModelModuleResultResult9 = UseViewModelModuleResult(ViewModel.isButtonCircular)
	local UseViewModelModuleResultResult10 = UseViewModelModuleResult(ViewModel.buttonIconSize)
	local UseViewModelModuleResultResult11 = UseViewModelModuleResult(ViewModel.buttonVariant)
	local UseViewModelModuleResultResult12 = UseViewModelModuleResult(ViewModel.isOpen)
	local UseViewModelModuleResultResult13 = UseViewModelModuleResult(ViewModel.popoverAlign)
	local UseViewModelModuleResultResult14 = UseViewModelModuleResult(ViewModel.menuItems)
	local UseViewModelModuleResultResult15 = UseViewModelModuleResult(ViewModel.popoverSide)
	local UseViewModelModuleResultResult16 = UseViewModelModuleResult(ViewModel.menuWidth)
	local UseRefResult = TypedReactModule.useRef(nil)
	
	if UseViewModelModuleResultResult then
		local HasUseViewModelModuleResultResult = UseViewModelModuleResultResult1 ~= nil
		local UseViewModelModuleResultResult17 = if HasUseViewModelModuleResultResult then nil else UseViewModelModuleResultResult2
		local UseViewModelModuleResultResult171 = if HasUseViewModelModuleResultResult then nil else UseViewModelModuleResultResult3
		local Element = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			MenuAnchor = if UseViewModelModuleResultResult4 then TypedReactModule.createElement(View, {
				AnchorPoint = UseViewModelModuleResultResult17,
				Position = UseViewModelModuleResultResult171,
				ZIndex = UseViewModelModuleResultResult5,
				tag = if UseViewModelModuleResultResult6 == nil then "auto-xy radius-circle" else UseViewModelModuleResultResult6,
				backgroundStyle = UseViewModelModuleResultResult7,
				ref = UseRefResult
			}, {
				IconButton = TypedReactModule.createElement(IconButton, {
					icon = UseViewModelModuleResultResult8 or FoundationModule.Enums.IconName.ThreeDotsHorizontal,
					isCircular = UseViewModelModuleResultResult9 == nil or UseViewModelModuleResultResult9,
					onActivated = ViewModel.onToggle,
					size = UseViewModelModuleResultResult10 or IconSize.Medium,
					variant = UseViewModelModuleResultResult11 or ButtonVariant.Utility
				})
			}) else TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				AnchorPoint = UseViewModelModuleResultResult17,
				Position = UseViewModelModuleResultResult171,
				Size = UDim2.fromScale(0, 0),
				ZIndex = UseViewModelModuleResultResult5,
				ref = UseRefResult
			}),
			OverflowMenu = if UseViewModelModuleResultResult12 then TypedReactModule.createElement(Menu, {
				testId = "--overflow-menu",
				align = UseViewModelModuleResultResult13 or PopoverAlign.End,
				isOpen = UseViewModelModuleResultResult12,
				items = UseViewModelModuleResultResult14,
				onPressedOutside = ViewModel.onClose,
				side = UseViewModelModuleResultResult15 or PopoverSide.Bottom,
				size = InputSize.Medium,
				width = UseViewModelModuleResultResult16,
				anchorRef = UseRefResult,
				ref = ViewModel.onTetheredRef
			}) else nil
		})
		
		return if HasUseViewModelModuleResultResult then TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = UseViewModelModuleResultResult1,
			Size = UDim2.fromScale(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY
		}, { Menu = Element }) else Element
	else
		return nil
	end
end