-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.4ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(Parent.AvatarExperienceCommon)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local UnifiedEventLogEnums = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogItemInformationPopover = AvatarExperienceFlagsModule.FFlagAXCatalogItemInformationPopover
local FFlagAXDeferLookImpressionsForHydration = AvatarExperienceFlagsModule.FFlagAXDeferLookImpressionsForHydration
local FFlagAXSduiSortSessionImpressionDedup = AvatarExperienceFlagsModule.FFlagAXSduiSortSessionImpressionDedup
local FFlagAXSduiSeeAllClickLogging = AvatarExperienceFlagsModule.FFlagAXSduiSeeAllClickLogging
local FFlagAXWidgetTileRemoveUnusedProps = AvatarExperienceFlagsModule.FFlagAXWidgetTileRemoveUnusedProps
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local WidgetConstantsModule = require(AvatarExperienceCatalog.WidgetConstants)
local GetFooterVisibilityFromItemFootersModule = require(AvatarExperienceCatalog.Utils.getFooterVisibilityFromItemFooters)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)
local SelectHydratedLookTypeModule = require(AvatarExperienceCatalog.State.Selectors.selectHydratedLookType)
local UseCatalogPageMonolithDependenciesModule = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)
local UseOnRequestImpressionsSignalModule = require(script.Parent.Parent.Hooks.useOnRequestImpressionsSignal)
local UseHydrateCatalogSortOnDemandEffectModule = require(script.Parent.Parent.Hooks.useHydrateCatalogSortOnDemandEffect)
local UseAddUnifiedLoggingToCatalogSortEffectModule = require(script.Parent.Parent.Hooks.useAddUnifiedLoggingToCatalogSortEffect)
local UseFirstSeenImpressionFilterModule = require(script.Parent.Parent.Hooks.useFirstSeenImpressionFilter)
local UseSessionSeenImpressionFilterModule = require(script.Parent.Parent.Hooks.useSessionSeenImpressionFilter)
local UseDeferLooksWithoutHydrationFilterModule = require(script.Parent.Parent.Hooks.useDeferLooksWithoutHydrationFilter)
local UseComposedImpressionFilterModule = require(script.Parent.Parent.Hooks.useComposedImpressionFilter)
local UseOnCatalogSortImpressionsDetectedCallbackModule = require(script.Parent.Parent.Hooks.useOnCatalogSortImpressionsDetectedCallback)
local UseOpenInformationPopoverModule = require(script.Parent.Parent.Hooks.useOpenInformationPopover)
local UseCatalogSortSeeAllLoggingModule = require(script.Parent.Parent.Hooks.useCatalogSortSeeAllLogging)
local _ = require(script.Parent.CatalogItemCarouselSortView)
local AXCarouselLoadingBuffer = game:DefineFastInt("AXCarouselLoadingBuffer", 1)
local AXCarouselPeakFraction = game:DefineFastInt("AXCarouselPeakFraction", 33)
local AXCarouselItemsBasedOnFrameSize = game:DefineFastInt("AXCarouselItemsBasedOnFrameSize", 3)
local CarouselArrowStyleProps = { leftPosition = 28, rightPosition = 15 }

local function computeItemWidth(RowWidth, A: number, Medium): number --[[ Line: 119 | Recovered 1 call inlined by the compiler ]]
	local B = if A > 0 then A else 1
	
	return (math.floor(math.max(0, RowWidth - (B - 1) * Medium) / B))
end

