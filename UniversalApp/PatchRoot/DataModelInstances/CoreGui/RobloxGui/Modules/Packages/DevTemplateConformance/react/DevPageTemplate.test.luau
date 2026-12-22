local Parent = script:FindFirstAncestor("DevTemplateConformance").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local DevPagesModule = require(Parent.DevPages.DevPages)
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
	-- upvalues: Callback (copy), config (copy), DevPagesModule (copy), Callback2 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local CallbackResult = Callback(nil, { localeTables = { ["en-us"] = config } })
	
	if p1 then
		CallbackResult.respond(p1)
	end
	local LoadResult = DevPagesModule.MockRootDiscovery.load()
	
	return CallbackResult, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, { Page = Callback2(LoadResult).element(LoadResult.react()) })))
end

DescribeFunction("page template v3", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), config (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("shows the error slot and settles the page when the load fails", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), config (upval)
		local _, MountResult2 = mount(function()
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult2 (copy), config (upval)
			ExpectFunction(MountResult2.getByText(config["CommonUI.Messages.Response.PageError"])).toBeDefined()
			ExpectFunction(MountResult2.getByTestId("PageBody")).toBeDefined()
		end)
	end)
end)