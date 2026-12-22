local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CompositionRowModule = require(script.Parent.CompositionRow)
local HeaderArtLayerModule = require(script.Parent.HeaderArtLayer)
local HeaderActionSlotModule = require(script.Parent.HeaderActionSlot)
local ReturnAffordanceModule = require(script.Parent.ReturnAffordance)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local HeaderBar = FoundationModule.HeaderBar
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local IconName = FoundationModule.Enums.IconName
local config = {
	back = IconName.ChevronLargeLeft,
	close = IconName.X,
	navigationDrawer = IconName.ThreeBarsHorizontal
}
local Callback1 = MemoByIdentityModule(function(p1)
	-- upvalues: config (copy)
	local t = {}
	
	for Id, Icon in config do
		t[Id] = { { id = Id, icon = Icon, onActivated = p1.onLeading } }
	end
	return t
end)
local Callback = MemoByIdentityModule(function(List)
	-- upvalues: IconName (copy)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, {
			id = value.id,
			icon = IconName[value.icon],
			onActivated = value.onActivated
		})
	end
	return List1
end)

local function _(p2, p3): string
	local TextHeadingSmall: string = if p2 then "text-heading-small" else "text-heading-large"
	
	return if p3 then `auto-y {TextHeadingSmall} content-emphasis` else `shrink auto-xy {TextHeadingSmall} content-emphasis`
end

