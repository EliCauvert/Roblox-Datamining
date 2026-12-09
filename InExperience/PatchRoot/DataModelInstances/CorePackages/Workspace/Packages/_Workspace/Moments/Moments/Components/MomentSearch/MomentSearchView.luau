local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local _ = require(Parent.ReactFocusNavigation)
local MomentSearchTileViewModule = require(script.Parent.MomentSearchTileView)
local MomentSearchDesktopPopoverModule = require(script.Parent.MomentSearchDesktopPopover)
local MomentSearchRecommendationsSwimlaneModule = require(script.Parent.MomentSearchRecommendationsSwimlane)
local MomentSearchExperienceCaptionModule = require(script.Parent.MomentSearchExperienceCaption)
local _ = require(Moments.Components.Feed.FeedTypes)
local MomentsFeedSurfaceModule = require(Moments.Components.MomentsFeedSurface)
local MomentsBackHeaderModule = require(Moments.Components.MomentsBackHeader)
local MomentOverlayInsetContextModule = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local View = FoundationModule.View
local Text = FoundationModule.Text
local ScrollView = FoundationModule.ScrollView
local Enums = FoundationModule.Enums
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local config = { dampingRatio = 1, frequency = 4 }
local EventMap = {
	[Enum.KeyCode.ButtonB] = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack
}

local function noop() end

