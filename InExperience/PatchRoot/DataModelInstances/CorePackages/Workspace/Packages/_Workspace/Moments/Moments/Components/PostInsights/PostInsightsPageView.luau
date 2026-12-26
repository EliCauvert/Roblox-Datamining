-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AnalyticsMetricChartModule = require(Parent.AnalyticsMetricChart)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local FFlagMomentsUseSharedReactionsModule = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local HeaderBar = FoundationModule.HeaderBar
local Icon = FoundationModule.Icon
local ScrollView = FoundationModule.ScrollView
local Skeleton = FoundationModule.Skeleton
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local MomentMediaTile = MomentsCommonModule.Media.MomentMediaTile
local ReactionModule = if FFlagMomentsUseSharedReactionsModule then require(Parent.Reactions.Reaction) else MomentsCommonModule.Components.Reaction
local ReactionAssets = MomentsCommonModule.Components.ReactionAssets
local ReactionSize = MomentsCommonModule.Enums.ReactionSize
local FormFactor = MomentsCommonModule.Enums.FormFactor
local UseDeviceInsetsFunction = MomentsCommonModule.Hooks.useDeviceInsets
local UseFormFactorFunction = MomentsCommonModule.Hooks.useFormFactor
local ConstantsModule = require(Moments.Constants)
local _ = require(script.Parent.usePostInsightsPageViewModel)
local _Vector2 = Vector2.new(83, 124)
local _Vector2_1 = Vector2.new(94, 140)
local _UDim2 = UDim2.fromOffset(64, 24)
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}
local Frozen = table.freeze({ ZIndex = ConstantsModule.DisplayOrder.Modals })

local function noop() end

local function Thumbnail(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), MomentMediaTile (copy)
	return ReactModule.createElement(View, {
		tag = "radius-small clip bg-surface-300",
		testId = "post-insights-thumbnail",
		LayoutOrder = Frame.LayoutOrder,
		cornerRadius = UDim.new(0, UseTokensFunction().Radius.Small),
		Size = UDim2.fromOffset(Frame.size.X, Frame.size.Y)
	}, {
		Media = if Frame.mediaItem == nil then nil else ReactModule.createElement(MomentMediaTile, { isActive = false, mediaItem = Frame.mediaItem })
	})
end

local function InteractionCounts(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Icon (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local Elements = {}
	
	for LayoutOrder, InteractionCount in Frame.interactionCounts do
		Elements[InteractionCount.key] = ReactModule.createElement(View, {
			LayoutOrder = LayoutOrder,
			Size = if Frame.isWide then nil else UDim2.fromOffset(52, 0),
			tag = {
				["col align-x-center gap-xsmall padding-y-small"] = true,
				["auto-xy"] = Frame.isWide,
				["auto-y"] = not Frame.isWide
			}
		}, {
			Icon = ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				name = InteractionCount.icon,
				size = UseTokensResult.Size.Size_600,
				style = UseTokensResult.Color.Content.Emphasis
			}),
			Count = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-label-small content-emphasis",
				Text = InteractionCount.countText,
				testId = `post-insights-count-{InteractionCount.key}`
			})
		})
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			row = true,
			["gap-xxlarge auto-xy"] = Frame.isWide,
			["align-x-center gap-small size-full-0 auto-y"] = not Frame.isWide
		}
	}, Elements)
end

local function Summary(Frame: Frame)
	-- upvalues: ReactModule (copy), View (copy), Thumbnail (copy), _Vector2 (copy), InteractionCounts (copy), _Vector2_1 (copy), Text (copy)
	local ViewProps = Frame.viewProps
	
	if Frame.isWide then
		return ReactModule.createElement(View, {
			tag = "row align-y-center gap-xxlarge size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Thumbnail = ReactModule.createElement(Thumbnail, {
				LayoutOrder = 1,
				mediaItem = ViewProps.mediaItem,
				size = _Vector2_1
			}),
			Details = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "col align-x-left fill gap-medium auto-y"
			}, {
				Text = if ViewProps.caption == nil and ViewProps.postedOnText == nil then nil else ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "col align-x-left gap-xsmall size-full-0 auto-y",
					testId = "post-insights-summary-text"
				}, {
					Caption = if ViewProps.caption == nil then nil else ReactModule.createElement(Text, {
						LayoutOrder = 1,
						tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
						testId = "post-insights-caption",
						Text = ViewProps.caption
					}),
					PostedOn = if ViewProps.postedOnText == nil then nil else ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "size-full-0 auto-y text-body-medium text-align-x-left content-default",
						testId = "post-insights-posted-on",
						Text = ViewProps.postedOnText
					})
				}),
				Counts = ReactModule.createElement(InteractionCounts, {
					LayoutOrder = 2,
					isWide = true,
					interactionCounts = ViewProps.interactionCounts
				})
			})
		})
	else
		return ReactModule.createElement(View, {
			tag = "col align-x-center gap-xlarge size-full-0 auto-y",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Thumbnail = ReactModule.createElement(Thumbnail, {
				LayoutOrder = 1,
				mediaItem = ViewProps.mediaItem,
				size = _Vector2
			}),
			Counts = ReactModule.createElement(InteractionCounts, {
				LayoutOrder = 2,
				isWide = false,
				interactionCounts = ViewProps.interactionCounts
			})
		})
	end
