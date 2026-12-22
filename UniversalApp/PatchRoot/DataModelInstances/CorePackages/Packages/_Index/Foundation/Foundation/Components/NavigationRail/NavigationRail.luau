local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AffixedEdgeModule = require(Foundation.Enums.AffixedEdge)
local AffixedPortalModule = require(Foundation.Providers.Spatial.AffixedPortal)
local DividerModule = require(Foundation.Components.Divider)
local FlagsModule = require(Foundation.Utility.Flags)
local NavigationRailBreakModule = require(script.Parent.NavigationRailBreak)
local NavigationRailItemContextModule = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local NavigationRailItemModule = require(script.Parent.NavigationRailItem)
local OrientationModule = require(Foundation.Enums.Orientation)
local PaneModule = require(script.Parent.Pane.Pane)
local _ = require(script.Parent.Pane.PaneTypes)
local ScrollViewModule = require(Foundation.Components.ScrollView)
local SpatialLayerModule = require(Foundation.Enums.SpatialLayer)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local VisibilityModule = require(Foundation.Enums.Visibility)
local SpatialSpecModule = require(Foundation.Providers.Spatial.spatialSpec)
local UseEasedProgressModule = require(script.Parent.Pane.useEasedProgress)
local UseNavigationRailVariantsModule = require(script.Parent.useNavigationRailVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	collapsedLabels = false,
	isCollapsed = false,
	stickyFooter = false,
	stickyHeader = false,
	testId = "--foundation-navigation-rail",
	spatialLayer = SpatialLayerModule.Affixed
}

local function renderItems(p1)
	-- upvalues: ReactModule (copy), NavigationRailBreakModule (copy), NavigationRailItemModule (copy)
	local Elements = {}
	
	for LayoutOrder, item in p1.items do
		if item.text == nil then
			Elements[tostring(item.id)] = ReactModule.createElement(NavigationRailBreakModule, {
				hasDivider = item.hasDivider,
				sectionTitle = item.sectionTitle,
				isCollapsed = p1.isCollapsed,
				LayoutOrder = LayoutOrder,
				testId = item.testId or `{p1.testId}--break-{item.id}`
			})
		else
			Elements[tostring(item.id)] = ReactModule.createElement(NavigationRailItemModule, {
				text = item.text,
				icon = item.icon,
				selectedIcon = item.selectedIcon,
				indicator = item.indicator,
				hasDivider = item.hasDivider,
				sectionTitle = item.sectionTitle,
				isActive = item.id == p1.activeItemId,
				isCollapsed = p1.isCollapsed,
				collapsedLabels = p1.collapsedLabels,
				id = item.id,
				onActivated = item.onActivated,
				onRailActivated = p1.onActivated,
				LayoutOrder = LayoutOrder,
				testId = item.testId or `{p1.testId}--item-{item.id}`
			})
		end
	end
	return Elements
end

