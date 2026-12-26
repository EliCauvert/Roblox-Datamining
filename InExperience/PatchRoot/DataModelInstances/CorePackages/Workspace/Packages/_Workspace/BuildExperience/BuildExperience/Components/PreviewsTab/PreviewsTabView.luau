-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydrationModule = require(Parent.DataHydration)
local FoundationModule = require(Parent.Foundation)
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local ReactModule = require(Parent.React)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local ExperienceResultsLoadingSkeletonModule = require(BuildExperience.Components.MyCreationsTab.ExperienceResultsLoadingSkeleton)
local FFlagBuildExperienceUnreadDotPolishModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local AttentionDotSlotModule = if FFlagBuildExperienceUnreadDotPolishModule then require(BuildExperience.Components.AttentionDotSlot.AttentionDotSlot) else nil
local List = FoundationModule.List
local StatusIndicator = FoundationModule.StatusIndicator
local View = FoundationModule.View
local RefreshScrollingFrame = LuaSocialLibrariesDepsModule.SocialLibraries.config({}).Components.RefreshScrollingFrame
local DataStatus = DataHydrationModule.DataStatus
local InputSize = FoundationModule.Enums.InputSize
local StatusIndicatorShape = FoundationModule.Enums.StatusIndicatorShape
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant

return function(Frame)
	-- upvalues: DataStatus (copy), FFlagBuildExperienceUnreadServiceModule (copy), FFlagBuildExperienceUnreadDotPolishModule (copy), ReactModule (copy), AttentionDotSlotModule (copy), StatusIndicator (copy), StatusIndicatorVariant (copy), StatusIndicatorShape (copy), List (copy), ExperienceResultsLoadingSkeletonModule (copy), RefreshScrollingFrame (copy), View (copy), BuildEmptyStateModule (copy), InputSize (copy)
	local IsListStatusMatch: boolean = #Frame.rows == 0 and Frame.listStatus == DataStatus.Ready
	local Elements = {}
	
	if #Frame.rows > 0 then
		for LayoutOrder, Row in Frame.rows do
			local Element = if FFlagBuildExperienceUnreadServiceModule and Row.hasUnseenAttention then if FFlagBuildExperienceUnreadDotPolishModule then ReactModule.createElement(AttentionDotSlotModule, { testId = `PreviewsTab.AttentionDot.{Row.universeId}` }) else ReactModule.createElement(StatusIndicator, {
				variant = StatusIndicatorVariant.Emphasis,
				shape = StatusIndicatorShape.Circle,
				testId = `PreviewsTab.AttentionDot.{Row.universeId}`
			}) else nil
			Elements[`U{Row.universeId}`] = ReactModule.createElement(List.Item, {
				LayoutOrder = LayoutOrder,
				leading = { iconName = Row.gameIcon },
				title = Row.title,
				description = Row.description,
				trailing = Element,
				testId = `PreviewsTab.PreviewRow.{Row.universeId}`,
				onActivated = Row.onActivated
			})
		end
	elseif Frame.listStatus == DataStatus.NotReady then
		for i = 1, 2 do
			Elements[`Loading{i}`] = ReactModule.createElement(ExperienceResultsLoadingSkeletonModule, { testIdPrefix = "PreviewsTab", LayoutOrder = i, index = i })
		end
	end
	if Frame.listStatus == DataStatus.Failed then
		Elements.Error = ReactModule.createElement(List.Item, {
			testId = "PreviewsTab.LoadError",
			LayoutOrder = #Frame.rows + 1,
			title = Frame.loadError
		})
	end
	if Frame.failedLoadMore then
		Elements.LoadMoreError = ReactModule.createElement(List.Item, {
			testId = "PreviewsTab.LoadMoreError",
			LayoutOrder = #Frame.rows + 2,
			title = Frame.loadError,
			onActivated = Frame.retryLoadMore
		})
	end
	local IsLoadingMore = Frame.isLoadingMore
	local Element = ReactModule.createElement(RefreshScrollingFrame, {
		usesBuilderIcon = true,
		refresh = Frame.refresh,
		onCanvasPositionChangedCallback = Frame.loadMoreIfNeeded,
		onCanvasSizeChangedCallback = Frame.loadMoreIfNeeded,
		createFooter = ReactModule.useCallback(function()
			-- upvalues: IsLoadingMore (copy), ReactModule (upval), ExperienceResultsLoadingSkeletonModule (upval)
			if IsLoadingMore then
				return ReactModule.createElement(ExperienceResultsLoadingSkeletonModule, { LayoutOrder = 1, index = 1, testIdPrefix = "PreviewsTab" })
			else
				return nil
			end
		end, { IsLoadingMore }),
		scrollingElementProps = {
			LayoutOrder = 1,
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(1, 0, 1, 1),
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			[ReactModule.Tag] = "fill"
		}
	}, {
		ContentLayout = ReactModule.createElement(View, {
			tag = "composition-layout-detail size-full-0 auto-y",
			testId = "PreviewsTab.ContentLayout"
		}, {
			ContentBody = ReactModule.createElement(View, { tag = "composition-content-body col size-full-0 auto-y" }, if IsListStatusMatch then {
				EmptyContent = ReactModule.createElement(View, { tag = "col size-full" }, {
					EmptyState = ReactModule.createElement(View, {
						tag = "col align-x-center align-y-center fill size-full-0 padding-large",
						testId = "PreviewsTab.Empty"
					}, {
						Content = ReactModule.createElement(BuildEmptyStateModule, { message = Frame.emptyText })
					})
				})
			} else {
				List = ReactModule.createElement(List.Root, {
					hasDivider = false,
					isContained = { isContained = false, hasMargin = false },
					size = InputSize.Large
				}, Elements)
			})
		})
	})
	
	return ReactModule.createElement(View, {
		tag = "col fill size-full",
		LayoutOrder = Frame.LayoutOrder
	}, { Filter = Frame.filterHeader, Results = Element })
end