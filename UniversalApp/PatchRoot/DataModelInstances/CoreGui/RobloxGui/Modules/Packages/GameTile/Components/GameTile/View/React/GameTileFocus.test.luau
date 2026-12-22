local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("GameTile default focus", function()
	-- upvalues: ItFunction (copy), v1 (copy), CreateViewModelParentModule (copy), GameTileModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD register the default-focus ref on the tile root only while the tile is the resolved target", function()
		-- upvalues: v1 (upval), CreateViewModelParentModule (upval), GameTileModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		v1.installHost()
		local List = {}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			defaultFocusRef = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		table.insert(v1.disposers, ViewModelParentModule2)
		local Child = ViewModelParentModule.createChild(GameTileModule.definition, function()
			-- upvalues: v1 (upval)
			return v1.tileInputs({ universeId = "1" })
		end)
		local Child1 = ViewModelParentModule.createChild(GameTileModule.definition, function()
			-- upvalues: v1 (upval)
			return v1.tileInputs({ universeId = "2" })
		end)
		ViewModelParentModule.defaultFocus({ target = Child })
		local ReactResult = GameTileModule.react()
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Target = TypedReactModule.createElement(ReactResult, { viewModel = Child() }),
			Other = TypedReactModule.createElement(ReactResult, { viewModel = Child1() })
		}))
		local List1 = {}
		
		for _, value in List do
			if value ~= nil then
				table.insert(List1, value)
			end
		end
		ExpectFunction(#List1).toBe(1)
		Child().onSelectionGained()
		ExpectFunction(Child().selection(false).selectedGuiObject(false)).toBe(List1[1])
		Child1().onSelectionGained()
		ExpectFunction(Child1().selection(false).selectedGuiObject(false)).never.toBe(List1[1])
	end)
end)