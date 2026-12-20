local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local UseAfterCommitModule = require(Parent.PageRuntime.View.React.useAfterCommit)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local BumperHintModule = require(script.Parent.BumperHint)
local FoundationItemsModule = require(Parent.FoundationChrome.View.React.foundationItems)
local HostScopeModule = require(Parent.Host.HostScope)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local FoundationChromeContainedItemsOf = HostScopeModule.declare("FoundationChrome.containedItemsOf", function()
	-- upvalues: MemoByIdentityModule (copy), FoundationItemsModule (copy)
	return MemoByIdentityModule(FoundationItemsModule)
end)
local config = { placement = "rail" }

local function ContainedRail(p1)
	-- upvalues: UseViewModelModule (copy), FoundationChromeContainedItemsOf (copy), UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), config (copy)
	local ViewModel = p1.viewModel
	local v1 = UseViewModelModule(ViewModel)(ViewModel.containedLayout)
	local ButtonsPosition = if v1 then v1.buttonsPosition else UDim2.new()
	local ButtonsSize = if v1 then v1.buttonsSize else UDim2.new()
	local NavPosition = if v1 then v1.navPosition else UDim2.new()
	local Gap = if v1 then v1.gap else UDim.new()
	local Items = FoundationChromeContainedItemsOf.get()(p1.items)
	local Leading = p1.leading
	local Trailing = p1.trailing
	local UseTokensResult = UseTokensFunction()
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		FloatingButtons = TypedReactModule.createElement("Frame", {
			Position = ButtonsPosition,
			Size = ButtonsSize,
			BackgroundTransparency = 1,
			[TypedReactModule.Tag] = "data-testid=AppNavContainedButtons"
		}, {
			Layout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = Gap
			}),
			NavigationLeading = if Leading then TypedReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 1,
				testId = "NavigationLeadingSlot"
			}, {
				Circle = TypedReactModule.createElement("CanvasGroup", {
					AnchorPoint = Vector2.new(0.5, 0),
					BackgroundTransparency = 1,
					Position = UDim2.fromScale(0.5, 0),
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, UseTokensResult.Size.Size_1000),
					[TypedReactModule.Tag] = "data-testid=NavigationLeadingCircle"
				}, {
					Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
					Shift = TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(-UseTokensResult.Size.Size_100, 0),
						Size = UDim2.fromScale(1, 1)
					}, { Item = TypedReactModule.createElement(Leading, config) })
				})
			}) else nil,
			NavigationTrailing = if Trailing then TypedReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 2,
				testId = "NavigationTrailingSlot"
			}, { Item = TypedReactModule.createElement(Trailing, config) }) else nil
		}),
		NavigationBar = TypedReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy",
			testId = "AppNavContainedBar",
			Position = NavPosition
		}, {
			Bar = TypedReactModule.createElement(FoundationModule.NavigationBar, {
				testId = "AppNavigationContainedBar",
				items = Items,
				activeItemId = p1.activeItemId,
				onActivated = ViewModel.onActivated,
				orientation = FoundationModule.Enums.Orientation.Vertical,
				spatialLayer = FoundationModule.Enums.SpatialLayer.Base
			})
		})
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseBoundModule (copy), UseAfterCommitModule (copy), TypedReactModule (copy), FoundationModule (copy), BumperHintModule (copy), config (copy), ContainedRail (copy), FoundationItemsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.visible)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.hintsShown)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.directional)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.topInsetVisible)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.topInsetPosition)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.topInsetSize)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.railPosition)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.railSize)
	local UseViewModelModuleResultResult8 = UseViewModelModuleResult(ViewModel.items)
	local UseViewModelModuleResultResult9 = UseViewModelModuleResult(ViewModel.activeItemId)
	local UseViewModelModuleResultResult10 = UseViewModelModuleResult(ViewModel.visibilityChange)
	local UseViewModelModuleResultResult11 = UseViewModelModuleResult(ViewModel.navigation)
	local UseViewModelModuleResultResult12 = UseViewModelModuleResult(ViewModel.isExpanded)
	local UseViewModelModuleResultResult13 = UseViewModelModuleResult(ViewModel.isContained)
	local UseViewModelModuleResultResult14 = UseViewModelModuleResult(ViewModel.hasBumpers)
	local UseViewModelModuleResultResult15 = UseViewModelModuleResult(ViewModel.glyphs)
	local UseViewModelModuleResultResult16 = UseViewModelModuleResult(ViewModel.background)
	local UseBoundModuleResult = UseBoundModule(UseViewModelModuleResultResult)
	local UseBoundModuleResult1 = UseBoundModule(UseViewModelModuleResultResult1)
	local UseBoundModuleResult2 = UseBoundModule(UseViewModelModuleResultResult2)
	local UseBoundModuleResult3 = UseBoundModule(UseViewModelModuleResultResult3)
	local UseBoundModuleResult4 = UseBoundModule(UseViewModelModuleResultResult4)
	local UseBoundModuleResult5 = UseBoundModule(UseViewModelModuleResultResult5)
	local UseBoundModuleResult6 = UseBoundModule(UseViewModelModuleResultResult6)
	local UseBoundModuleResult7 = UseBoundModule(UseViewModelModuleResultResult7)
	UseAfterCommitModule(ViewModel.onSelectionDrawn, {
		UseViewModelModuleResultResult8,
		UseViewModelModuleResultResult9
	})
	UseAfterCommitModule(ViewModel.onVisibilityDrawn, { UseViewModelModuleResultResult10 })
	local t = {}
	local t1 = {}
	
	for _, value in UseViewModelModuleResultResult8 do
		table.insert(if value.isSecondary then t1 else t, value)
	end
	local ContributionRenderers = p1.contributionRenderers
	local NavigationLeading = if ContributionRenderers and UseViewModelModuleResultResult11.hasLeading then ContributionRenderers.navigationLeading else nil
	local NavigationTrailing = if ContributionRenderers and UseViewModelModuleResultResult11.hasTrailing then ContributionRenderers.navigationTrailing else nil
	local t2 = {}
	local t3 = {}
	
	if UseViewModelModuleResultResult14 then
		t2.LeftHint = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			testId = "AppNavRailLeftHintSlot",
			Visible = UseBoundModuleResult1
		}, {
			Hint = TypedReactModule.createElement(BumperHintModule, {
				isLeftBumper = true,
				glyphs = UseViewModelModuleResultResult15,
				visible = UseBoundModuleResult2
			})
		})
		t3.RightHint = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			testId = "AppNavRailRightHintSlot",
			Visible = UseBoundModuleResult1
		}, {
			Hint = TypedReactModule.createElement(BumperHintModule, {
				isLeftBumper = false,
				glyphs = UseViewModelModuleResultResult15,
				visible = UseBoundModuleResult2
			})
		})
	end
	if NavigationLeading then
		t2.NavigationLeading = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			testId = "NavigationLeadingSlot"
		}, {
			Item = TypedReactModule.createElement(NavigationLeading, config)
		})
	end
	if NavigationTrailing then
		t3.NavigationTrailing = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			testId = "NavigationTrailingSlot"
		}, {
			Item = TypedReactModule.createElement(NavigationTrailing, config)
		})
	end
	local Element = if UseViewModelModuleResultResult13 then TypedReactModule.createElement(ContainedRail, {
		viewModel = ViewModel,
		items = UseViewModelModuleResultResult8,
		activeItemId = UseViewModelModuleResultResult9,
		leading = NavigationLeading,
		trailing = NavigationTrailing
	}) else nil
	
	return TypedReactModule.createElement("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = UseBoundModuleResult,
		ZIndex = p1.zIndex,
		ref = ViewModel.onFrameRef,
		[TypedReactModule.Tag] = "data-testid=AppNavBarRail"
	}, {
		TopInsetBackground = TypedReactModule.createElement(FoundationModule.View, {
			testId = "AppRailTopInsetBackground",
			Visible = UseBoundModuleResult3,
			backgroundStyle = UseViewModelModuleResultResult16,
			Position = UseBoundModuleResult4,
			Size = UseBoundModuleResult5
		}),
		Rail = if UseViewModelModuleResultResult13 then TypedReactModule.createElement(FoundationModule.View, {
			testId = "AppNavRail",
			Position = UseBoundModuleResult6,
			Size = UseBoundModuleResult7
		}, { Contained = Element }) else TypedReactModule.createElement(FoundationModule.View, {
			tag = "clip",
			testId = "AppNavRail",
			Position = UseBoundModuleResult6,
			Size = UseBoundModuleResult7
		}, {
			NavigationRail = TypedReactModule.createElement(FoundationModule.NavigationRail, {
				collapsedLabels = true,
				stickyHeader = true,
				stickyFooter = true,
				testId = "AppNavigationRail",
				items = FoundationItemsModule(t),
				footerItems = if #t1 > 0 then FoundationItemsModule(t1) else nil,
				activeItemId = UseViewModelModuleResultResult9,
				onActivated = ViewModel.onActivated,
				isCollapsed = not UseViewModelModuleResultResult12,
				spatialLayer = FoundationModule.Enums.SpatialLayer.Base,
				header = if UseViewModelModuleResultResult14 or NavigationLeading ~= nil then t2 else nil,
				footer = if UseViewModelModuleResultResult14 or NavigationTrailing ~= nil then t3 else nil
			})
		})
	})
end