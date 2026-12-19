local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SquadsPlayControlModule = require(script.Parent.SquadsPlayControl)
local ReactResult = require(script:FindFirstAncestor("Components").PopForcePicker).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local IconName = FoundationModule.Enums.IconName
local Frozen = table.freeze({
	play = IconName.PlayLarge,
	playXLarge = IconName.PlayXlarge,
	unavailable = IconName.CircleSlash,
	robux = IconName.Robux
})
local Frozen1 = table.freeze({
	XSmall = "size-full-600",
	Small = "size-full-800",
	Medium = "size-full-1000",
	Large = "size-full-1200"
})
local Frozen2 = table.freeze({
	XSmall = "size-600",
	Small = "size-800",
	Medium = "size-1000",
	Large = "size-1200"
})

local function renderButton(p1, p2, IsCompact, OnActivated, OnSquadsMenuActivated, Ref, LayoutOrder, Ref1)
	-- upvalues: Frozen (copy), TypedReactModule (copy), SquadsPlayControlModule (copy), Frozen1 (copy), Frozen2 (copy), FoundationModule (copy)
	if p1.isHidden then
		return nil
	end
	local ButtonSize = p2.buttonSize
	local ChildFillBehavior = p2.childFillBehavior
	local IsFill = p2.childFillBehavior == "Fill"
	local FrozenEntry = if p1.icon then Frozen[p1.icon] else nil
	local Element = nil
	
	if p1.isSquads then
		Element = TypedReactModule.createElement(SquadsPlayControlModule, {
			text = p1.text,
			icon = FrozenEntry,
			isDisabled = p1.isDisabled,
			isMenuDisabled = p1.isSquadsMenuDisabled,
			isCompact = IsCompact,
			size = ButtonSize,
			onActivated = OnActivated,
			onMenuActivated = OnSquadsMenuActivated
		})
	elseif p1.shouldShowSkeleton then
		local Frozen3 = if IsFill then Frozen1 else Frozen2
		Element = TypedReactModule.createElement(FoundationModule.View, {
			tag = `{Frozen3[p2.buttonSize] or Frozen3.Medium} radius-medium`,
			onActivated = OnActivated,
			ref = Ref
		}, {
			Skeleton = TypedReactModule.createElement(FoundationModule.Skeleton, { radius = FoundationModule.Enums.Radius.Medium })
		})
	else
		Element = if p1.isIconOnly then TypedReactModule.createElement(FoundationModule.IconButton, {
			icon = FrozenEntry,
			variant = p1.buttonVariant,
			size = ButtonSize,
			fillBehavior = ChildFillBehavior,
			isDisabled = p1.isDisabled,
			onActivated = OnActivated,
			ref = Ref
		}) else TypedReactModule.createElement(FoundationModule.Button, {
			icon = FrozenEntry,
			text = p1.text,
			variant = p1.buttonVariant,
			size = ButtonSize,
			fillBehavior = ChildFillBehavior,
			isDisabled = p1.isDisabled,
			isLoading = p1.isLoading,
			onActivated = OnActivated,
			ref = Ref
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		Size = UDim2.new(if IsFill then UDim.new(1, 0) else UDim.new(0, 0), UDim.new(0, 0)),
		LayoutOrder = LayoutOrder,
		ref = Ref1,
		tag = if IsFill then "auto-y row data-testid=PlayButtonView" else "auto-xy row data-testid=PlayButtonView"
	}, { Content = Element })
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), renderButton (copy), ReactResult (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.layout)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.secondary)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.tooltip)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.primary)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.isCompact)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.forcePicker)
	local Small = UseTokensFunction().Gap.Small
	local Width = UseViewModelModuleResultResult.width
	local UseRefResult = TypedReactModule.useRef(nil)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		Size = UDim2.new(if Width then UDim.new(Width.Scale, Width.Offset + UseViewModelModuleResultResult.widthGaps * Small) elseif UseViewModelModuleResultResult.isFill then UDim.new(1, 0) else UDim.new(0, 0), UDim.new(0, 0)),
		Position = UseViewModelModuleResultResult.position,
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder,
		tag = if Width == nil and not UseViewModelModuleResultResult.isFill then "auto-xy data-testid=PlayButtonView" else "auto-y data-testid=PlayButtonView"
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalFlex = if UseViewModelModuleResultResult.isFill then Enum.UIFlexAlignment.Fill else Enum.UIFlexAlignment.None,
			Padding = UDim.new(0, Small),
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		PlayButton = renderButton(UseViewModelModuleResultResult3, UseViewModelModuleResultResult, UseViewModelModuleResultResult4, ViewModel.onActivated, ViewModel.onSquadsMenuActivated, ViewModel.onPressTarget, 1, if UseViewModelModuleResultResult2 then UseRefResult else nil),
		SecondaryPlayButton = if UseViewModelModuleResultResult1 then renderButton(UseViewModelModuleResultResult1, UseViewModelModuleResultResult, UseViewModelModuleResultResult4, ViewModel.onSecondaryActivated, ViewModel.onSquadsMenuActivated, nil, 2) else nil,
		PopForcePicker = if UseViewModelModuleResultResult5 then TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 3, tag = "auto-xy" }, {
			Picker = TypedReactModule.createElement(ReactResult, { viewModel = UseViewModelModuleResultResult5 })
		}) else nil,
		EarlyAccessTooltip = if UseViewModelModuleResultResult2 then TypedReactModule.createElement(FoundationModule.EducationalTooltip, {
			isOpen = UseViewModelModuleResultResult2.isOpen,
			onClose = ViewModel.onTooltipClose,
			onPressedOutside = ViewModel.onTooltipClose,
			anchorRef = UseRefResult,
			title = UseViewModelModuleResultResult2.title,
			text = UseViewModelModuleResultResult2.text,
			side = FoundationModule.Enums.PopoverSide.Top,
			align = FoundationModule.Enums.PopoverAlign.Center
		}) else nil
	})
end