return function(p1, Ref)
	-- upvalues: UseCatalogPageMonolithDependenciesModule (copy), UseTokensFunction (copy), ReactModule (copy), UseOnRequestImpressionsSignalModule (copy), FFlagAXSduiSeeAllClickLogging (copy), UseCatalogSortSeeAllLoggingModule (copy), UseFirstSeenImpressionFilterModule (copy), FFlagAXSduiSortSessionImpressionDedup (copy), UseSessionSeenImpressionFilterModule (copy), UseDeferLooksWithoutHydrationFilterModule (copy), UseComposedImpressionFilterModule (copy), FFlagAXDeferLookImpressionsForHydration (copy), UseStoreFunction (copy), AXCarouselItemsBasedOnFrameSize (copy), AXCarouselPeakFraction (copy), UseHydrateCatalogSortOnDemandEffectModule (copy), UseLocalizationFunction (copy), FFlagAXCatalogItemInformationPopover (copy), UseOpenInformationPopoverModule (copy), GetFooterVisibilityFromItemFootersModule (copy), UnifiedEventLogEnums (copy), UseAddUnifiedLoggingToCatalogSortEffectModule (copy), ItemTypeEnum (copy), SelectHydratedLookTypeModule (copy), CryoModule (copy), WidgetConstantsModule (copy), FFlagAXWidgetTileRemoveUnusedProps (copy), AXCarouselLoadingBuffer (copy), UseOnCatalogSortImpressionsDetectedCallbackModule (copy), CarouselArrowStyleProps (copy), computeItemWidth (copy)
	local WidgetTileWithImpressionsTagging = UseCatalogPageMonolithDependenciesModule().WidgetTileWithImpressionsTagging
	local UseTokensResult = UseTokensFunction()
	local WidgetInfo = p1.widgetInfo
	local WidgetConfiguration = p1.widgetConfiguration
	local ItemsPerRow = p1.itemsPerRow
	local UseRefResult = ReactModule.useRef(nil)
	local UseOnRequestImpressionsSignalModuleResult = UseOnRequestImpressionsSignalModule()
	local v1 = nil
	local v2 = nil
	
	if FFlagAXSduiSeeAllClickLogging then
		v1, v43 = UseCatalogSortSeeAllLoggingModule(p1.onSeeAll, p1.widgetAnalyticsInfo)
	end
	local Id = WidgetInfo and WidgetInfo.id or ""
	local Text = "WIDGET_CAROUSEL" .. "_" .. Id
	local UseFirstSeenImpressionFilterModuleResult = UseFirstSeenImpressionFilterModule(Id)
	
	if FFlagAXSduiSortSessionImpressionDedup then
		UseFirstSeenImpressionFilterModuleResult = UseSessionSeenImpressionFilterModule(Id)
	end
	local UseComposedImpressionFilterModuleResult = UseComposedImpressionFilterModule({
		UseDeferLooksWithoutHydrationFilterModule(WidgetInfo),
		UseFirstSeenImpressionFilterModuleResult
	})
	local UseComposedImpressionFilterModuleResult1 = if FFlagAXDeferLookImpressionsForHydration then UseComposedImpressionFilterModuleResult else UseFirstSeenImpressionFilterModuleResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval)
		return (setmetatable({}, {
			__index = function(p2, p3)
				-- upvalues: ReactModule (upval)
				local Ref = ReactModule.createRef()
				rawset(p2, p3, Ref)
				
				return Ref
			end
		}))
	end, {})
	local UseStoreResult = UseStoreFunction()
	local Smallest = math.min(if WidgetInfo and WidgetInfo.content then #WidgetInfo.content else 0, ItemsPerRow * AXCarouselItemsBasedOnFrameSize - AXCarouselItemsBasedOnFrameSize + 1)
	local Medium = UseTokensResult.Gap.Medium
	local NewItemsPerRow = ItemsPerRow + AXCarouselPeakFraction / 100
	local ItemWidth: number = computeItemWidth(p1.rowWidth or 0, NewItemsPerRow, Medium)
	local NewSmallest = Smallest * ItemWidth + math.max(0, Smallest - 1) * Medium
	local UseStateResult, UseStateResult2 = ReactModule.useState({ cardWindowStart = 1, cardWindowIndex = 1 })
	UseHydrateCatalogSortOnDemandEffectModule(WidgetInfo, WidgetConfiguration, ItemsPerRow)
	local UseResult = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: ItemWidth (copy), Medium (copy), UseStateResult (copy), UseStateResult2 (copy), UseOnRequestImpressionsSignalModuleResult (copy)
		if not ScrollFrame then return end
		local X = ScrollFrame.CanvasPosition.X
		local Largest = math.max(1, ItemWidth + Medium)
		local Largest1 = math.max(1, (math.floor(X / Largest)))
		local NewLargest = math.max(0, (math.floor(X / Largest))) + 1
		
		if Largest1 ~= UseStateResult.cardWindowStart or NewLargest ~= UseStateResult.cardWindowIndex then
			UseStateResult2({ cardWindowStart = Largest1, cardWindowIndex = NewLargest })
			UseOnRequestImpressionsSignalModuleResult:fire()
		end
	end, {
		UseStateResult,
		ItemWidth,
		Medium,
		UseOnRequestImpressionsSignalModuleResult
	})
	local UseLocalizationResult = UseLocalizationFunction({
		widgetTitle = if WidgetInfo and WidgetInfo.template then WidgetInfo.template.title else nil,
		widgetDescription = if WidgetInfo and WidgetInfo.template then WidgetInfo.template.description else nil
	})
	local WidgetTitle = nil
	local WidgetDescription = nil
	local InformationPopoverText = nil
	
	if WidgetInfo and WidgetInfo.template then
		WidgetTitle = if WidgetInfo.template.title then UseLocalizationResult.widgetTitle else WidgetInfo.template.localizedTitle
		WidgetDescription = if WidgetInfo.template.description then UseLocalizationResult.widgetDescription else WidgetInfo.template.localizedDescription
		
		if FFlagAXCatalogItemInformationPopover then
			InformationPopoverText = WidgetInfo.template.informationPopoverText
		end
	end
	local UseOpenInformationPopoverModuleResult = if FFlagAXCatalogItemInformationPopover then UseOpenInformationPopoverModule(WidgetTitle, InformationPopoverText) else nil
	local FooterVisibilityFromItemFootersModule = GetFooterVisibilityFromItemFootersModule(if WidgetInfo and WidgetInfo.template then WidgetInfo.template.itemFooters else nil)
	local Carousel = UnifiedEventLogEnums.WidgetUiTreatment.CAROUSEL
	UseAddUnifiedLoggingToCatalogSortEffectModule({
		containerRef = UseRefResult,
		widgetInfo = WidgetInfo,
		widgetAnalyticsInfo = p1.widgetAnalyticsInfo,
		widgetRow = p1.widgetRow,
		uiTreatmentType = Carousel,
		seeAllRef = if FFlagAXSduiSeeAllClickLogging then v1 else nil,
		seeAllCallback = if FFlagAXSduiSeeAllClickLogging then p1.onSeeAll else nil
	})
	
	local function buildPerTileAnalyticsInfo(p2, GridPositionColumn)
		-- upvalues: FFlagAXDeferLookImpressionsForHydration (upval), ItemTypeEnum (upval), SelectHydratedLookTypeModule (upval), UseStoreResult (copy), CryoModule (upval), p1 (copy), WidgetInfo (copy), Carousel (copy)
		return CryoModule.Dictionary.join(p1.widgetAnalyticsInfo, {
			itemPosition = GridPositionColumn,
			itemId = p2.id,
			itemType = p2.type,
			lookType = if FFlagAXDeferLookImpressionsForHydration or p2.type ~= ItemTypeEnum.Look then nil else SelectHydratedLookTypeModule(UseStoreResult:getState(), p2.id),
			themeId = WidgetInfo and WidgetInfo.tagId,
			gridPositionRow = p1.widgetRow,
			gridPositionColumn = GridPositionColumn,
			uiTreatmentType = Carousel
		})
	end
	
	local Smallest1 = math.min(Smallest, UseStateResult.cardWindowStart + ItemsPerRow + AXCarouselLoadingBuffer)
	local Content = if WidgetInfo then WidgetInfo.content else nil
	
	return {
		headerText = WidgetTitle,
		headerDescription = WidgetDescription,
		informationPopoverText = InformationPopoverText,
		onInformationIconActivated = UseOpenInformationPopoverModuleResult,
		seeAllCallback = if FFlagAXSduiSeeAllClickLogging then v2 else p1.onSeeAll,
		seeAllRef = if FFlagAXSduiSeeAllClickLogging then v1 else nil,
		itemsPerRow = ItemsPerRow,
		itemGap = Medium,
		itemWidth = ItemWidth,
		canvasWidth = NewSmallest,
		carouselItemCount = math.max(1, Smallest),
		carouselIndex = UseStateResult.cardWindowIndex,
		visibleItems = ReactModule.useMemo(function()
			-- upvalues: Content (copy), Smallest1 (copy)
			local Content1 = Content or {}
			local List = {}
			
			for i = 1, Smallest1 do
				local ContentEntry = Content1[i]
				local Data = {
					id = if ContentEntry then ContentEntry.id else nil,
					type = if ContentEntry then ContentEntry.type else nil
				}
				Data.absoluteIndex = i
				Data.gridInformation = { row = 1, column = i }
				table.insert(List, Data)
			end
			return List
		end, { Content, Smallest1 }),
		renderTile = function(p2, Index)
			-- upvalues: buildPerTileAnalyticsInfo (copy), ReactModule (upval), WidgetTileWithImpressionsTagging (copy), ItemWidth (copy), WidgetInfo (copy), WidgetConstantsModule (upval), FFlagAXWidgetTileRemoveUnusedProps (upval), UseMemoResult (copy), p1 (copy), ItemsPerRow (copy), FooterVisibilityFromItemFootersModule (copy), Text (copy)
			return ReactModule.createElement(WidgetTileWithImpressionsTagging, {
				size = UDim2.new(0, ItemWidth, 0, 0),
				cardStyle = if WidgetInfo and WidgetInfo.template then WidgetInfo.template.cardStyle else nil,
				contentType = p2.type or WidgetConstantsModule.ContentType.Asset,
				tileContentType = if FFlagAXWidgetTileRemoveUnusedProps then nil else WidgetInfo and WidgetInfo.type,
				contentId = p2.id or "",
				index = Index,
				refCache = UseMemoResult,
				resultsListRef = p1.gridRef,
				itemDetailsPeekViewRefs = p1.itemDetailsPeekViewRefs,
				itemsPerRow = ItemsPerRow,
				analyticsItemCountPerPage = ItemsPerRow,
				isCreatorNameVisible = FooterVisibilityFromItemFootersModule.isCreatorNameVisible,
				isTitleVisible = FooterVisibilityFromItemFootersModule.isTitleVisible,
				isPriceVisible = FooterVisibilityFromItemFootersModule.isPriceVisible,
				impressionsTag = Text,
				widgetAnalyticsInfo = buildPerTileAnalyticsInfo(p2, Index),
				onThumbnailLoaded = p1.onThumbnailLoaded
			})
		end,
		onScrollChanged = UseResult,
		containerRef = UseRefResult,
		impressionsKey = Text,
		widgetRow = p1.widgetRow,
		onItemsUpdatedSignal = UseOnRequestImpressionsSignalModuleResult,
		onImpressionsDetected = UseOnCatalogSortImpressionsDetectedCallbackModule({
			widgetInfo = WidgetInfo,
			widgetAnalyticsInfo = p1.widgetAnalyticsInfo,
			widgetRow = p1.widgetRow,
			itemsPerRow = ItemsPerRow,
			uiTreatmentType = Carousel
		}),
		filterImpressionFunc = UseComposedImpressionFilterModuleResult1,
		carouselMargin = UseTokensResult.Margin.Large,
		carouselArrowStyleProps = CarouselArrowStyleProps,
		horizontalMargin = p1.horizontalMargin,
		widgetId = Id,
		ref = Ref
	}
end