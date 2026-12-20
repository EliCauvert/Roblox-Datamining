local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local PagesModule = require(Parent.Pages.Pages)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback2 = TestEntriesModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = {
	["CommonUI.Messages.Response.PageError"] = "Test page error title",
	["Feature.Toast.NetworkingError.SomethingIsWrong"] = "Test page error body",
	["InGame.CommonUI.Button.Retry"] = "Test retry"
}

local function mount(p1)
	-- upvalues: Callback (copy), config (copy), PagesModule (copy), Callback2 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local CallbackResult = Callback(nil, { localeTables = { ["en-us"] = config } })
	
	if p1 then
		CallbackResult.respond(p1)
	end
	local LoadResult = PagesModule.AvatarExperienceRoot.load()
	
	return CallbackResult, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, { Page = Callback2(LoadResult).element(LoadResult.react()) })))
end

DescribeFunction("page template v3", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	local function callsTo(p1, Method)
		local List = {}
		
		for _, call in p1.calls do
			if call.method == Method then
				table.insert(List, call.arguments)
			end
		end
		return List
	end
	
	ItFunction("settles without a load: no request and no interactive mark of its own", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), callsTo (copy)
		local MountResult, MountResult2 = mount()
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult2 (copy)
			ExpectFunction(MountResult2.container).toBeDefined()
		end)
		ExpectFunction((callsTo(MountResult, "markInteractive"))).toEqual({})
		ExpectFunction((callsTo(MountResult, "request"))).toEqual({})
	end)
end)