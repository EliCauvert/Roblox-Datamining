local Parent = script:FindFirstAncestor("SduiCollections").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local config = { renders = 0, withNode = {} }
local SduiCollectionItemFrameView = Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView
JestGlobalsModule.jest.mock(SduiCollectionItemFrameView, function()
	-- upvalues: JestGlobalsModule (copy), SduiCollectionItemFrameView (copy), Parent (copy), config (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(SduiCollectionItemFrameView)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return TypedReactModule.memo(function(p1)
		-- upvalues: config (upval), TypedReactModule (copy), RequireActualResult (copy)
		config.renders += 1
		config.withNode[p1.record.index] = p1.node ~= nil
		
		return TypedReactModule.createElement(RequireActualResult, p1)
	end)
end)
local config1 = { gridView = 0 }
local CollectionGridView = Parent.CollectionViews.Components.CollectionGrid.View.React.CollectionGridView
JestGlobalsModule.jest.mock(CollectionGridView, function()
	-- upvalues: JestGlobalsModule (copy), CollectionGridView (copy), Parent (copy), config1 (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(CollectionGridView)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return function(p1)
		-- upvalues: config1 (upval), TypedReactModule (copy), RequireActualResult (copy)
		config1.gridView += 1
		
		return TypedReactModule.createElement(RequireActualResult, p1)
	end
end)
local CollectionGridEntryModule = require(Parent.Dev.SduiCollectionsDev.View.React.collectionGridEntry)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local SduiCollectionGridViewModule = require(Parent.SduiCollections.Components.SduiCollectionGrid.View.React.SduiCollectionGridView)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local CollectionGridViewsModule = require(Parent.SduiCollections.View.React.ListRows.collectionGridViews)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RenderFunction = ReactTestingLibraryModule.render
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)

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
DescribeFunction("CollectionGrid renders (3 items)", function()
	-- upvalues: config1 (copy), config (copy), Callback (copy), CollectionGridEntryModule (copy), Disposes (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), NoComponent (copy), CollectionGridViewsModule (copy), ItFunction (copy), RenderFunction (copy), TypedReactModule (copy), FoundationModule (copy), SduiCollectionGridModule (copy), ExpectFunction (copy), SduiCollectionGridViewModule (copy)
	local function mount()
		-- upvalues: config1 (upval), config (upval), Callback (upval), CollectionGridEntryModule (upval), Disposes (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), NoComponent (upval), CollectionGridViewsModule (upval)
		config1.gridView = 0
		config.renders = 0
		table.clear(config.withNode)
		Callback({ viewport = Vector2.new(500, 800) })
		local CollectionGridEntryModuleResult = CollectionGridEntryModule({ itemCount = 3 })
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
		
		return CollectionGridEntryModuleResult
	end
	
	ItFunction("SHOULD render the collection-views grid View no more than lua-apps' CollectionGrid (2) WHEN it mounts", function()
		-- upvalues: mount (copy), RenderFunction (upval), TypedReactModule (upval), FoundationModule (upval), SduiCollectionGridModule (upval), ExpectFunction (upval), config1 (upval)
		RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Grid = TypedReactModule.createElement(SduiCollectionGridModule.react(), { viewModel = mount().grid })
		}))
		ExpectFunction(config1.gridView).toBeLessThanOrEqual(2)
	end)
	ItFunction("SHOULD NOT render the collection-views grid View WHEN the sdui View renders with the same rows", function()
		-- upvalues: mount (copy), TypedReactModule (upval), FoundationModule (upval), SduiCollectionGridViewModule (upval), RenderFunction (upval), config1 (upval), ExpectFunction (upval)
		local Grid = mount().grid
		
		local function tree()
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), SduiCollectionGridViewModule (upval), Grid (copy)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Grid = TypedReactModule.createElement(SduiCollectionGridViewModule, { viewModel = Grid })
			})
		end
		
		local GridView = config1.gridView
		RenderFunction(tree()).rerender(tree())
		ExpectFunction(config1.gridView).toBe(GridView)
	end)
	ItFunction("SHOULD render each item frame once, with its node, WHEN the grid mounts (Scroll mode)", function()
		-- upvalues: mount (copy), RenderFunction (upval), TypedReactModule (upval), FoundationModule (upval), SduiCollectionGridModule (upval), ExpectFunction (upval), config (upval)
		RenderFunction(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Grid = TypedReactModule.createElement(SduiCollectionGridModule.react(), { viewModel = mount().grid })
		}))
		ExpectFunction(config.renders).toBe(3)
		ExpectFunction(config.withNode).toEqual({ true, true, true })
	end)
end)