local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TileInsetImageModule = require(script.Parent.TileInsetImage)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy)
	for _, value in List do
		value.stop()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("SHOULD render the image component no more than lua-apps' 1 time for a new image", function()
	-- upvalues: Callback (copy), TypedReactModule (copy), FoundationModule (copy), TileInsetImageModule (copy), MeasureMountModule (copy), ReactTestingLibraryModule (copy), List (copy), ExpectFunction (copy)
	Callback()
	
	local function subject(Image)
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), TileInsetImageModule (upval)
		return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Image = TypedReactModule.createElement(TileInsetImageModule, {
				imagePadding = 4,
				imageCornerRadius = 4,
				cardCornerRadius = 8,
				image = Image
			})
		})
	end
	
	local RenderResult = nil
	local MeasureMountModuleResult = MeasureMountModule(function()
		-- upvalues: RenderResult (ref), ReactTestingLibraryModule (upval), subject (copy)
		RenderResult = ReactTestingLibraryModule.render(subject("rbxassetid://1"))
	end, { TileInsetImage = "TileInsetImage" })
	table.insert(List, MeasureMountModuleResult)
	local TileInsetImage = MeasureMountModuleResult.renders.TileInsetImage
	RenderResult.rerender(subject("rbxassetid://2"))
	MeasureMountModuleResult.stop()
	ExpectFunction(TileInsetImage).toBe(1)
	ExpectFunction(MeasureMountModuleResult.renders.TileInsetImage - TileInsetImage).toBeLessThanOrEqual(1)
	ExpectFunction(MeasureMountModuleResult.renders.TileInsetImage - TileInsetImage).toBeGreaterThan(0)
end)