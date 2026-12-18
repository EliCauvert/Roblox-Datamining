local CollectionViewTypesModule = require(script.CollectionViewTypes)
local CalculateSpanAwareGridsModule = require(script.calculateSpanAwareGrids)

return {
	["jest.config"] = script["jest.config"],
	["jest.bench.config"] = script["jest.bench.config"],
	CollectionCarousel = require(script.Carousel.CollectionCarousel),
	CollectionGrid = require(script.Grid.CollectionGrid),
	CollectionViewTypes = CollectionViewTypesModule,
	CollectionLayoutCalculators = require(script.CollectionLayoutCalculators),
	calculateItemWidth = require(script.calculateItemWidth),
	calculateNumColumns = require(script.calculateNumColumns),
	useCollectionLayoutParams = require(script.useCollectionLayoutParams),
	useCollectionLayoutConfig = if require(script.Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext then require(script.useCollectionLayoutConfig) else nil,
	useCollectionImpressionsSignal = require(script.useCollectionImpressionsSignal),
	usePageSideMargin = require(script.usePageSideMargin),
	useCollectionSizeBindings = require(script.useCollectionSizeBindings),
	maybeForceDarkTheme = require(script.maybeForceDarkTheme),
	CarouselScrollButtons = require(script.Carousel.CarouselScrollButtons),
	useKeptCarouselScrollPosition = require(script.Carousel.useKeptCarouselScrollPosition),
	KEPT_CAROUSEL_POSITIONS_SLOT = require(script.Carousel.RestoredCarouselScrollPosition).KEPT_SLOT,
	KEPT_CAROUSEL_POSITION_TOLERANCE = require(script.Carousel.RestoredCarouselScrollPosition).POSITION_TOLERANCE,
	CollectionHeader = require(script.CollectionHeader),
	checkAndFormatPossibleLink = require(script.checkAndFormatPossibleLink),
	CollectionItemSize = CollectionViewTypesModule.CollectionItemSize,
	useCollectionLayout = require(script.CollectionLayoutStore.useCollectionLayout),
	CollectionLayoutStoreProvider = require(script.CollectionLayoutStore.CollectionLayoutStoreProvider),
	CollectionLayoutStoreContext = require(script.CollectionLayoutStore.CollectionLayoutStoreContext),
	createColumnSpanCollectionLayoutStore = require(script.CollectionLayoutStore.createColumnSpanCollectionLayoutStore),
	getItemsPerRow = require(script.CollectionLayoutStore.CollectionBreakpointConfig).getItemsPerRow,
	getMainCollectionLayoutStore = require(script.CollectionLayoutStore.getMainCollectionLayoutStore),
	calculateSpanAwareGrids = CalculateSpanAwareGridsModule.calculateSpanAwareGrids,
	processOneGrid = CalculateSpanAwareGridsModule.processOneGrid
}