local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GameTileActiveFriendsFooterModule = require(Components.GameTileActiveFriendsFooter)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _()
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), MeasureMountModule (copy), GameTileActiveFriendsFooterModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local function once()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		Callback({ viewport = Vector2.new(500, 800) })
		local v1, v2 = CreateViewModelParentModule({})
		local v3 = MeasureMountModule(function()
			-- upvalues: v1 (copy), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 800) }, TypedReactModule.createElement(GameTileActiveFriendsFooterModule.react(), {
				viewModel = v1.createChild(GameTileActiveFriendsFooterModule.definition, (SignalsModule.createSignal({})))(false)
			}))))
		end)
		v3.stop()
		ReactTestingLibraryModule.cleanup()
		v2()
		
		return v3
	end
	
	once()
	
	return (once())
end

DescribeFunction("GameTileActiveFriendsFooter render count", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), MeasureMountModule (copy), GameTileActiveFriendsFooterModule (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD draw its View and the TileFooter View once each on mount", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local function once()
			-- upvalues: Callback (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			Callback({ viewport = Vector2.new(500, 800) })
			local v1, v2 = CreateViewModelParentModule({})
			local v3 = MeasureMountModule(function()
				-- upvalues: v1 (copy), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 800) }, TypedReactModule.createElement(GameTileActiveFriendsFooterModule.react(), {
					viewModel = v1.createChild(GameTileActiveFriendsFooterModule.definition, (SignalsModule.createSignal({})))(false)
				}))))
			end)
			v3.stop()
			ReactTestingLibraryModule.cleanup()
			v2()
			
			return v3
		end
		
		once()
		ExpectFunction(once().renders).toEqual({ GameTileActiveFriendsFooterView = 1, TileFooterView = 1 })
	end)
end)