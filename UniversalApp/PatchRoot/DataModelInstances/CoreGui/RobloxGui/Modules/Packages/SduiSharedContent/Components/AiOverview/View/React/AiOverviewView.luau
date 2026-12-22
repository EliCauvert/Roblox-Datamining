local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.AiOverview
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseExpansionHeightBindingModule = require(script.Parent.useExpansionHeightBinding)
local View = FoundationModule.View
local Chip = FoundationModule.Chip
local Divider = FoundationModule.Divider
local IconName = FoundationModule.Enums.IconName
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant

local function verticalLayout(Offset)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, Offset)
	})
end

local function slotElements(List, p1)
	-- upvalues: verticalLayout (copy), TypedReactModule (copy), SduiNodeModule (copy)
	local config = { Layout = verticalLayout(p1) }
	
	for i, Node in List do
		config[i] = TypedReactModule.createElement(SduiNodeModule, { node = Node })
	end
	return config
end

local function _(Node)
	-- upvalues: TypedReactModule (copy), SduiNodeModule (copy)
	return if Node == nil then nil else TypedReactModule.createElement(SduiNodeModule, { node = Node })
end

return function(p2)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), UseExpansionHeightBindingModule (copy), TypedReactModule (copy), View (copy), verticalLayout (copy), SduiNodeModule (copy), slotElements (copy), Divider (copy), Chip (copy), IconName (copy), ChipSize (copy), ChipVariant (copy)
	local ViewModel = p2.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.titleComponent)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.descriptionComponent)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.content)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.footer)
	local Y: number = UseViewModelModuleResult(ViewModel.compactHeight)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.headerGap)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.sectionGap)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.backgroundStyle)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.isCompact)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.shouldReserveCompactHeight)
	local UseViewModelModuleResultResult9 = UseViewModelModuleResult(ViewModel.useCompactViewport)
	local UseExpansionHeightBindingModuleResult = UseExpansionHeightBindingModule(UseViewModelModuleResult(ViewModel.targetViewportHeight), UseViewModelModuleResult(ViewModel.isExpanding), UseViewModelModuleResult(ViewModel.isReducedMotion), ViewModel.onExpansionComplete)
	local IsYAbove: boolean = Y ~= nil and Y > 0
	local UseResult = TypedReactModule.useCallback(function(Frame)
		-- upvalues: ViewModel (copy)
		ViewModel.onHeaderHeight(Frame.AbsoluteSize.Y)
	end, { ViewModel })
	local UseResult1 = TypedReactModule.useCallback(function(Frame)
		-- upvalues: ViewModel (copy)
		ViewModel.onContentHeight(Frame.AbsoluteSize.Y)
	end, { ViewModel })
	local HasUseViewModelModuleResultResult: boolean = UseViewModelModuleResultResult ~= nil or UseViewModelModuleResultResult1 ~= nil
	local HasUseViewModelModuleResultResult1: boolean = UseViewModelModuleResultResult2 ~= nil or UseViewModelModuleResultResult3 ~= nil
	
	return TypedReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		backgroundStyle = UseViewModelModuleResultResult6,
		LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder),
		sizeConstraint = if UseViewModelModuleResultResult8 and Y ~= nil then { MinSize = Vector2.new(0, Y) } else nil,
		testId = UseViewModelModuleResult(ViewModel.testId) or "--sdui-ai-overview"
	}, {
		Layout = verticalLayout(UseViewModelModuleResultResult5),
		Header = if HasUseViewModelModuleResultResult then TypedReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			onAbsoluteSizeChanged = if IsYAbove then UseResult else nil
		}, {
			Layout = verticalLayout(UseViewModelModuleResultResult4),
			Title = if UseViewModelModuleResultResult then TypedReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 1,
				testId = "--sdui-ai-overview-title"
			}, {
				Slot = if UseViewModelModuleResultResult == nil then nil else TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult })
			}) else nil,
			Description = if UseViewModelModuleResultResult1 then TypedReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 2,
				testId = "--sdui-ai-overview-description"
			}, {
				Slot = if UseViewModelModuleResultResult1 == nil then nil else TypedReactModule.createElement(SduiNodeModule, { node = UseViewModelModuleResultResult1 })
			}) else nil
		}) else nil,
		Body = if HasUseViewModelModuleResultResult1 then TypedReactModule.createElement(View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, {
			Viewport = TypedReactModule.createElement(View, {
				testId = "--sdui-ai-overview-viewport",
				tag = if UseViewModelModuleResultResult9 then "clip auto-none" else "no-clip auto-y",
				Size = if UseViewModelModuleResultResult9 then UseExpansionHeightBindingModuleResult.viewportSize else UDim2.fromScale(1, 0)
			}, {
				Content = TypedReactModule.createElement(View, {
					tag = "size-full-0 auto-y",
					onAbsoluteSizeChanged = if IsYAbove then UseResult1 else nil
				}, {
					Layout = verticalLayout(UseViewModelModuleResultResult5),
					Content = if UseViewModelModuleResultResult2 then TypedReactModule.createElement(View, {
						tag = "size-full-0 auto-y",
						LayoutOrder = 3,
						testId = "--sdui-ai-overview-content"
					}, (slotElements(UseViewModelModuleResultResult2, UseViewModelModuleResultResult5))) else nil,
					Footer = if UseViewModelModuleResultResult3 then TypedReactModule.createElement(View, {
						tag = "size-full-0 auto-y",
						LayoutOrder = 4,
						testId = "--sdui-ai-overview-footer"
					}, (slotElements(UseViewModelModuleResultResult3, UseViewModelModuleResultResult5))) else nil
				}),
				FadeOverlay = if UseViewModelModuleResultResult7 then TypedReactModule.createElement(View, {
					tag = "position-bottom-left anchor-bottom-left",
					ZIndex = 2,
					backgroundStyle = UseViewModelModuleResultResult6 or UseTokensResult.Color.Surface.Surface_0,
					Size = UseExpansionHeightBindingModuleResult.fadeSize
				}, {
					Gradient = TypedReactModule.createElement("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(1, 0)
						})
					})
				}) else nil
			})
		}) else nil,
		ToggleButton = if UseViewModelModuleResultResult7 then TypedReactModule.createElement(View, {
			tag = "row align-y-center gap-xsmall size-full-0 auto-y",
			LayoutOrder = 3
		}, {
			LeadingLine = TypedReactModule.createElement(View, { tag = "grow", LayoutOrder = 1 }, { Divider = TypedReactModule.createElement(Divider) }),
			ChipOutline = TypedReactModule.createElement(View, {
				tag = "auto-xy stroke-default radius-circle",
				LayoutOrder = 2
			}, {
				Chip = TypedReactModule.createElement(Chip, {
					testId = "--sdui-ai-overview-toggle",
					text = UseViewModelModuleResult(ViewModel.expandButtonText),
					trailing = IconName.ChevronLargeDown,
					size = ChipSize.Large,
					variant = ChipVariant.Utility,
					onActivated = ViewModel.onExpand
				})
			}),
			TrailingLine = TypedReactModule.createElement(View, { tag = "grow", LayoutOrder = 3 }, { Divider = TypedReactModule.createElement(Divider) })
		}) else nil
	})
end