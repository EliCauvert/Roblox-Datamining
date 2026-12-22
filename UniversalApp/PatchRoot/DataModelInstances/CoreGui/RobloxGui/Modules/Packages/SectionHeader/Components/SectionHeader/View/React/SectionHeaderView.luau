local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local ReactResult = require(Components.InfoIcon).react()
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult1 = require(Parent.TextIconRow.Components.TextIconRow).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local StateLayer = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}
local config = { Selectable = true }
local config1 = { Selectable = false }

return TypedReactModule.memo(function(p1)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), TypedReactModule (copy), ReactResult1 (copy), FoundationModule (copy), ReactResult (copy), StateLayer (copy), config (copy), config1 (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.content)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.titleRow)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.subtitleRow)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.hasInfoIcon)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.infoTooltip)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.rootTag)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.isTitleInteractable)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local VerticalGap = UseViewModelModuleResultResult.verticalGap or UseTokensResult.Gap.XXSmall
	local SideGap = UseViewModelModuleResultResult.sideGap or UseTokensResult.Gap.Small
	local t = {}
	
	if p1.title == nil and UseViewModelModuleResultResult1 ~= nil then
		t.Title = UseViewModelModuleResultResult1
	end
	if p1.subtitle == nil and UseViewModelModuleResultResult2 ~= nil then
		t.Subtitle = UseViewModelModuleResultResult2
	end
	local Elements = {}
	
	for i, value in t do
		Elements[i] = TypedReactModule.createElement(ReactResult1, {
			testIdPrefix = "--text-icon-row",
			rootTestId = value.testId,
			text = value.text,
			isRichText = value.isRichText,
			fontStyle = value.fontStyle,
			textColor = value.textColor,
			height = value.height,
			gap = value.gap,
			textFlexMode = value.textFlexMode,
			icon = value.icon,
			iconWidth = value.iconWidth,
			iconColor = value.iconColor,
			onActivated = value.onActivated,
			selectable = value.onActivated ~= nil
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		Position = UseViewModelModuleResultResult.position,
		AutomaticSize = UseViewModelModuleResultResult.automaticSize or Enum.AutomaticSize.Y,
		Size = UseViewModelModuleResultResult.size or UDim2.new(1, 0, 0, 0),
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder,
		ZIndex = UseViewModelModuleResultResult.zIndex,
		tag = UseViewModelModuleResultResult5
	}, {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, SideGap),
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = if UseViewModelModuleResultResult.iconAlign == "Top" then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Center
		}),
		LeftContentFrame = TypedReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			UIFlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink }),
			UIListLayout = TypedReactModule.createElement("UIListLayout", {
				HorizontalFlex = Enum.UIFlexAlignment.Fill,
				SortOrder = Enum.SortOrder.Name,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, VerticalGap),
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			ContentRow1 = if p1.title == nil and UseViewModelModuleResultResult1 == nil then nil elseif UseViewModelModuleResultResult6 or p1.title ~= nil then TypedReactModule.createElement(FoundationModule.View, {
				testId = "--section-header-title-press",
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				onActivated = if UseViewModelModuleResultResult6 then UseViewModelModuleResultResult.onTitleActivated else nil,
				stateLayer = StateLayer,
				selection = if UseViewModelModuleResultResult6 then config else config1
			}, {
				Title = if p1.title == nil then Elements.Title else p1.title
			}) else Elements.Title,
			ContentRow2 = if p1.subtitle == nil then if UseViewModelModuleResultResult2 == nil then nil else Elements.Subtitle else p1.subtitle
		}),
		IconArea = if p1.icon == nil then if UseViewModelModuleResultResult3 then TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, {
			InfoIcon = TypedReactModule.createElement(ReactResult, {
				tooltip = UseViewModelModuleResultResult4,
				onActivated = ViewModel.onInfoIconActivated,
				onAnchorRef = ViewModel.onInfoAnchorRef
			})
		}) else nil else TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, { Icon = p1.icon }),
		Right = if p1.right == nil then nil else TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 3, tag = "auto-xy" }, { Right = p1.right })
	})
end)