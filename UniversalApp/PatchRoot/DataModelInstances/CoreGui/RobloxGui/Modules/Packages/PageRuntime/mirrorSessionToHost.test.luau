local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local MirrorSessionToHostModule = require(script.Parent.mirrorSessionToHost)
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("mirrorSessionToHost", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), MirrorSessionToHostModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD set the page session with each non-empty id as metadata until the page detaches", function()
		-- upvalues: Callback (upval), SignalsModule (upval), MirrorSessionToHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal("")
		local Effects = {}
		MirrorSessionToHostModule({
			effect = function(p1)
				-- upvalues: Effects (copy), SignalsModule (upval)
				table.insert(Effects, SignalsModule.createEffect(p1))
			end,
			onDispose = function() end
		}, Signal, { page = "Games", metadataKey = "discoverSessionId" }, {})
		Signal2("first")
		Signal2("")
		Signal2("second")
		
		for _, effect in Effects do
			effect()
		end
		Signal2("third")
		local List = {}
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "session" then
				table.insert(List, { call.method, table.unpack(call.arguments) })
			end
		end
		ExpectFunction(List).toEqual({
			{
				"setSession",
				"level1",
				"discoverPageSessionInfo",
				"discoverPageSessionInfo"
			},
			{
				"setMetadata",
				"discoverPageSessionInfo",
				"discoverSessionId",
				"first"
			},
			{
				"setSession",
				"level1",
				"discoverPageSessionInfo",
				"discoverPageSessionInfo"
			},
			{
				"setMetadata",
				"discoverPageSessionInfo",
				"discoverSessionId",
				"second"
			}
		})
	end)
	ItFunction("SHOULD NOT set the session again on reattach when its id is unchanged, and sets a changed one", function()
		-- upvalues: Callback (upval), SignalsModule (upval), MirrorSessionToHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local First, First2 = SignalsModule.createSignal("first")
		local t = {}
		local config = { page = "Games", metadataKey = "discoverSessionId" }
		
		local function attach()
			-- upvalues: SignalsModule (upval), MirrorSessionToHostModule (upval), First (copy), config (copy), t (copy)
			local Effects = {}
			MirrorSessionToHostModule({
				effect = function(p1)
					-- upvalues: Effects (copy), SignalsModule (upval)
					table.insert(Effects, SignalsModule.createEffect(p1))
				end,
				onDispose = function() end
			}, First, config, t)
			
			return function()
				-- upvalues: Effects (copy)
				for _, effect in Effects do
					effect()
				end
			end
		end
		
		attach()()
		attach()()
		First2("second")
		attach()()
		local Arguments = {}
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "session" and call.method == "setMetadata" then
				table.insert(Arguments, call.arguments[3])
			end
		end
		ExpectFunction(Arguments).toEqual({ "first", "second" })
	end)
	ItFunction("SHOULD mirror only the committed session, its request id under its own key, once per committed id", function()
		-- upvalues: Callback (upval), SignalsModule (upval), MirrorSessionToHostModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal("")
		local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
		local Effects = {}
		MirrorSessionToHostModule({
			effect = function(p1)
				-- upvalues: Effects (copy), SignalsModule (upval)
				table.insert(Effects, SignalsModule.createEffect(p1))
			end,
			onDispose = function() end
		}, Signal, {
			page = "Home",
			metadataKey = "omniSessionId",
			requestIdKey = "requestId"
		}, {}, Signal1)
		Signal2("pending-1")
		Signal2_1({ sessionId = "pending-1", requestId = "req-1" })
		Signal2("pending-2")
		Signal2_1({ sessionId = "pending-2" })
		Signal2_1({ sessionId = "pending-2", requestId = "req-3" })
		
		for _, effect in Effects do
			effect()
		end
		local List = {}
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "session" then
				table.insert(List, { call.method, table.unpack(call.arguments) })
			end
		end
		ExpectFunction(List).toEqual({
			{
				"setSession",
				"level1",
				"homePageSessionInfo",
				"homePageSessionInfo"
			},
			{
				"setMetadata",
				"homePageSessionInfo",
				"requestId",
				"req-1"
			},
			{
				"setMetadata",
				"homePageSessionInfo",
				"omniSessionId",
				"pending-1"
			},
			{
				"setSession",
				"level1",
				"homePageSessionInfo",
				"homePageSessionInfo"
			},
			{
				"setMetadata",
				"homePageSessionInfo",
				"omniSessionId",
				"pending-2"
			}
		})
	end)
end)