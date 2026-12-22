local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { gameTile = 0, tile = 0 }
Jest.mock(Parent.GameTile.Components.GameTile.View.React.GameTileView, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.GameTile.Components.GameTile.View.React.GameTileView)
	
	return function(p1)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.gameTile += 1
		
		return RequireActualResult(p1)
	end
end)
Jest.mock(Parent.Tile.Components.Tile.View.React.TileView, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.Tile.Components.Tile.View.React.TileView)
	
	return function(p1)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.tile += 1
		
		return RequireActualResult(p1)
	end
end)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("GameTile renders", function()
	-- upvalues: ItFunction (copy), v1 (copy), GameTileModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy), config (copy)
	ItFunction("SHOULD render neither the GameTile View nor the Tile View on a selection or its loss", function()
		-- upvalues: v1 (upval), GameTileModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval), config (upval)
		v1.installHost()
		local CreateResult = v1.create(v1.tileInputs())
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Tile = TypedReactModule.createElement(GameTileModule.react(), { viewModel = CreateResult })
		}))
		ExpectFunction(config.gameTile).toBe(1)
		ExpectFunction(config.tile).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onMouseEnter()
		end)
		ExpectFunction(config.gameTile).toBe(2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onMouseLeave()
		end)
		local GameTile = config.gameTile
		local Tile = config.tile
		ReactTestingLibraryModule.act(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onSelectionGained()
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onSelectionLost()
		end)
		ExpectFunction(config.gameTile).toBe(GameTile)
		ExpectFunction(config.tile).toBe(Tile)
	end)
end)