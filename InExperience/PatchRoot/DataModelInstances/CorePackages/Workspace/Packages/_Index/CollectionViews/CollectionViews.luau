-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CollectionViewTypesModule = require(script.CollectionViewTypes)
local CalculateSpanAwareGridsModule = require(script.calculateSpanAwareGrids)
local CalculateSpanAwareGrids = CalculateSpanAwareGridsModule.calculateSpanAwareGrids
local ProcessOneGrid = CalculateSpanAwareGridsModule.processOneGrid
local FFlagLuaAppLayoutParamsInContext = require(script.Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext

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
	useCollectionLayoutConfig = if FFlagLuaAppLayoutParamsInContext then require(script.useCollectionLayoutConfig) else nil,
	useCollectionImpressionsSignal = require(script.useCollectionImpressionsSignal),
	usePageSideMargin = require(script.usePageSideMargin),
	useCollectionSizeBindings = require(script.useCollectionSizeBindings),
	maybeForceDarkTheme = require(script.maybeForceDarkTheme),
	CarouselScrollButtons = require(script.Carousel.CarouselScrollButtons),
	CollectionHeader = require(script.CollectionHeader),
	checkAndFormatPossibleLink = require(script.checkAndFormatPossibleLink),
	CollectionItemSize = CollectionViewTypesModule.CollectionItemSize,
	useCollectionLayout = require(script.CollectionLayoutStore.useCollectionLayout),
	CollectionLayoutStoreProvider = require(script.CollectionLayoutStore.CollectionLayoutStoreProvider),
	CollectionLayoutStoreContext = require(script.CollectionLayoutStore.CollectionLayoutStoreContext),
	createColumnSpanCollectionLayoutStore = require(script.CollectionLayoutStore.createColumnSpanCollectionLayoutStore),
	getItemsPerRow = require(script.CollectionLayoutStore.CollectionBreakpointConfig).getItemsPerRow,
	getMainCollectionLayoutStore = require(script.CollectionLayoutStore.getMainCollectionLayoutStore),
	calculateSpanAwareGrids = CalculateSpanAwareGrids,
	processOneGrid = ProcessOneGrid
}