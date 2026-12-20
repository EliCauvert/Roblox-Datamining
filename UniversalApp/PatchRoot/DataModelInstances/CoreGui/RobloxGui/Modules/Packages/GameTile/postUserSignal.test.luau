local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PostUserSignalModule = require(GameTile.postUserSignal)
local GameTileRequestsModule = require(GameTile.Generated.GameTileRequests)
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("postUserSignal", function()
	-- upvalues: ItFunction (copy), Callback (copy), PostUserSignalModule (copy), ExpectFunction (copy), GameTileRequestsModule (copy), TryJsonDecodeFunction (copy)
	ItFunction("posts a PowerSearch String signal whose value is the payload's JSON", function()
		-- upvalues: Callback (upval), PostUserSignalModule (upval), ExpectFunction (upval), GameTileRequestsModule (upval), TryJsonDecodeFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		PostUserSignalModule({
			searchSessionId = "session-1",
			productSurface = "Games",
			signalType = "AiOverviewSentiment",
			payload = { sentiment = "Positive" }
		}):expect()
		local Arguments = {}
		
		for _, call in CallbackResult.calls do
			if call.hostInterface == "transport" and call.method == "request" then
				table.insert(Arguments, call.arguments[1])
			end
		end
		ExpectFunction(#Arguments).toBe(1)
		ExpectFunction(Arguments[1].method).toBe("POST")
		ExpectFunction((string.find(Arguments[1].url, GameTileRequestsModule.definitions.PostUserSignal.path, 1, true))).never.toBeNil()
		local UserSignalEvent = TryJsonDecodeFunction(Arguments[1].body).userSignalEvents[1]
		ExpectFunction(UserSignalEvent.signalType).toBe("AiOverviewSentiment")
		ExpectFunction(UserSignalEvent.signalValueType).toBe("String")
		ExpectFunction(TryJsonDecodeFunction(UserSignalEvent.signalValue.stringValue)).toEqual({ sentiment = "Positive" })
		ExpectFunction(UserSignalEvent.signalEntity).toEqual({
			id = "session-1",
			assetType = "PowerSearch",
			signalOrigin = {
				productSurface = "Games",
				topicId = "PowerSearch",
				subIds = { "PowerSearch" }
			}
		})
	end)
end)