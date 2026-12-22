local MockRootDiscovery = script:FindFirstAncestor("MockRootDiscovery")
local Parent = MockRootDiscovery.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local NavigationStructureOfModule = require(Parent.AppShell.navigationStructureOf)
local HoldUntilTestEndModule = require(Parent.Dev.HostDev.holdUntilTestEnd)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local MockRootDiscoveryDefinitionModule = require(MockRootDiscovery.Generated.MockRootDiscoveryDefinition)
local MockRootDiscoveryViewModelModule = require(script.Parent.MockRootDiscoveryViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Callback1 = HoldUntilTestEndModule(JestGlobalsModule.afterEach)
local config = { MockPageDiscovery = true, MockContextualScreen = true }

local function load(Body)
	-- upvalues: Callback (copy), CreatePageFunction (copy), MockRootDiscoveryDefinitionModule (copy), JsonAdapterModule (copy), NavigationStructureOfModule (copy), Callback1 (copy), config (copy), CreatePageViewModelModule (copy), MockRootDiscoveryViewModelModule (copy)
	local CallbackResult = Callback()
	CallbackResult.respond(function()
		-- upvalues: Body (copy)
		return { ok = true, status = 200, body = Body, headers = {} }
	end)
	local Page = CreatePageFunction({
		definition = MockRootDiscoveryDefinitionModule,
		adapter = JsonAdapterModule
	})
	NavigationStructureOfModule.register(CallbackResult, Callback1({
		canOpen = function(p1): boolean
			-- upvalues: config (upval)
			return config[p1] == true
		end
	}))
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
	ItFunction("opens nothing for a link the app does not hold", function()
		-- upvalues: load (upval), ExpectFunction (upval)
		local MessageHelloThere, MessageHelloThere2 = load("{\"message\":\"Hello there\"}")
		MessageHelloThere.onOpen("MockUnheldPage")
		ExpectFunction(MessageHelloThere2.recorded.navigations).toEqual({})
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