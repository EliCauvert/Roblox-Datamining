local Parent = script:FindFirstAncestor("GameTile").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Count = 0
JestGlobalsModule.jest.mock(Parent.GameTile.Components.GameTile.View.React.GameTileView, function()
	-- upvalues: Parent (copy), Count (ref)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
	
	return function(p1)
		-- upvalues: Count (upval), UseViewModelModule (copy), TypedReactModule (copy)
		Count += 1
		UseViewModelModule(p1.viewModel)
		
		return TypedReactModule.createElement("Frame", { ref = p1.viewModel.onGuiObjectChanged })
	end
end)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local ReactResult = GameTileModule.react()
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
DescribeFunction("GameTile", function()
	-- upvalues: ItFunction (copy), Callback (copy), List (copy), CreateViewModelParentModule (copy), SignalsModule (copy), GameTileModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ReactResult (copy), ExpectFunction (copy), Count (ref)
	ItFunction("SHOULD NOT render the View when only the inputs the ViewModel alone reads change", function()
		-- upvalues: Callback (upval), List (upval), CreateViewModelParentModule (upval), SignalsModule (upval), GameTileModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ReactResult (upval), ExpectFunction (upval), Count (upval)
		local _, CallbackResult2 = Callback(nil)
		table.insert(List, CallbackResult2.destroy)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local Signal, Signal2 = SignalsModule.createSignal({ universeId = "1", placeId = "2", appPage = "Home" })
		ReactTestingLibraryModule.render(TypedReactModule.createElement(ReactResult, {
			viewModel = ViewModelParentModule.createChild(GameTileModule.definition, Signal)()
		}))
		ExpectFunction(Count).toBe(1)
		local Copy = table.clone(Signal(false))
		Copy.appPage = "Charts"
		Copy.isFeedbackEnabled = true
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy), Copy (copy)
			Signal2(Copy)
		end)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD hand the GuiObject to the ViewModel the View is bound to, and take it from the previous one", function()
		-- upvalues: Callback (upval), List (upval), CreateViewModelParentModule (upval), SignalsModule (upval), GameTileModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ReactResult (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback(nil)
		table.insert(List, CallbackResult2.destroy)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		
		local function create(UniverseId)
			-- upvalues: SignalsModule (upval), ViewModelParentModule (copy), GameTileModule (upval)
			local v1 = ViewModelParentModule.createChild(GameTileModule.definition, (SignalsModule.createSignal({ placeId = "2", appPage = "Home", universeId = UniverseId })))()
			v1.onSelectionGained()
			
			return v1
		end
		
		local _1 = create("1")
		local _3 = create("3")
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(ReactResult, { viewModel = _1 }))
		ExpectFunction(_1.selection(false).selectedGuiObject(false)).never.toBeNil()
		ExpectFunction(_3.selection(false).selectedGuiObject(false)).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: RenderResult (copy), TypedReactModule (upval), ReactResult (upval), _3 (copy)
			RenderResult.rerender(TypedReactModule.createElement(ReactResult, { viewModel = _3 }))
		end)
		ExpectFunction(_1.selection(false).selectedGuiObject(false)).toBeNil()
		ExpectFunction(_3.selection(false).selectedGuiObject(false)).never.toBeNil()
	end)
end)