end

local function SectionHeading(Frame)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "auto-xy text-heading-small content-emphasis",
		LayoutOrder = Frame.LayoutOrder,
		Text = Frame.text
	})
end

local function Metric(Frame)
	-- upvalues: ReactModule (copy), View (copy), Text (copy), Skeleton (copy), _UDim2 (copy)
	return ReactModule.createElement(View, { LayoutOrder = Frame.LayoutOrder, tag = Frame.tag }, {
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "auto-xy text-body-medium content-default",
			Text = Frame.label,
			testId = `{Frame.testId}-label`
		}),
		Value = if Frame.isLoading then ReactModule.createElement(Skeleton, {
			LayoutOrder = 2,
			Size = _UDim2,
			testId = `{Frame.testId}-skeleton`
		}) else ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "auto-xy text-heading-small content-emphasis",
			Text = Frame.valueText,
			testId = Frame.testId
		})
	})
end

local function ViewsChartSkeleton(Frame)
	-- upvalues: ReactModule (copy), View (copy), Skeleton (copy), AnalyticsMetricChartModule (copy)
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		testId = "post-insights-views-chart-skeleton",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Title = ReactModule.createElement(Skeleton, { LayoutOrder = 1, Size = UDim2.new(0.4, 0, 0, 22) }),
		Value = ReactModule.createElement(Skeleton, { LayoutOrder = 2, Size = UDim2.new(0.25, 0, 0, 32) }),
		Plot = ReactModule.createElement(Skeleton, {
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, AnalyticsMetricChartModule.chartLayout.PLOT_HEIGHT)
		})
	})
end

local function OverviewSection(Frame)
	-- upvalues: ReactModule (copy), SectionHeading (copy), ViewsChartSkeleton (copy), View (copy), Metric (copy), AnalyticsMetricChartModule (copy)
	local Copy = table.clone(Frame.viewsChart)
	Copy.layoutOrder = 2
	local Data = {
		Heading = ReactModule.createElement(SectionHeading, { LayoutOrder = 1, text = Frame.heading }),
		ViewsChart = if Frame.isViewsChartLoading then ReactModule.createElement(ViewsChartSkeleton, { LayoutOrder = 2 }) elseif Frame.isViewsChartVisible then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-large size-full-0 auto-y"
		}, {
			TotalViews = ReactModule.createElement(Metric, {
				LayoutOrder = 1,
				tag = "col gap-xxsmall auto-xy",
				testId = "post-insights-total-views",
				label = Frame.totalViewsLabel,
				valueText = Frame.totalViewsText,
				isLoading = Frame.isTotalViewsLoading
			}),
			Chart = ReactModule.createElement(AnalyticsMetricChartModule.MetricChart, Copy)
		}) else nil
	}
	
	for i = 1, math.ceil(#Frame.overviewMetrics / 2) do
		local Elements = {}
		
		for i1 = 1, 2 do
			local OverviewMetric = Frame.overviewMetrics[(i - 1) * 2 + i1]
			
			if OverviewMetric ~= nil then
				Elements[OverviewMetric.key] = ReactModule.createElement(Metric, {
					tag = "col fill gap-xxsmall auto-y padding-y-small",
					LayoutOrder = i1,
					label = OverviewMetric.label,
					valueText = OverviewMetric.valueText,
					isLoading = OverviewMetric.isLoading,
					testId = `post-insights-metric-{OverviewMetric.key}`
				})
			end
		end
		Data[`Row{i}`] = ReactModule.createElement(View, {
			tag = "row gap-medium size-full-0 auto-y",
			LayoutOrder = i + 2
		}, Elements)
	end
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y padding-y-xsmall",
		LayoutOrder = Frame.LayoutOrder
	}, Data)
end

