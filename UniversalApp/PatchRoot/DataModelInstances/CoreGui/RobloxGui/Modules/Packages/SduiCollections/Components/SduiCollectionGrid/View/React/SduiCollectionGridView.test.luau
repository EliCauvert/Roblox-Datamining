local Parent = script:FindFirstAncestor("SduiCollections").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CollectionGridEntryModule = require(Parent.Dev.SduiCollectionsDev.View.React.collectionGridEntry)
local StackingProblemsModule = require(Parent.Dev.CollectionViewsDev.stackingProblems)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local CollectionGridViewsModule = require(Parent.SduiCollections.View.React.ListRows.collectionGridViews)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function NoComponent()
	return nil
end

local Disposes = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Disposes (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, dispos in Disposes do
		dispos()
	end
	table.clear(Disposes)
end)
DescribeFunction("CollectionGridView with reveal", function()
	-- upvalues: ItFunction (copy), Callback (copy), CollectionGridEntryModule (copy), Disposes (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), NoComponent (copy), CollectionGridViewsModule (copy), RenderFunction (copy), TypedReactModule (copy), FoundationModule (copy), SduiCollectionGridModule (copy), StackingProblemsModule (copy), ExpectFunction (copy), ActFunction (copy)
	ItFunction("SHOULD stack every tile above the ones after it WITH the show-more row, before and after a reveal", function()
		-- upvalues: Callback (upval), CollectionGridEntryModule (upval), Disposes (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), NoComponent (upval), CollectionGridViewsModule (upval), RenderFunction (upval), TypedReactModule (upval), FoundationModule (upval), SduiCollectionGridModule (upval), StackingProblemsModule (upval), ExpectFunction (upval), ActFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local CollectionGridEntryModuleResult = CollectionGridEntryModule()
		table.insert(Disposes, CollectionGridEntryModuleResult.dispose)
		GetSduiNodeDefinitionsModule().register("CollectionGrid", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("CollectionGrid", function()
			-- upvalues: NoComponent (upval), CollectionGridViewsModule (upval)
			return {
				component = NoComponent,
				listRowViews = CollectionGridViewsModule
			}
		end)
		local Grid = CollectionGridEntryModuleResult.grid
		local GridResult = Grid.grid(false)
		local Container = RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Grid = TypedReactModule.createElement(SduiCollectionGridModule.react(), { viewModel = Grid })
		})).container
		
		local function showMoreRow()
			-- upvalues: GridResult (copy), Container (copy)
			for _, value in GridResult.listRows(false) do
				if value.kind == "showMore" then
					return Container:FindFirstChild(value.key, true)
				end
			end
			return nil
		end
		
		local function problems()
			-- upvalues: StackingProblemsModule (upval), Container (copy), ExpectFunction (upval)
			local GridTilesResult = StackingProblemsModule.gridTiles(Container)
			ExpectFunction(#GridTilesResult).toBeGreaterThan(0)
			
			return StackingProblemsModule.stackingProblems(Container, GridTilesResult)
		end
		
		ExpectFunction(showMoreRow()).never.toBeNil()
		ExpectFunction(problems()).toEqual({})
		ActFunction(function()
			-- upvalues: CollectionGridEntryModuleResult (copy)
			CollectionGridEntryModuleResult.advance()
		end)
		ExpectFunction(showMoreRow()).never.toBeNil()
		ExpectFunction(problems()).toEqual({})
	end)
end)
DescribeFunction("CollectionGridView render cache", function()
	-- upvalues: ItFunction (copy), Callback (copy), CollectionGridEntryModule (copy), Disposes (copy), CollectionGridViewsModule (copy), TypedReactModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), NoComponent (copy), RenderFunction (copy), FoundationModule (copy), SduiCollectionGridModule (copy), ExpectFunction (copy), ActFunction (copy)
	ItFunction("SHOULD leave the bands that stay mounted alone when a reveal recomputes the grid's rows", function()
		-- upvalues: Callback (upval), CollectionGridEntryModule (upval), Disposes (upval), CollectionGridViewsModule (upval), TypedReactModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), NoComponent (upval), RenderFunction (upval), FoundationModule (upval), SduiCollectionGridModule (upval), ExpectFunction (upval), ActFunction (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local CollectionGridEntryModuleResult = CollectionGridEntryModule()
		table.insert(Disposes, CollectionGridEntryModuleResult.dispose)
		local Tbl = {}
		local Band = CollectionGridViewsModule.band
		
		local function CountingBand(p1)
			-- upvalues: Tbl (copy), TypedReactModule (upval), Band (copy)
			Tbl[p1.band] = (Tbl[p1.band] or 0) + 1
			
			return TypedReactModule.createElement(Band, p1)
		end
		
		GetSduiNodeDefinitionsModule().register("CollectionGrid", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("CollectionGrid", function()
			-- upvalues: NoComponent (upval), CollectionGridViewsModule (copy), CountingBand (copy)
			return {
				component = NoComponent,
				listRowViews = {
					header = CollectionGridViewsModule.header,
					band = CountingBand,
					showMore = CollectionGridViewsModule.showMore
				}
			}
		end)
		local Grid = CollectionGridEntryModuleResult.grid
		local GridResult = Grid.grid(false)
		RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Grid = TypedReactModule.createElement(SduiCollectionGridModule.react(), { viewModel = Grid })
		}))
		local Copy = table.clone(Tbl)
		ExpectFunction(next(Copy) ~= nil).toBe(true)
		ActFunction(function()
			-- upvalues: CollectionGridEntryModuleResult (copy)
			CollectionGridEntryModuleResult.advance()
		end)
		local Count = 0
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		
		for i, value1 in Copy do
			ExpectFunction(Tbl[i]).toBe(value1)
		end
	end)
end)