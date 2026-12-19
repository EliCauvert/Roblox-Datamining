local MockRootDiscovery = script:FindFirstAncestor("MockRootDiscovery")
local Parent = MockRootDiscovery.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local MockRootDiscoveryDefinitionModule = require(MockRootDiscovery.Generated.MockRootDiscoveryDefinition)
local MockRootDiscoveryViewModelModule = require(script.Parent.MockRootDiscoveryViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function load(Body)
	-- upvalues: Callback (copy), CreatePageFunction (copy), MockRootDiscoveryDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), MockRootDiscoveryViewModelModule (copy)
	local CallbackResult = Callback()
	CallbackResult.respond(function()
		-- upvalues: Body (copy)
		return { ok = true, status = 200, body = Body, headers = {} }
	end)
	local Page = CreatePageFunction({
		definition = MockRootDiscoveryDefinitionModule,
		adapter = JsonAdapterModule
	})
	local PageViewModelModule = CreatePageViewModelModule({
		resource = Page,
		create = MockRootDiscoveryViewModelModule
	})
	Page.load()
	
	return PageViewModelModule, CallbackResult
end

DescribeFunction("MockRootDiscovery ViewModel", function()
	-- upvalues: ItFunction (copy), load (copy), ExpectFunction (copy)
	ItFunction("opens every link with navigate", function()
		-- upvalues: load (upval), ExpectFunction (upval)
		local MessageHelloThere, MessageHelloThere2 = load("{\"message\":\"Hello there\"}")
		MessageHelloThere.onOpen("MockPageDiscovery")
		MessageHelloThere.onOpen("MockContextualScreen")
		ExpectFunction(MessageHelloThere2.recorded.navigations).toEqual({
			{ method = "navigate", route = "MockPageDiscovery" },
			{ method = "navigate", route = "MockContextualScreen" }
		})
	end)
	ItFunction("exposes the loaded greeting's message", function()
		-- upvalues: ExpectFunction (upval), load (upval)
		ExpectFunction(load("{\"message\":\"Hello there\"}").message(false)).toBe("Hello there")
	end)
	ItFunction("exposes nil when the greeting has no string message", function()
		-- upvalues: ExpectFunction (upval), load (upval)
		ExpectFunction(load("{\"message\":42}").message(false)).toBeNil()
	end)
end)