local function EngagementSection(Frame)
	-- upvalues: UseTokensFunction (copy), FFlagMomentsUseSharedReactionsModule (copy), ReactionAssets (copy), ReactionSize (copy), ReactModule (copy), View (copy), ReactionModule (copy), Text (copy), SectionHeading (copy), Metric (copy)
	local UseTokensResult = UseTokensFunction()
	local Size600 = if FFlagMomentsUseSharedReactionsModule then UseTokensResult.Size.Size_600 else assert(ReactionAssets.getSizePixels(ReactionSize.Small), "expected a pixel size for Small reactions")
	local Elements = {}
	
	for LayoutOrder, ReactionCount in Frame.viewProps.reactionCounts do
		Elements[ReactionCount.reactionType] = ReactModule.createElement(View, {
			tag = "col align-x-center gap-xxsmall auto-xy",
			LayoutOrder = LayoutOrder,
			sizeConstraint = { MinSize = Vector2.new(Size600, 0) },
			testId = `post-insights-reaction-item-{ReactionCount.reactionType}`
		}, {
			Reaction = ReactModule.createElement(ReactionModule, {
				LayoutOrder = 1,
				reactionType = ReactionCount.reactionType,
				size = ReactionSize.Small
			}),
			Count = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-caption-medium content-emphasis",
				Text = ReactionCount.countText,
				testId = `post-insights-reaction-{ReactionCount.reactionType}`
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-large size-full-0 auto-y padding-y-xsmall",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Heading = ReactModule.createElement(SectionHeading, {
			LayoutOrder = 1,
			text = Frame.viewProps.engagementHeading
		}),
		Card = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-large size-full-0 auto-y padding-y-xsmall",
			testId = "post-insights-engagement-card"
		}, {
			Total = ReactModule.createElement(Metric, {
				LayoutOrder = 1,
				tag = "col gap-xxsmall auto-xy",
				testId = "post-insights-total-reactions",
				label = Frame.viewProps.totalReactionsLabel,
				valueText = Frame.viewProps.totalReactionsText
			}),
			Reactions = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row flex-x-between size-full-0 auto-y",
				sizeConstraint = { MaxSize = Vector2.new(353, math.huge) }
			}, Elements)
		})
	})
end

return function(ViewProps)
	-- upvalues: UseDeviceInsetsFunction (copy), UseFormFactorFunction (copy), FormFactor (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), Frozen (copy), View (copy), noop (copy), StateLayerAffordance (copy), HeaderBar (copy), IconName (copy), Text (copy), ScrollView (copy), Summary (copy), OverviewSection (copy), EngagementSection (copy)
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local IsUseFormFactorResultMatch = UseFormFactorFunction() == FormFactor.Wide
	local OnBackFunction = ViewProps.onBack
	
	return ReactModule.createElement(FocusRoot, {
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnBackFunction (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p1)
						-- upvalues: OnBackFunction (upval)
						OnBackFunction()
						p1:cancel()
					end)
				}
			}
		end, { OnBackFunction }),
		frameProps = Frozen
	}, {
		InputSink = ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = 1,
			onActivated = noop,
			stateLayer = { affordance = StateLayerAffordance.None }
		}),
		Page = ReactModule.createElement(View, {
			tag = "col size-full bg-surface-0",
			testId = "post-insights-page",
			ZIndex = 2
		}, {
			Header = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y",
				padding = {
					top = UDim.new(0, UseDeviceInsetsResult.top),
					left = UDim.new(0, UseDeviceInsetsResult.left),
					right = UDim.new(0, UseDeviceInsetsResult.right)
				}
			}, {
				HeaderBar = ReactModule.createElement(HeaderBar.Root, { hasBackground = false, testId = "post-insights-header" }, {
					Leading = ReactModule.createElement(HeaderBar.Leading, nil, {
						Actions = ReactModule.createElement(HeaderBar.Actions, {
							actions = {
								{
									id = "back",
									icon = IconName.ChevronLargeLeft,
									onActivated = ViewProps.onBack
								}
							}
						}),
						Title = ReactModule.createElement(Text, {
							LayoutOrder = 1,
							tag = "auto-xy text-heading-medium text-truncate-end content-emphasis",
							Text = ViewProps.title
						})
					})
				})
			}),
			Body = ReactModule.createElement(ScrollView, {
				LayoutOrder = 2,
				tag = "fill size-full-0",
				scroll = {
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new(),
					ScrollingDirection = Enum.ScrollingDirection.Y
				}
			}, {
				Centering = ReactModule.createElement(View, {
					tag = "col align-x-center size-full-0 auto-y",
					padding = {
						bottom = UDim.new(0, UseDeviceInsetsResult.bottom),
						left = UDim.new(0, UseDeviceInsetsResult.left),
						right = UDim.new(0, UseDeviceInsetsResult.right)
					}
				}, {
					Content = ReactModule.createElement(View, {
						tag = "col gap-xlarge size-full-0 auto-y padding-xlarge",
						sizeConstraint = { MaxSize = Vector2.new(608, math.huge) }
					}, {
						Summary = ReactModule.createElement(Summary, {
							LayoutOrder = 1,
							viewProps = ViewProps,
							isWide = IsUseFormFactorResultMatch
						}),
						Overview = ReactModule.createElement(OverviewSection, {
							LayoutOrder = 2,
							heading = ViewProps.overviewHeading,
							totalViewsLabel = ViewProps.totalViewsLabel,
							totalViewsText = ViewProps.totalViewsText,
							isTotalViewsLoading = ViewProps.isTotalViewsLoading,
							viewsChart = ViewProps.viewsChart,
							isViewsChartLoading = ViewProps.isViewsChartLoading,
							isViewsChartVisible = ViewProps.isViewsChartVisible,
							overviewMetrics = ViewProps.overviewMetrics
						}),
						Engagement = ReactModule.createElement(EngagementSection, { LayoutOrder = 3, viewProps = ViewProps })
					})
				})
			})
		})
	})
end