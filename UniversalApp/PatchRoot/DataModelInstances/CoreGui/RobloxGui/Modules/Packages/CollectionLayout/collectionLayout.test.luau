local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local CalculateColumnCountModule = require(Parent.CollectionLayout.calculateColumnCount)
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local GetVerticalGapModule = require(Parent.CollectionLayout.getVerticalGap)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)
local ValueSetsModule = require(script.Parent.ValueSets)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local list = {
	CollectionItemSizeModule.XSmall,
	CollectionItemSizeModule.Small,
	CollectionItemSizeModule.Medium,
	CollectionItemSizeModule.Large,
	CollectionItemSizeModule.XLarge
}
DescribeFunction("resolveItemsPerRow", function()
	-- upvalues: ItFunction (copy), ValueSetsModule (copy), list (copy), ExpectFunction (copy), ResolveItemsPerRowModule (copy)
	ItFunction("matches every row of the LuaAppsLive table on both sides of its boundary, for every size", function()
		-- upvalues: ValueSetsModule (upval), list (upval), ExpectFunction (upval), ResolveItemsPerRowModule (upval)
		local LuaAppsLive = ValueSetsModule.get("LuaAppsLive")
		
		for i, value in LuaAppsLive do
			for _, value1 in list do
				if value.maxWidth == 1e999 then
					ExpectFunction(ResolveItemsPerRowModule("LuaAppsLive", 100000, value1)).toBe(value.items[value1])
				else
					ExpectFunction(ResolveItemsPerRowModule("LuaAppsLive", value.maxWidth, value1)).toBe(value.items[value1])
					ExpectFunction(ResolveItemsPerRowModule("LuaAppsLive", value.maxWidth + 1, value1)).toBe(LuaAppsLive[i + 1].items[value1])
				end
			end
		end
	end)
	ItFunction("gives the AppFrameworkSpecification set LuaAppsLive's table (one table for both value sets)", function()
		-- upvalues: list (upval), ExpectFunction (upval), ResolveItemsPerRowModule (upval)
		for _, value in {
			0, 499, 500, 1000, 1919, 1920, 5000
		} do
			for _, value1 in list do
				ExpectFunction(ResolveItemsPerRowModule("AppFrameworkSpecification", value, value1)).toBe(ResolveItemsPerRowModule("LuaAppsLive", value, value1))
			end
		end
	end)
end)
DescribeFunction("collection layout stores", function()
	-- upvalues: ItFunction (copy), TokenScaleAtPreferenceModule (copy), Callback (copy), GetMainCollectionLayoutStoreModule (copy), ExpectFunction (copy), ValueSetsModule (copy), CollectionItemSizeModule (copy), SignalsModule (copy), CreateScopedCollectionLayoutStoreModule (copy)
	ItFunction("main store: items per row use the viewport in design space (token scale 1.5)", function()
		-- upvalues: TokenScaleAtPreferenceModule (upval), Callback (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval), ValueSetsModule (upval), CollectionItemSizeModule (upval)
		local KenScaleAtPreferenceModule: number = TokenScaleAtPreferenceModule(1.5)
		local _, CallbackResult2 = Callback({
			viewport = Vector2.new(1000 * KenScaleAtPreferenceModule, 800)
		})
		CallbackResult2.setTokenScale(1.5)
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		ExpectFunction(MainCollectionLayoutStoreModule.getContainerWidth(false)).toBe(1000 * KenScaleAtPreferenceModule)
		ExpectFunction(MainCollectionLayoutStoreModule.getDesignSpaceContainerWidth(false)).toBe(1000)
		local LuaAppsLive = ValueSetsModule.get("LuaAppsLive")
		local LuaAppsLiveEntry = LuaAppsLive[#LuaAppsLive]
		
		for i = #LuaAppsLive, 1, -1 do
			if LuaAppsLive[i].maxWidth >= 1000 then
				LuaAppsLiveEntry = LuaAppsLive[i]
			end
		end
		ExpectFunction(MainCollectionLayoutStoreModule.getItemsPerRow[CollectionItemSizeModule.XSmall](false)).toBe(LuaAppsLiveEntry.items[CollectionItemSizeModule.XSmall])
		ExpectFunction(MainCollectionLayoutStoreModule.getItemsPerRow[CollectionItemSizeModule.Large](false)).toBe(LuaAppsLiveEntry.items[CollectionItemSizeModule.Large])
		ExpectFunction(MainCollectionLayoutStoreModule.getItemCountsForAllCategories(false)).toEqual(LuaAppsLiveEntry.items)
	end)
	ItFunction("main store: measured tracks the content-region override, not the viewport fallback", function()
		-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval), SignalsModule (upval)
		Callback({ viewport = Vector2.new(1024, 768) })
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		ExpectFunction(MainCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(false)
		ExpectFunction(MainCollectionLayoutStoreModule.getContainerWidth(false)).toBe(1024)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		MainCollectionLayoutStoreModule.setContentRegionWidthSource(Signal)
		ExpectFunction(MainCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(false)
		ExpectFunction(MainCollectionLayoutStoreModule.getContainerWidth(false)).toBe(0)
		Signal2(500)
		ExpectFunction(MainCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(true)
		ExpectFunction(MainCollectionLayoutStoreModule.getContainerWidth(false)).toBe(500)
	end)
	ItFunction("main store: one per runtime host", function()
		-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval)
		Callback()
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		ExpectFunction(GetMainCollectionLayoutStoreModule()).toBe(MainCollectionLayoutStoreModule)
		Callback()
		ExpectFunction(GetMainCollectionLayoutStoreModule()).never.toBe(MainCollectionLayoutStoreModule)
	end)
	ItFunction("scoped store: uses the main store's width until measured, then its own, kept through a 0", function()
		-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), CreateScopedCollectionLayoutStoreModule (upval), ExpectFunction (upval), CollectionItemSizeModule (upval)
		Callback({ viewport = Vector2.new(1024, 768) })
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local ScopedCollectionLayoutStoreModule = CreateScopedCollectionLayoutStoreModule(MainCollectionLayoutStoreModule, Signal)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(false)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getContainerWidth(false)).toBe(1024)
		Signal2(500)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(true)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getContainerWidth(false)).toBe(500)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getItemsPerRow[CollectionItemSizeModule.XSmall](false)).toBe(4)
		Signal2(0)
		ExpectFunction(ScopedCollectionLayoutStoreModule.getContainerWidth(false)).toBe(500)
		MainCollectionLayoutStoreModule.setContentRegionWidthSource((SignalsModule.createSignal(700)))
		ExpectFunction(CreateScopedCollectionLayoutStoreModule(MainCollectionLayoutStoreModule, (SignalsModule.createSignal(0))).getContainerWidth(false)).toBe(700)
	end)