return ReactModule.memo(ReactModule.forwardRef(function(p2, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseNavigationRailVariantsModule (copy), UseEasedProgressModule (copy), ReactModule (copy), ViewModule (copy), renderItems (copy), WithCommonPropsModule (copy), NavigationRailItemContextModule (copy), ScrollViewModule (copy), VisibilityModule (copy), PaneModule (copy), DividerModule (copy), OrientationModule (copy), FlagsModule (copy), AffixedPortalModule (copy), AffixedEdgeModule (copy), SpatialSpecModule (copy), SpatialLayerModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p2, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseNavigationRailVariantsModuleResult = UseNavigationRailVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.isCollapsed)
	local NavigationBar = UseTokensModuleResult.Color.Common.NavigationBar
	local Width = UseNavigationRailVariantsModuleResult.container.width
	local Widths = UseNavigationRailVariantsModuleResult.widths
	local UseEasedProgressModuleResult, UseEasedProgressModuleResult2 = UseEasedProgressModule(Width)
	local NoUseEasedProgressModuleResult2: boolean = WithDefaultsModuleResult.isCollapsed and not UseEasedProgressModuleResult2
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseEasedProgressModuleResult (copy), Widths (copy)
		return UseEasedProgressModuleResult:map(function(p3): number
			-- upvalues: Widths (upval)
			return 1 - math.clamp((p3 - Widths.collapsed) / (Widths.expanded - Widths.collapsed), 0, 1)
		end)
	end, { UseEasedProgressModuleResult, Widths })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseEasedProgressModuleResult (copy)
		return UseEasedProgressModuleResult:map(function(XOffset): UDim2
			return UDim2.new(0, XOffset, 1, 0)
		end)
	end, { UseEasedProgressModuleResult })
	local Pane = WithDefaultsModuleResult.pane
	local UseEasedProgressModuleResult1, UseEasedProgressModuleResult2_1 = UseEasedProgressModule(if Pane == nil or not Pane.isOpen then 0 else 1)
	local Expanded = UseNavigationRailVariantsModuleResult.widths.expanded
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), UseEasedProgressModuleResult (copy), UseEasedProgressModuleResult1 (copy), Expanded (copy)
		return ReactModule.joinBindings({
			rail = UseEasedProgressModuleResult,
			pane = UseEasedProgressModuleResult1
		}):map(function(p3): UDim2
			-- upvalues: Expanded (upval)
			return UDim2.new(0, p3.rail + Expanded * p3.pane, 1, 0)
		end)
	end, {
		UseEasedProgressModuleResult,
		UseEasedProgressModuleResult1,
		Expanded
	})
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseEasedProgressModuleResult (copy)
		return UseEasedProgressModuleResult:map(function(XOffset): UDim2
			return UDim2.fromOffset(XOffset, 0)
		end)
	end, { UseEasedProgressModuleResult })
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: NavigationBar (copy), UseMemoResult (copy), UseEasedProgressModuleResult2 (copy), WithDefaultsModuleResult (copy), UseNavigationRailVariantsModuleResult (copy), UseEasedProgressModuleResult (copy)
		return {
			backgroundStyle = NavigationBar,
			collapseProgress = UseMemoResult,
			heldWidth = if UseEasedProgressModuleResult2 and not WithDefaultsModuleResult.collapsedLabels then UseNavigationRailVariantsModuleResult.items.heldWidth else nil,
			isResizing = UseEasedProgressModuleResult2,
			isTargetCollapsed = WithDefaultsModuleResult.isCollapsed,
			railWidth = UseEasedProgressModuleResult
		}
	end, {
		NavigationBar, UseMemoResult, UseEasedProgressModuleResult2,
		WithDefaultsModuleResult.collapsedLabels,
		UseNavigationRailVariantsModuleResult.items.heldWidth,
		WithDefaultsModuleResult.isCollapsed, UseEasedProgressModuleResult
	})
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local FooterItems = WithDefaultsModuleResult.footerItems
	local Element = if FooterItems == nil or #FooterItems <= 0 then nil else ReactModule.createElement(ViewModule, {
		LayoutOrder = 2,
		tag = if WithDefaultsModuleResult.collapsedLabels then UseNavigationRailVariantsModuleResult.labeledFooterItems.tag else UseNavigationRailVariantsModuleResult.footerItems.tag,
		testId = `{WithDefaultsModuleResult.testId}--footer-items`
	}, (renderItems({
		items = FooterItems,
		activeItemId = WithDefaultsModuleResult.activeItemId,
		isCollapsed = NoUseEasedProgressModuleResult2,
		collapsedLabels = WithDefaultsModuleResult.collapsedLabels,
		onActivated = WithDefaultsModuleResult.onActivated,
		testId = WithDefaultsModuleResult.testId
	})))
	local Element1 = if WithDefaultsModuleResult.header == nil then nil else ReactModule.createElement(ViewModule, {
		LayoutOrder = 1,
		tag = UseNavigationRailVariantsModuleResult.header.tag,
		testId = `{WithDefaultsModuleResult.testId}--header`
	}, WithDefaultsModuleResult.header)
	local Element2 = if WithDefaultsModuleResult.footer == nil and Element == nil then nil else ReactModule.createElement(ViewModule, {
		LayoutOrder = 3,
		tag = UseNavigationRailVariantsModuleResult.block.tag,
		testId = `{WithDefaultsModuleResult.testId}--footer-block`
	}, {
		Footer = if WithDefaultsModuleResult.footer == nil then nil else ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = UseNavigationRailVariantsModuleResult.footerItems.tag,
			testId = `{WithDefaultsModuleResult.testId}--footer`
		}, WithDefaultsModuleResult.footer),
		FooterItems = Element
	})
	local Element3 = ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		selectionGroup = true,
		tag = UseNavigationRailVariantsModuleResult.container.tag,
		backgroundStyle = NavigationBar,
		Size = if Pane == nil then UseMemoResult1 else UseMemoResult2,
		ref = Ref
	}), {
		Content = ReactModule.createElement(NavigationRailItemContextModule.Provider, { value = UseMemoResult4 }, {
			Content = ReactModule.createElement(ViewModule, {
				tag = UseNavigationRailVariantsModuleResult.content.tag,
				Size = UseMemoResult1
			}, {
				Header = if WithDefaultsModuleResult.stickyHeader then Element1 else nil,
				Body = ReactModule.createElement(ScrollViewModule, {
					LayoutOrder = 2,
					tag = UseNavigationRailVariantsModuleResult.body.tag,
					selection = { Selectable = false },
					scroll = {
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromScale(1, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
						scrollBarVisibility = if WithDefaultsModuleResult.isCollapsed then VisibilityModule.None else nil
					},
					onAbsoluteWindowSizeChanged = ReactModule.useCallback(function(p3)
						-- upvalues: UseBindingResult2 (copy)
						UseBindingResult2(p3.AbsoluteWindowSize.Y)
					end, {}),
					testId = `{WithDefaultsModuleResult.testId}--body`
				}, {
					Column = ReactModule.createElement(ViewModule, {
						tag = UseNavigationRailVariantsModuleResult.column.tag,
						Size = ReactModule.useMemo(function()
							-- upvalues: UseBindingResult (copy)
							return UseBindingResult:map(function(YOffset): UDim2
								return UDim2.new(1, 0, 0, YOffset)
							end)
						end, { UseBindingResult }),
						testId = `{WithDefaultsModuleResult.testId}--column`
					}, {
						Top = ReactModule.createElement(ViewModule, {
							LayoutOrder = 1,
							tag = UseNavigationRailVariantsModuleResult.block.tag
						}, {
							Header = if WithDefaultsModuleResult.stickyHeader then nil else Element1,
							Items = ReactModule.createElement(ViewModule, {
								LayoutOrder = 2,
								tag = if WithDefaultsModuleResult.collapsedLabels then UseNavigationRailVariantsModuleResult.labeledList.tag else UseNavigationRailVariantsModuleResult.items.tag,
								testId = `{WithDefaultsModuleResult.testId}--items`
							}, (renderItems({
								items = WithDefaultsModuleResult.items,
								activeItemId = WithDefaultsModuleResult.activeItemId,
								isCollapsed = NoUseEasedProgressModuleResult2,
								collapsedLabels = WithDefaultsModuleResult.collapsedLabels,
								onActivated = WithDefaultsModuleResult.onActivated,
								testId = WithDefaultsModuleResult.testId
							})))
						}),
						Bottom = if WithDefaultsModuleResult.stickyFooter then nil else Element2
					})
				}),
				Footer = if WithDefaultsModuleResult.stickyFooter then Element2 else nil
			})
		}),
		Pane = if Pane == nil then nil else ReactModule.createElement(PaneModule, {
			isAnimating = UseEasedProgressModuleResult2_1,
			openProgress = UseEasedProgressModuleResult1,
			Position = UseMemoResult3,
			railTestId = WithDefaultsModuleResult.testId,
			pane = Pane,
			testId = `{WithDefaultsModuleResult.testId}--pane`,
			width = Expanded
		}),
		Edge = ReactModule.createElement(DividerModule, {
			orientation = OrientationModule.Vertical,
			AnchorPoint = UseNavigationRailVariantsModuleResult.edge.AnchorPoint,
			Position = UseNavigationRailVariantsModuleResult.edge.Position,
			testId = `{WithDefaultsModuleResult.testId}--edge`
		})
	})
	
	return if FlagsModule.FoundationSpatialModelV2 then ReactModule.createElement(AffixedPortalModule, {
		edge = AffixedEdgeModule.Start,
		order = SpatialSpecModule.AFFIXED_ORDER.Chrome,
		isAffixed = WithDefaultsModuleResult.spatialLayer == SpatialLayerModule.Affixed,
		size = Width + (if Pane == nil or not Pane.isOpen then 0 else Expanded),
		testId = WithDefaultsModuleResult.testId
	}, Element3) else Element3
end))