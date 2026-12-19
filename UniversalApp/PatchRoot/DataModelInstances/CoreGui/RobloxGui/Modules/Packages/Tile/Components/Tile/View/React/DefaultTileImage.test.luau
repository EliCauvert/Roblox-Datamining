local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DefaultTileImageModule = require(script.Parent.DefaultTileImage)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("SHOULD render the image component no more than lua-apps' 1 time for a new image", function()
	-- upvalues: Callback (copy), TypedReactModule (copy), FoundationModule (copy), DefaultTileImageModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	Callback()
	local CreateElementFunction = TypedReactModule.createElement
	local Count = 0
	
	function TypedReactModule.createElement(DefaultTileImageModule, ...)
		-- upvalues: FoundationModule (upval), Count (ref), CreateElementFunction (copy)
		if DefaultTileImageModule == FoundationModule.Image then
			Count += 1
		end
		return CreateElementFunction(DefaultTileImageModule, ...)
	end
	
	local Success, Result = pcall(function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), DefaultTileImageModule (upval), ReactTestingLibraryModule (upval), Count (ref)
		local function subject(Image)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), DefaultTileImageModule (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Image = TypedReactModule.createElement(DefaultTileImageModule, { cardCornerRadius = 8, image = Image })
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(subject("rbxassetid://1"))
		Count = 0
		RenderResult.rerender(subject("rbxassetid://2"))
	end)
	TypedReactModule.createElement = CreateElementFunction
	
	if not Success then
		error(Result, 0)
	end
	ExpectFunction(Count).toBeLessThanOrEqual(1)
end)