end)
DescribeFunction("collection math", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), ItFunction (copy), ExpectFunction (copy), CalculateColumnCountModule (copy), CalculateItemWidthModule (copy), GetVerticalGapModule (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback()
	end)
	ItFunction("the ArgCheck asserts reject bad input", function()
		-- upvalues: ExpectFunction (upval), CalculateColumnCountModule (upval)
		ExpectFunction(function()
			-- upvalues: CalculateColumnCountModule (upval)
			CalculateColumnCountModule(0, 10, 2, 10, 100)
		end).toThrow()
		ExpectFunction(function()
			-- upvalues: CalculateColumnCountModule (upval)
			CalculateColumnCountModule(10, -1, 2, 10, 100)
		end).toThrow()
		ExpectFunction(CalculateColumnCountModule(10, 0, 2, 10, 100)).toBe(10)
	end)
	ItFunction("calculateItemWidth: width, bad column count, too small container", function()
		-- upvalues: CalculateItemWidthModule (upval), ExpectFunction (upval)
		local function width(p1, p2, p3, p4)
			-- upvalues: CalculateItemWidthModule (copy)
			return CalculateItemWidthModule(p1, p2, p3, p4, { carouselPeek = 0 })
		end
		
		ExpectFunction(width(3, 10, 12, 104)).toBe(20)
		ExpectFunction(width(3, 0, 12, 84)).toBe(20)
		ExpectFunction(width(3, 0, 0, 60)).toBe(20)
		ExpectFunction(width(0, 10, 12, 104)).toBe(0)
		ExpectFunction(width(-1, 10, 12, 104)).toBe(0)
		ExpectFunction(width(3, 10, 12, 0)).toBe(1)
		ExpectFunction(width(3, 10, 12, -1)).toBe(1)
	end)
	ItFunction("calculateItemWidth: the carousel peek is subtracted beside the margins", function()
		-- upvalues: ExpectFunction (upval), CalculateItemWidthModule (upval)
		ExpectFunction(CalculateItemWidthModule(3, 10, 12, 124, { carouselPeek = 20 })).toBe(20)
	end)
	ItFunction("calculateColumnCount: min count wins over min width; max count caps; width respected; even only", function()
		-- upvalues: CalculateColumnCountModule (upval), ExpectFunction (upval)
		ExpectFunction(CalculateColumnCountModule(50, 10, 2, 10, 100)).toBe(2)
		ExpectFunction(CalculateColumnCountModule(1, 1, 2, 10, 1000)).toBe(10)
		
		for i = 1, 50, 3 do
			ExpectFunction(100 / CalculateColumnCountModule(i, 0, 2, 10, 100)).toBeGreaterThanOrEqual(i)
		end
		for i1 = 1, 20, 3 do
			local ColumnCountModule = CalculateColumnCountModule(i1, 20, 2, 10, 100)
			ExpectFunction((100 - 20 * (ColumnCountModule - 1)) / ColumnCountModule).toBeGreaterThanOrEqual(i1)
			ExpectFunction(CalculateColumnCountModule(i1, 20, 2, 10, 100, true) % 2).toBe(0)
		end
	end)
	ItFunction("getVerticalGap is Gap.Large", function()
		-- upvalues: ExpectFunction (upval), GetVerticalGapModule (upval)
		ExpectFunction(GetVerticalGapModule({ Gap = { Large = 16 } })).toBe(16)
	end)
end)