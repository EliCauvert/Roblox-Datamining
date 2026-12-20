local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActivateGameNotInterestedModule = require(GameTile.activateGameNotInterested)
local UndoGameNotInterestedModule = require(GameTile.undoGameNotInterested)
local NotInterestedTelemetryModule = require(script.Parent.Generated.NotInterestedTelemetry)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function _(p1)
	-- upvalues: Parent (copy)
	return require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get(p1).getHiddenGames(false)
end

local function callsOf(p1, HostInterface, Method)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == HostInterface and call.method == Method then
			table.insert(List, call.arguments)
		end
	end
	return List
end

local _ = function(p2)
	-- upvalues: TryJsonDecodeFunction (copy)
	return TryJsonDecodeFunction(p2.body).userSignalEvents[1]
end

DescribeFunction("activateGameNotInterested", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), ActivateGameNotInterestedModule (copy), Parent (copy), callsOf (copy), TryJsonDecodeFunction (copy), UndoGameNotInterestedModule (copy), NotInterestedTelemetryModule (copy)
	ItFunction("hides the game in its collection, offers feedback and sends NotInterested true; undo reverses it", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), ActivateGameNotInterestedModule (upval), Parent (upval), callsOf (upval), TryJsonDecodeFunction (upval), UndoGameNotInterestedModule (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		ExpectFunction(ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games",
			isSponsored = true
		})).toBe(true)
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").getHiddenGames(false)["1818"]).toBe(true)
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("other").getHiddenGames(false)["1818"]).toBeNil()
		local Transients = callsOf(CallbackResult, "transients", "showSnackbar")
		ExpectFunction(#Transients).toBe(1)
		ExpectFunction(Transients[1][1].title).toBe("Feature.GameDetails.Message.HelpImproveExperience")
		ExpectFunction(Transients[1][1].action.label).toBe("Feature.GameDetails.Action.GiveFeedback")
		ExpectFunction(Transients[1][1].shouldShowCloseAffordance).toBe(true)
		local Transport = callsOf(CallbackResult, "transport", "request")
		ExpectFunction(#Transport).toBe(1)
		ExpectFunction(Transport[1][1].method).toBe("POST")
		ExpectFunction((string.find(Transport[1][1].url, "/user-signal-http-gateway/v1/user-signal/ingest", 1, true))).never.toBeNil()
		local UserSignalEvent = TryJsonDecodeFunction(Transport[1][1].body).userSignalEvents[1]
		ExpectFunction(UserSignalEvent.signalType).toBe("NotInterested")
		ExpectFunction(UserSignalEvent.signalValueType).toBe("Bool")
		ExpectFunction(UserSignalEvent.signalValue).toEqual({ boolValue = true })
		ExpectFunction(UserSignalEvent.signalEntity).toEqual({
			id = "1818",
			assetType = "SponsoredGame",
			signalOrigin = {
				productSurface = "Games",
				topicId = "100000003",
				subIds = { "100000003" }
			}
		})
		local Count = 0
		UndoGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games",
			onOptimisticUnhide = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").getHiddenGames(false)["1818"]).toBe(false)
		ExpectFunction(Count).toBe(1)
		local Transport1 = callsOf(CallbackResult, "transport", "request")
		ExpectFunction(#Transport1).toBe(2)
		ExpectFunction(TryJsonDecodeFunction(Transport1[2][1].body).userSignalEvents[1].signalValue).toEqual({ boolValue = false })
		ExpectFunction(TryJsonDecodeFunction(Transport1[2][1].body).userSignalEvents[1].signalEntity.assetType).toBe("Game")
	end)
	ItFunction("sends the Home session's omni session id with the signal when there is one", function()
		-- upvalues: Callback (upval), ActivateGameNotInterestedModule (upval), callsOf (upval), ExpectFunction (upval), TryJsonDecodeFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		CallbackResult.session.setSession("level1", "homePageSessionInfo", "home")
		CallbackResult.session.setMetadata("homePageSessionInfo", "omniSessionId", "omni-1")
		ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		local Transport = callsOf(CallbackResult, "transport", "request")
		ExpectFunction(TryJsonDecodeFunction(Transport[1][1].body).userSignalEvents[1].omniSessionId).toBeNil()
		ExpectFunction(TryJsonDecodeFunction(Transport[2][1].body).userSignalEvents[1].omniSessionId).toBe("omni-1")
	end)
	ItFunction("reverts the hide and the undo when the signal fails", function()
		-- upvalues: Callback (upval), ActivateGameNotInterestedModule (upval), ExpectFunction (upval), Parent (upval), UndoGameNotInterestedModule (upval), callsOf (upval), NotInterestedTelemetryModule (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = false, status = 503, body = "", headers = {} }
		end)
		ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").getHiddenGames(false)["1818"]).toBe(false)
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").setGameHidden("1818", true)
		UndoGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").getHiddenGames(false)["1818"]).toBe(true)
		local Transients = callsOf(CallbackResult, "transients", "showSnackbar")
		ExpectFunction(Transients[#Transients][1]).toEqual({
			title = "Feature.Toast.NetworkingError.ServiceUnavailable"
		})
		local Analytics = callsOf(CallbackResult, "analytics", "logCounter")
		ExpectFunction(#Analytics).toBe(2)
		ExpectFunction(Analytics[1][1].eventName).toBe(NotInterestedTelemetryModule.eventNames.Discovery_NotInterestedUserSignalFailed)
	end)
	ItFunction("shows the engine's no-connection message for a signal that never reached the server, and none for an abort", function()
		-- upvalues: Callback (upval), callsOf (upval), ActivateGameNotInterestedModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local config = {
			ok = false,
			status = 0,
			body = "offline",
			headers = {},
			httpError = Enum.HttpError.DnsResolve
		}
		CallbackResult.respond(function()
			-- upvalues: config (ref)
			return config
		end)
		
		local function networkingTitles()
			-- upvalues: callsOf (upval), CallbackResult (copy)
			local List = {}
			
			for _, value in callsOf(CallbackResult, "transients", "showSnackbar") do
				if string.find(value[1].title, "Feature.Toast.NetworkingError.", 1, true) then
					table.insert(List, value[1].title)
				end
			end
			return List
		end
		
		ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		ExpectFunction((networkingTitles())).toEqual({ "Feature.Toast.NetworkingError.UnableToConnect" })
		config = {
			ok = false,
			status = 0,
			body = "aborted",
			headers = {},
			httpError = Enum.HttpError.Aborted
		}
		ActivateGameNotInterestedModule({
			universeId = "1818",
			collectionId = "100000003",
			appPage = "Games"
		})
		ExpectFunction((networkingTitles())).toEqual({ "Feature.Toast.NetworkingError.UnableToConnect" })
		ExpectFunction(#callsOf(CallbackResult, "analytics", "logCounter")).toBe(2)
	end)
	ItFunction("hides nothing without a page", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), ActivateGameNotInterestedModule (upval), Parent (upval), callsOf (upval), NotInterestedTelemetryModule (upval)
		local CallbackResult = Callback()
		ExpectFunction(ActivateGameNotInterestedModule({ universeId = "1818", collectionId = "100000003" })).toBe(false)
		ExpectFunction(require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("100000003").getHiddenGames(false)["1818"]).toBeNil()
		ExpectFunction(#callsOf(CallbackResult, "transport", "request")).toBe(0)
		ExpectFunction(callsOf(CallbackResult, "analytics", "logCounter")[1][1].eventName).toBe(NotInterestedTelemetryModule.eventNames.Discovery_NotInterestedMissingAppPage)
	end)
end)