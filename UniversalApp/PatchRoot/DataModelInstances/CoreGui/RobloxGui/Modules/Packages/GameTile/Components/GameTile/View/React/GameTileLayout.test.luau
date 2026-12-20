local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local GameTileModule = require(Components.GameTile)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
DescribeFunction("GameTile layout", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), ReactTestingLibraryModule (copy), List (copy), Callback (copy), CreateViewModelParentModule (copy), GameTileModule (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy)
	ItFunction("keeps the tile's first frame its settled frame at every width", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), List (upval), Callback (upval), CreateViewModelParentModule (upval), GameTileModule (upval), SignalsModule (upval), TypedReactModule (upval), FoundationModule (upval)
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ReactTestingLibraryModule (upval), List (upval), Callback (upval), CreateViewModelParentModule (upval), GameTileModule (upval), SignalsModule (upval), TypedReactModule (upval), FoundationModule (upval)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 400)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ReactTestingLibraryModule.document
			table.insert(List, function()
				-- upvalues: Frame (copy)
				Frame:Destroy()
			end)
			local _, CallbackResult2 = Callback({ viewport = Vector2.new(XOffset, 400) })
			table.insert(List, CallbackResult2.destroy)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Tile = TypedReactModule.createElement(GameTileModule.react(), {
					viewModel = ViewModelParentModule.createChild(GameTileModule.definition, (SignalsModule.createSignal({ universeId = "1", placeId = "2", appPage = "Charts" })))(false)
				})
			}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
end)