return function(p1)
	-- upvalues: UsePreferencesFunction (copy), FoundationModule (copy), ReactModule (copy), ReactOtterModule (copy), config (copy), View (copy), MomentSearchTileViewModule (copy), MomentSearchExperienceCaptionModule (copy), FFlagMomentsSearchInterfaceModule (copy), MomentsBackHeaderModule (copy), Text (copy), BuilderIconsModule (copy), Enums (copy), MomentSearchRecommendationsSwimlaneModule (copy), ScrollView (copy), MomentSearchDesktopPopoverModule (copy), FocusNavigationUtilsModule (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), EventMap (copy), noop (copy), MomentOverlayInsetContextModule (copy), MomentsFeedSurfaceModule (copy)
	local IsPopover = p1.presentation == "popover"
	local OnCancel = p1.onCancel or p1.onBack
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if IsPopover then 0 else 1)
	ReactModule.useEffect(function()
		-- upvalues: IsPopover (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), ReducedMotion (copy), config (upval)
		if not IsPopover then
			UseAnimatedBindingResult2(ReactOtterModule.instant(1))
			
			return
		end
		if ReducedMotion then
			UseAnimatedBindingResult2(ReactOtterModule.instant(1))
			
			return
		else
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, config))
		end
	end, { IsPopover, ReducedMotion, UseAnimatedBindingResult2 })
	local MapResult = UseAnimatedBindingResult:map(function(XScale: number): UDim2
		return UDim2.new(XScale, (1 - XScale) * 400, 0, 0)
	end)
	local Elements = {}
	
	for LayoutOrder, recommendation in p1.recommendations do
		Elements[recommendation.id] = ReactModule.createElement(View, {
			tag = "col gap-small",
			LayoutOrder = LayoutOrder,
			Size = UDim2.fromOffset(110, 194)
		}, {
			Tile = ReactModule.createElement(View, { LayoutOrder = 1, Size = UDim2.fromOffset(110, 154) }, {
				Content = ReactModule.createElement(MomentSearchTileViewModule, recommendation)
			}),
			Title = ReactModule.createElement(MomentSearchExperienceCaptionModule, {
				LayoutOrder = 2,
				title = recommendation.title,
				universeId = recommendation.universeId
			})
		})
	end
	local Elements1 = {
		Layout = ReactModule.createElement("UIGridLayout", {
			CellPadding = UDim2.fromOffset(2, 2),
			CellSize = p1.cellSize,
			FillDirectionMaxCells = p1.columns,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	if p1.status == "loading" and #p1.results == 0 then
		for i = 1, 12 do
			Elements1[`loading-{i}`] = ReactModule.createElement(FoundationModule.Skeleton, { LayoutOrder = i, Size = p1.cellSize })
		end
	else
		for LayoutOrder1, result in p1.results do
			local Copy = table.clone(result)
			Copy.LayoutOrder = LayoutOrder1
			Elements1[result.id] = ReactModule.createElement(MomentSearchTileViewModule, Copy)
		end
	end
	local IsError = p1.status == "error"
	local NoHasMore: boolean = p1.status == "ready" and #p1.results == 0 and not p1.hasMore
	local ShowLoadMore = if FFlagMomentsSearchInterfaceModule and p1.showLoadMore ~= nil then p1.showLoadMore else p1.hasMore
	local ShowLanding = p1.showLanding
	local IsPopover1 = IsPopover or FFlagMomentsSearchInterfaceModule
	local Elements2 = {}
	
	if ShowLanding and #p1.recommendations == 0 then
		for i1 = 1, 5 do
			Elements2[`placeholder-{i1}`] = ReactModule.createElement(View, {
				tag = "col gap-small",
				LayoutOrder = i1,
				Size = UDim2.fromOffset(110, 194),
				testId = `--moments-search-recommended-placeholder-{i1}`
			}, {
				Tile = ReactModule.createElement(FoundationModule.Skeleton, { LayoutOrder = 1, Size = UDim2.fromOffset(110, 154) }),
				Title = ReactModule.createElement(FoundationModule.Skeleton, { LayoutOrder = 2, Size = UDim2.fromOffset(110, 16) })
			})
		end
	end
	local Element = if p1.selectedSource == nil then nil else ReactModule.createElement(MomentsBackHeaderModule, { onBack = p1.onCloseViewer })
	local v1: boolean = not FFlagMomentsSearchInterfaceModule and #p1.recommendations > 0
	local ShowLanding1 = FFlagMomentsSearchInterfaceModule and (IsPopover and ShowLanding)
	local config1 = {
		RecommendedTitle = if ShowLanding then ReactModule.createElement(View, {
			LayoutOrder = 1,
			testId = "--moments-search-recommended",
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = IsPopover1,
				["padding-medium"] = not IsPopover1
			},
			onActivated = if v1 then p1.onOpenRecommendations else nil
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "auto-xy text-heading-small content-emphasis",
				Text = p1.labels.recommended
			}),
			Chevron = if v1 then ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 2,
				name = BuilderIconsModule.Icon.ChevronSmallRight,
				size = Enums.IconSize.Small
			}) else nil
		}) else nil,
		RecommendedTitleGap = if ShowLanding1 then ReactModule.createElement(View, {
			LayoutOrder = 2,
			testId = "--moments-search-recommended-title-gap",
			Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_50)
		}) else nil,
		Recommendations = if ShowLanding then ReactModule.createElement(MomentSearchRecommendationsSwimlaneModule, { LayoutOrder = 3, gap = p1.gap }, if #p1.recommendations > 0 then Elements else Elements2) else nil,
		Grid = if p1.status == "idle" then nil else ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "size-full-0 auto-y",
			testId = "--moments-search-results"
		}, Elements1),
		Message = if IsError or NoHasMore then ReactModule.createElement(View, {
			LayoutOrder = 4,
			tag = "col align-x-center gap-medium size-full-0 auto-y padding-xlarge"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-medium text-wrap content-emphasis",
				Text = if IsError then p1.labels.error else p1.labels.empty
			}),
			Retry = if IsError then ReactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 2,
				testId = "--moments-search-retry",
				text = p1.labels.retry,
				onActivated = p1.onRetry
			}) else nil
		}) else nil,
		More = if ShowLoadMore and not IsError then ReactModule.createElement(View, {
			LayoutOrder = 5,
			tag = "col align-x-center size-full-0 auto-y padding-xlarge",
			testId = "--moments-search-more-container"
		}, {
			Button = ReactModule.createElement(FoundationModule.Button, {
				testId = "--moments-search-more",
				text = p1.labels.more,
				isDisabled = p1.status == "loading",
				onActivated = p1.onMore
			})
		}) else nil
	}
	local Element1 = ReactModule.createElement(View, {
		testId = "--moments-search-content",
		tag = {
			["col size-full-0 auto-y"] = IsPopover,
			["col size-full"] = not IsPopover
		},
		padding = p1.padding,
		onAbsoluteSizeChanged = if IsPopover then function(Frame)
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(Frame.AbsoluteSize.Y)
		end else nil
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = {
				["row align-y-center gap-small size-full-0 auto-y"] = true,
				["padding-y-medium"] = IsPopover1,
				["padding-medium"] = not IsPopover1
			}
		}, {
			Back = if IsPopover then nil else ReactModule.createElement(FoundationModule.IconButton, {
				LayoutOrder = 1,
				testId = "--moments-search-back",
				icon = if FFlagMomentsSearchInterfaceModule then BuilderIconsModule.Icon.ArrowLargeLeft else BuilderIconsModule.Icon.ChevronLargeLeft,
				onActivated = p1.onBack
			}),
			InputGrow = ReactModule.createElement(View, { LayoutOrder = 2, tag = "fill size-0-0 auto-y" }, {
				InputContainer = ReactModule.createElement(View, {
					tag = "size-full-0 auto-y",
					AnchorPoint = if IsPopover then Vector2.new(0.5, 0) else Vector2.new(0, 0),
					Position = if IsPopover then UDim2.fromScale(0.5, 0) else UDim2.fromScale(0, 0),
					Size = if IsPopover then MapResult else UDim2.fromScale(1, 0)
				}, {
					Input = ReactModule.createElement(FoundationModule.TextInput, {
						label = "",
						hasClearButton = true,
						testId = "--moments-search-input",
						text = p1.text,
						placeholder = p1.labels.search,
						width = UDim.new(1, 0),
						size = Enums.InputSize.Medium,
						leadingIcon = BuilderIconsModule.Icon.MagnifyingGlass,
						textBoxRef = p1.inputRef,
						onChanged = p1.onChanged,
						onReturnPressed = p1.onSubmit
					})
				})
			}),
			Cancel = if IsPopover then ReactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 3,
				testId = "--moments-search-cancel",
				text = p1.labels.cancel,
				variant = Enums.ButtonVariant.Utility,
				size = Enums.InputSize.Medium,
				onActivated = OnCancel
			}) else nil
		}),
		Body = if IsPopover then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col size-full-0 auto-y",
			testId = "--moments-search-scroll"
		}, config1) else ReactModule.createElement(ScrollView, {
			LayoutOrder = 2,
			tag = "fill size-full-0",
			testId = "--moments-search-scroll",
			scrollingFrameRef = p1.scrollRef,
			onAbsoluteSizeChanged = p1.onSizeChanged,
			onCanvasPositionChanged = p1.onScrolled,
			onAbsoluteCanvasSizeChanged = p1.onLayoutChanged,
			onAbsoluteWindowSizeChanged = p1.onLayoutChanged,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.Y
			},
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}, config1)
	})
	
	return ReactModule.createElement(FocusNavigationUtilsModule.FocusRoot, {
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		isFocusable = if FFlagMomentsContextualMenuFocusNavigationModule then p1.isFocusable else nil,
		eventMap = EventMap,
		eventHandlers = p1.backEventHandlers
	}, {
		Page = ReactModule.createElement(View, {
			testId = "--moments-search",
			tag = { ["size-full"] = true, ["bg-surface-0"] = not IsPopover }
		}, {
			InputSink = if IsPopover then nil else ReactModule.createElement(View, {
				tag = "size-full",
				ZIndex = 1,
				onActivated = noop,
				stateLayer = { affordance = Enums.StateLayerAffordance.None }
			}),
			Content = ReactModule.createElement(View, {
				tag = "size-full",
				ZIndex = 2,
				testId = "--moments-search-page-content",
				Visible = p1.selectedSource == nil
			}, {
				Search = if IsPopover then ReactModule.createElement(MomentSearchDesktopPopoverModule, {
					fillAvailable = false,
					onDismiss = OnCancel,
					contentHeight = if p1.showLanding then math.max(UseStateResult, 296) else UseStateResult
				}, Element1) else Element1
			}),
			Viewer = if p1.selectedSource == nil then nil else ReactModule.createElement(View, { tag = "size-full bg-surface-0", ZIndex = 3 }, {
				Inset = ReactModule.createElement(MomentOverlayInsetContextModule.Context.Provider, { value = p1.bottomInset }, {
					Feed = ReactModule.createElement(MomentsFeedSurfaceModule, {
						source = p1.selectedSource,
						initialIndex = p1.selectedIndex,
						active = p1.playbackActive,
						playbackActive = p1.playbackActive,
						header = Element
					})
				})
			})
		})
	})
end