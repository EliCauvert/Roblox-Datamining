local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local UseCollectionLayoutModule = require(Parent.CollectionLayout.View.React.useCollectionLayout)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetVerticalGapModule = require(Parent.CollectionLayout.getVerticalGap)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function withFoundation(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, p1)
end

local function renderHook(Small, p1)
	-- upvalues: UseCollectionLayoutModule (copy), TypedReactModule (copy), FoundationModule (copy), RenderFunction (copy), withFoundation (copy)
	local Count = 0
	local ProbeByTestId = RenderFunction(withFoundation({
		Node = TypedReactModule.createElement(function()
			-- upvalues: Count (ref), UseCollectionLayoutModule (upval), Small (copy), p1 (copy), TypedReactModule (upval), FoundationModule (upval)
			Count += 1
			local UseCollectionLayoutModuleResult = UseCollectionLayoutModule(Small, p1)
			
			return TypedReactModule.createElement(FoundationModule.Text, {
				testId = "probe",
				tag = "auto-xy",
				Text = TypedReactModule.joinBindings({
					UseCollectionLayoutModuleResult.margin,
					UseCollectionLayoutModuleResult.gutter,
					UseCollectionLayoutModuleResult.carouselPeek,
					UseCollectionLayoutModuleResult.verticalGap,
					UseCollectionLayoutModuleResult.itemsPerRow
				}):map(function(List): string
					return table.concat(List, ",")
				end)
			})
		end)
	})).getByTestId("probe")
	
	return function()
		-- upvalues: ProbeByTestId (copy)
		return ProbeByTestId.Text
	end, function()
		-- upvalues: Count (ref)
		return Count
	end
end

local function expectedText(p1, Small): string
	-- upvalues: GetCompositionLayoutModule (copy), GetVerticalGapModule (copy), GetStoreModule (copy), ResolveItemsPerRowModule (copy)
	local Layout = GetCompositionLayoutModule().getLayout(false)
	
	return table.concat({
		Layout.margin,
		Layout.gutter,
		Layout.carouselPeek,
		GetVerticalGapModule(GetStoreModule().getTokens(false)),
		ResolveItemsPerRowModule("LuaAppsLive", p1, Small)
	}, ",")
end

DescribeFunction("useCollectionLayout", function()
	-- upvalues: ItFunction (copy), Callback (copy), renderHook (copy), CollectionItemSizeModule (copy), GetMainCollectionLayoutStoreModule (copy), ExpectFunction (copy), expectedText (copy), SignalsModule (copy), CreateScopedCollectionLayoutStoreModule (copy), ActFunction (copy)
	ItFunction("gives margin, gutter, peek, row gap and items per row, following the viewport without re-rendering", function()
		-- upvalues: Callback (upval), renderHook (upval), CollectionItemSizeModule (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval), expectedText (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(500, 800) })
		local RenderHookResult, RenderHookResult2 = renderHook(CollectionItemSizeModule.Small, GetMainCollectionLayoutStoreModule())
		ExpectFunction(RenderHookResult()).toBe(expectedText(500, CollectionItemSizeModule.Small))
		local RenderHookResultResult = RenderHookResult2()
		CallbackResult2.setViewportSize(Vector2.new(1300, 800))
		ExpectFunction(RenderHookResult()).toBe(expectedText(1300, CollectionItemSizeModule.Small))
		ExpectFunction(RenderHookResult2()).toBe(RenderHookResultResult)
	end)
	ItFunction("reads items per row from the store it is given: the viewport's until measured, then the container's width", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), renderHook (upval), CollectionItemSizeModule (upval), ExpectFunction (upval), expectedText (upval), ActFunction (upval)
		Callback({ viewport = Vector2.new(1300, 800) })
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local RenderHookResult, RenderHookResult2 = renderHook(CollectionItemSizeModule.Small, (CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), Signal)))
		ExpectFunction(RenderHookResult()).toBe(expectedText(1300, CollectionItemSizeModule.Small))
		local RenderHookResultResult = RenderHookResult2()
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(500)
		end)
		ExpectFunction(RenderHookResult()).toBe(expectedText(500, CollectionItemSizeModule.Small))
		ExpectFunction(RenderHookResult2()).toBe(RenderHookResultResult)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(1000)
		end)
		ExpectFunction(RenderHookResult()).toBe(expectedText(1000, CollectionItemSizeModule.Small))
	end)
end)
DescribeFunction("useCollectionLayout cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), TypedReactModule (copy), UseCollectionLayoutModule (copy), CollectionItemSizeModule (copy), GetMainCollectionLayoutStoreModule (copy), ExpectFunction (copy), RenderFunction (copy), withFoundation (copy)
	ItFunction("SHOULD subscribe to no more React contexts per consumer than lua-apps does (1)", function()
		-- upvalues: Callback (upval), TypedReactModule (upval), UseCollectionLayoutModule (upval), CollectionItemSizeModule (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval), RenderFunction (upval), withFoundation (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local UseContextFunction = TypedReactModule.useContext
		local Count = 0
		
		function TypedReactModule.useContext(...)
			-- upvalues: Count (ref), UseContextFunction (copy)
			Count += 1
			
			return UseContextFunction(...)
		end
		
		local function Probe()
			-- upvalues: Count (ref), UseCollectionLayoutModule (upval), CollectionItemSizeModule (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval)
			local Count1 = Count
			UseCollectionLayoutModule(CollectionItemSizeModule.Small, GetMainCollectionLayoutStoreModule())
			ExpectFunction(Count - Count1).toBeLessThanOrEqual(1)
			
			return nil
		end
		
		local Success, Result = pcall(function()
			-- upvalues: RenderFunction (upval), withFoundation (upval), TypedReactModule (upval), Probe (copy)
			RenderFunction(withFoundation({ Node = TypedReactModule.createElement(Probe) }))
		end)
		TypedReactModule.useContext = UseContextFunction
		
		if not Success then
			error(Result, 0)
		end
	end)
end)