return function(p2)
	-- upvalues: UseViewModelModule (copy), UseBoundModule (copy), UseTokensFunction (copy), WholePixelsModule (copy), TypedReactModule (copy), ReturnAffordanceModule (copy), HeaderActionSlotModule (copy), FoundationModule (copy), HeaderBar (copy), Callback (copy), Callback1 (copy), HeaderArtLayerModule (copy), CompositionRowModule (copy)
	local ViewModel = p2.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.travel)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.frame)
	local Fills = UseViewModelModuleResultResult1.fills
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.bar)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.headerKey)
	local Callback2 = UseViewModelModuleResult(ViewModel.formOf)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.isFieldHidden)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.iconHeld)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.titleText)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.rows)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.items)
	local UseBoundModuleResult = UseBoundModule(UseViewModelModuleResultResult)
	local UseViewModelModuleResultResult9 = UseViewModelModuleResult(ViewModel.art)
	local WholePixelsModuleResult = WholePixelsModule(UseTokensFunction().Size.Size_1000)
	local MapResult = UseBoundModuleResult:map(function(p3)
		return if p3 then p3.framePosition else UDim2.new()
	end)
	local MapResult1 = UseBoundModuleResult:map(function(p3)
		return if p3 then p3.coverPosition else UDim2.new()
	end)
	local MapResult2 = UseBoundModuleResult:map(function(p3)
		return if p3 then p3.coverTransparency else 0
	end)
	
	if not UseViewModelModuleResultResult2.visible then
		return TypedReactModule.createElement(ReturnAffordanceModule, {
			place = UseViewModelModuleResultResult1.returnPlace,
			zIndex = p2.zIndex,
			onActivated = ViewModel.onReturn,
			frameRef = ViewModel.onFrameRef
		})
	end
	local HeaderBarWidgets = p2.headerBarWidgets
	local Shell = p2.shell
	local ContributionRenderers = p2.contributionRenderers
	local HeaderBelowRow = if ContributionRenderers then ContributionRenderers.headerBelowRow else nil
	local Subtab = if ContributionRenderers then ContributionRenderers.subtab else nil
	local HeaderKey = UseViewModelModuleResultResult2.headerKey
	local HeaderRouteName = UseViewModelModuleResultResult2.headerRouteName
	local LeadingAction = UseViewModelModuleResultResult2.leadingAction
	local EntryKey = UseViewModelModuleResultResult2.entryKey
	local Elements = {}
	local Element = nil
	local LayoutOrder = 0
	local TestId = nil
	local XOffset = nil
	
	for _, value in UseViewModelModuleResultResult8 do
		if value.kind == "action" and value.slot == "center" then
			if HeaderBarWidgets then
				local Action = value.action
				Element = TypedReactModule.createElement(HeaderActionSlotModule, {
					layoutOrder = 0,
					widget = HeaderBarWidgets.HeaderBarAction,
					action = Action,
					entryKey = EntryKey,
					headerKey = UseViewModelModuleResultResult3,
					form = Callback2(Action),
					shell = Shell,
					inlineSize = UDim2.new(0, UseViewModelModuleResultResult1.inlineSize.X.Offset, 0, WholePixelsModuleResult),
					frameRef = ViewModel.actionFrameRef(Action),
					isHidden = UseViewModelModuleResultResult4,
					testId = value.id
				})
			end
		elseif value.kind == "custom" then
			LayoutOrder += 1
			Elements[`custom{LayoutOrder}`] = TypedReactModule.createElement(FoundationModule.View, {
				tag = "auto-xy",
				LayoutOrder = LayoutOrder,
				testId = value.id
			}, {
				Actions = TypedReactModule.createElement(HeaderBar.Actions, { actions = Callback(value.custom) })
			})
		elseif value.kind == "action" and HeaderBarWidgets then
			local Action = value.action
			LayoutOrder += 1
			Elements[Action] = TypedReactModule.createElement(HeaderActionSlotModule, {
				widget = HeaderBarWidgets.HeaderBarAction,
				action = Action,
				entryKey = EntryKey,
				headerKey = UseViewModelModuleResultResult3,
				form = Callback2(Action),
				shell = Shell,
				layoutOrder = LayoutOrder,
				heldSize = UseViewModelModuleResultResult5[Action],
				frameRef = ViewModel.actionFrameRef(Action),
				testId = value.id,
				formWidth = if value.max == nil or value.min >= value.max then nil else value.width
			})
		elseif value.kind == "title" then
			TestId = value.id
			XOffset = if UseViewModelModuleResultResult2.titleAlignment == "center" then nil else math.min(value.width, UseViewModelModuleResultResult1.titleCap)
		end
	end
	local Element1 = nil
	if UseViewModelModuleResultResult2.titleWidget and HeaderBarWidgets then
		Element1 = TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2, testId = TestId }, {
			Widget = TypedReactModule.createElement(HeaderBarWidgets.TitleWidget, {
				widget = UseViewModelModuleResultResult2.titleWidget,
				entryKey = EntryKey,
				shell = Shell
			})
		})
	elseif UseViewModelModuleResultResult6 then
		local IsNotNone = LeadingAction ~= "none"
		local HasXOffset = XOffset ~= nil
		local TextHeadingSmall: string = if IsNotNone then "text-heading-small" else "text-heading-large"
		Element1 = TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 2,
			TextWrapped = false,
			Text = UseViewModelModuleResultResult6,
			tag = if HasXOffset then `auto-y {TextHeadingSmall} content-emphasis` else `shrink auto-xy {TextHeadingSmall} content-emphasis`,
			Size = if XOffset == nil then nil else UDim2.fromOffset(XOffset, 0),
			testId = TestId,
			TextTruncate = Enum.TextTruncate.AtEnd
		}, {
			Cap = if UseViewModelModuleResultResult2.titleAlignment == "center" then TypedReactModule.createElement("UISizeConstraint", {
				MaxSize = Vector2.new(UseViewModelModuleResultResult1.titleCap, 1e999)
			}) else nil
		})
	else
		Element1 = nil
	end
	local Element2 = if UseViewModelModuleResultResult2.titleAlignment == "leading" then Element1 else nil
	local Element3 = if LeadingAction == "none" then nil else TypedReactModule.createElement(HeaderBar.Actions, {
		LayoutOrder = 1,
		actions = Callback1(ViewModel)[LeadingAction]
	})
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "AppTopBar",
		tag = if Fills then nil else "bg-surface-0",
		backgroundStyle = if Fills then Fills.headerClear else nil,
		ref = ViewModel.onFrameRef,
		Position = MapResult,
		Size = UseViewModelModuleResultResult1.frameSize,
		ZIndex = p2.zIndex
	}, {
		Art = if UseViewModelModuleResultResult9 then TypedReactModule.createElement(HeaderArtLayerModule, {
			viewModel = ViewModel,
			art = UseViewModelModuleResultResult9,
			cornerRadius = if Fills then Fills.windowRadius else nil
		}) else nil,
		BelowRow = if HeaderBelowRow and UseViewModelModuleResultResult7.hasBelowRow then TypedReactModule.createElement(FoundationModule.View, {
			testId = "HeaderBelowRowSlot",
			Position = UseViewModelModuleResultResult1.belowRowPosition,
			Size = UseViewModelModuleResultResult1.belowRowSize
		}, {
			Contribution = TypedReactModule.createElement(HeaderBelowRow)
		}) else nil,
		StatusBarCover = if UseViewModelModuleResultResult7.subtab then if Fills then TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 2,
			Position = MapResult1,
			Size = UseViewModelModuleResultResult1.coverSize
		}, {
			Cover = TypedReactModule.createElement(FoundationModule.View, {
				testId = "HeaderStatusBarCover",
				backgroundStyle = Fills.panel,
				BackgroundTransparency = if UseViewModelModuleResultResult9 then MapResult2 else nil,
				Size = UseViewModelModuleResultResult1.coverSize + UDim2.fromOffset(0, Fills.windowRadius)
			}, {
				Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, Fills.windowRadius) })
			})
		}) else TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-surface-0",
			ZIndex = 2,
			testId = "HeaderStatusBarCover",
			Position = MapResult1,
			BackgroundTransparency = if UseViewModelModuleResultResult9 then MapResult2 else nil,
			Size = UseViewModelModuleResultResult1.coverSize
		}) else nil,
		TopInsetCover = if UseViewModelModuleResultResult7.hasInsetCover and UseViewModelModuleResultResult1.insetCoverFill then TypedReactModule.createElement("Frame", {
			BackgroundColor3 = UseViewModelModuleResultResult1.insetCoverFill.Color3,
			BackgroundTransparency = MapResult2:map(function(p3): number
				-- upvalues: UseViewModelModuleResultResult1 (copy)
				local Transparency: number = UseViewModelModuleResultResult1.insetCoverFill.Transparency
				
				return Transparency + (1 - Transparency) * p3
			end),
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1),
			Position = MapResult1,
			Size = UseViewModelModuleResultResult1.insetCoverSize,
			ZIndex = 2,
			[TypedReactModule.Tag] = "data-testid=HeaderTopInsetCover"
		}) else nil,
		HeaderSubtabs = if Subtab and UseViewModelModuleResultResult7.subtab and HeaderKey ~= nil and HeaderRouteName ~= nil then TypedReactModule.createElement(FoundationModule.View, {
			testId = "HeaderSubtabsSlot",
			Position = UseViewModelModuleResultResult1.subtabPosition,
			Size = UseViewModelModuleResultResult1.subtabSize
		}, {
			Row = TypedReactModule.createElement(CompositionRowModule, {
				shouldCompensate = false,
				composition = UseViewModelModuleResultResult2.composition
			}, {
				Contribution = TypedReactModule.createElement(Subtab, {
					shell = Shell,
					headerKey = HeaderKey,
					headerRouteName = HeaderRouteName
				})
			})
		}) else nil,
		Bar = TypedReactModule.createElement(CompositionRowModule, {
			shouldCompensate = true,
			testId = "ShellFoundationContainer.HeaderBar",
			composition = UseViewModelModuleResultResult2.composition,
			top = UseViewModelModuleResultResult1.barTop,
			size = UseViewModelModuleResultResult1.barSize
		}, {
			Centered = TypedReactModule.createElement(FoundationModule.View, { tag = "col align-y-center size-full" }, {
				HeaderBar = TypedReactModule.createElement(HeaderBar.Root, {
					hasBackground = false,
					spatialLayer = FoundationModule.Enums.SpatialLayer.Base
				}, {
					Leading = if Element3 or Element2 or Element then TypedReactModule.createElement(HeaderBar.Leading, nil, {
						Content = if Element3 or Element2 then TypedReactModule.createElement(FoundationModule.View, { tag = "row align-y-center gap-small size-0-full auto-x" }, { Title = Element2, Actions = Element3 }) else nil
					}) else nil,
					Content = TypedReactModule.createElement(HeaderBar.Content, nil, {
						Title = if UseViewModelModuleResultResult2.titleAlignment == "center" and Element == nil then Element1 else nil,
						WideAction = Element
					}),
					Trailing = if #UseViewModelModuleResultResult2.trailing > 0 or Element3 or Element2 or Element then TypedReactModule.createElement(HeaderBar.Trailing, nil, {
						Actions = TypedReactModule.createElement(FoundationModule.View, { tag = "row align-y-center gap-xsmall auto-xy" }, Elements)
					}) else nil
				})
			})
		})
	})
end