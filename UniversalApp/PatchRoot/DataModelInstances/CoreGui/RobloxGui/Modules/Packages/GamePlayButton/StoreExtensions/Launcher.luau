local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local HoverCoordinatorModule = require(Parent.AppFocus.HoverCoordinator)
local PressCaptureModule = require(Parent.AppFocus.pressCapture)
local IsEngineFeatureEnabledFunction = require(Parent.EngineSignals.engineMembers).isEngineFeatureEnabled
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local PromiseModule = require(Parent.Promise)
local INVITETYPEPRIVATEPARTYSERVER = require(Parent.Squads.SquadsConstants).INVITE_TYPE_PRIVATE_PARTY_SERVER
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local LaunchChecksModule = require(GamePlayButton.launchChecks)
local LaunchPrivatePlaytestModule = require(GamePlayButton.launchPrivatePlaytest)
local GamePlayButtonAnalyticsModule = require(GamePlayButton.GamePlayButtonAnalytics)
local GamePlayButtonRequestsModule = require(GamePlayButton.Generated.GamePlayButtonRequests)
local ReportGamePlayIntentModule = require(GamePlayButton.reportGamePlayIntent)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local StubSurfacesModule = require(GamePlayButton.stubSurfaces)
local GamePlayButton1 = require(Parent.Host.createLogger)("GamePlayButton")

local function getRootPlaceId(UniverseId)
	-- upvalues: Parent (copy)
	local DataResult = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().get(UniverseId).data(false)
	local RootPlaceId = if DataResult then DataResult.rootPlaceId else nil
	
	return if RootPlaceId == nil then nil else tostring(RootPlaceId)
end

local function _(p1)
	-- upvalues: Parent (copy)
	return require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(p1).data(false)
end

local _ = function(p1)
	-- upvalues: Parent (copy)
	local DataResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(p1).data(false)
	
	return if DataResult then DataResult.playabilityStatus else nil
end

local _ = function(p1)
	-- upvalues: PromiseModule (copy)
	return function(Callback)
		-- upvalues: PromiseModule (upval), p1 (copy)
		return PromiseModule.new(function(Callback1, _)
			-- upvalues: p1 (upval), Callback (copy)
			local Flag = false
			
			function p1.answer(p2)
				-- upvalues: Flag (ref), p1 (upval), Callback1 (copy)
				if not Flag then
					Flag = true
					p1.answer = nil
					Callback1(p2)
					
					return
				end
			end
			
			Callback(function(_)
				-- upvalues: Flag (ref), p1 (upval), Callback1 (copy)
				if not Flag then
					Flag = true
					p1.answer = nil
					Callback1(nil)
					
					return
				end
			end)
		end)
	end
end

return {
	api = function(p1, p2)
		-- upvalues: Parent (copy), HostFlagsModule (copy), getRootPlaceId (copy), HoverCoordinatorModule (copy), SessionsModule (copy), ReportGamePlayIntentModule (copy), StubSurfacesModule (copy), IsEngineFeatureEnabledFunction (copy), LaunchChecksModule (copy), PromiseModule (copy), GamePlayButton1 (copy), GetSquadsFacadeModule (copy), INVITETYPEPRIVATEPARTYSERVER (copy), GamePlayButtonRequestsModule (copy), TryJsonDecodeFunction (copy), GamePlayButtonAnalyticsModule (copy), LaunchPrivatePlaytestModule (copy), PressCaptureModule (copy)
		local function _(p3)
			-- upvalues: p2 (copy)
			return if p3.pageName == nil then p2.navigation.currentRoute(false) else p3.pageName
		end
		
		local function logInvalidPlayIntent(Request)
			-- upvalues: Parent (upval), p2 (copy)
			local DataResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(Request.universeId).data(false)
			require(Parent.DiscoveryAnalytics.PlayIntentAnalytics).logInvalidPlayIntent(Request.eventContext, {
				universeId = Request.universeId,
				playButtonState = Request.state,
				playabilityStatus = if DataResult then DataResult.playabilityStatus else nil,
				pageName = if Request.pageName == nil then p2.navigation.currentRoute(false) else Request.pageName
			})
		end
		
		local function launchGame(Request, p3)
			-- upvalues: p2 (copy), p1 (copy), HostFlagsModule (upval), getRootPlaceId (upval), HoverCoordinatorModule (upval), SessionsModule (upval), ReportGamePlayIntentModule (upval), StubSurfacesModule (upval), IsEngineFeatureEnabledFunction (upval), Parent (upval)
			local UniverseId = Request.universeId
			local IsAction = Request.source == "action"
			
			if not IsAction then
				local NowResult = p2.clock.now()
				local LastLaunchAtEntry = p1.getLastLaunchAt(false)[UniverseId]
				
				if LastLaunchAtEntry ~= nil and NowResult - LastLaunchAtEntry < HostFlagsModule().FIntLuaAppPlayButtonThrottleTimeSeconds then return end
				p1.lastLaunchAtMap.set(UniverseId, NowResult)
			end
			local RootPlaceId = getRootPlaceId(UniverseId)
			local PlaceId = if IsAction then Request.placeId elseif Request.placeId == "0" then RootPlaceId else Request.placeId or RootPlaceId
			
			if PlaceId == nil or RootPlaceId == nil and not IsAction then return end
			HoverCoordinatorModule.get():reset()
			
			if Request.fromHoverTile == true then
				SessionsModule.gamePlayFromHoverTile.set()
			end
			ReportGamePlayIntentModule(Request, PlaceId, RootPlaceId or PlaceId)
			local HostFlagsModuleResult = HostFlagsModule()
			local Flag = (if p3 then p3.cloudClientReservation else nil) ~= nil
			
			if not Flag and HostFlagsModuleResult.FFlagLuaAppEnableStratusStreamingTestOnly then
				Flag = true
			end
			if Flag then
				StubSurfacesModule.open("VideoServer")
				
				return
			end
			p2.launchExperience(tonumber(PlaceId), {
				referralPage = Request.referralSource,
				universeId = if IsEngineFeatureEnabledFunction("DeferInExperienceRbxmDownload") and UniverseId ~= "" then tonumber(UniverseId) else nil,
				joinData = Request.joinData,
				joinAttemptOrigin = Request.joinAttemptOrigin,
				source = Request.launchSource
			})
			local GetResult = require(Parent.Games.Generated.DataStores.UserVoteDataStore).get()
			local DataResult = GetResult.get(UniverseId).data(false)
			
			if DataResult ~= nil and DataResult.reasonForNotVoteable == "PlayGame" then
				GetResult.release(UniverseId)
			end
		end
		
		local _ = function(Attempt)
			-- upvalues: p1 (copy)
			if p1.getAttempt(false) == Attempt then
				p1.setAttempt(nil)
			end
		end
		
		local function runChecks(Attempt, p3, p4: number)
			-- upvalues: LaunchChecksModule (upval), PromiseModule (upval), runChecks (copy), p1 (copy)
			local LaunchChecksModuleEntry = LaunchChecksModule[p4]
			
			if LaunchChecksModuleEntry == nil then
				return PromiseModule.resolve("continue")
			end
			local Success, Result = pcall(LaunchChecksModuleEntry.applies, Attempt.request, p3)
			
			if not Success then
				return PromiseModule.reject(Result)
			elseif Result then
				local TryResult = PromiseModule.try(LaunchChecksModuleEntry.run, Attempt.request, p3, function(Callback)
					-- upvalues: PromiseModule (upval), Attempt (copy)
					return PromiseModule.new(function(Callback1, _)
						-- upvalues: Attempt (upval), Callback (copy)
						local Flag = false
						
						function Attempt.answer(p5)
							-- upvalues: Flag (ref), Attempt (upval), Callback1 (copy)
							if not Flag then
								Flag = true
								Attempt.answer = nil
								Callback1(p5)
								
								return
							end
						end
						
						Callback(function(_)
							-- upvalues: Flag (ref), Attempt (upval), Callback1 (copy)
							if not Flag then
								Flag = true
								Attempt.answer = nil
								Callback1(nil)
								
								return
							end
						end)
					end)
				end)
				Attempt.pending = TryResult
				
				return TryResult:andThen(function(Result)
					-- upvalues: Attempt (copy), p1 (upval), runChecks (upval), p3 (copy), p4 (copy)
					Attempt.pending = nil
					
					return if p1.getAttempt(false) == Attempt then if Result == "continue" then runChecks(Attempt, p3, p4 + 1) else Result else "stop"
				end)
			else
				return runChecks(Attempt, p3, p4 + 1)
			end
		end
		
		local _ = function(p3)
			-- upvalues: getRootPlaceId (upval)
			return p3.placeId or (getRootPlaceId(p3.universeId) or p3.universeId)
		end
		
		local function launchPlayable(Request)
			-- upvalues: p1 (copy), getRootPlaceId (upval), Parent (upval), p2 (copy), runChecks (copy), launchGame (copy), GamePlayButton1 (upval)
			local Attempt = p1.getAttempt(false)
			repeat
				if Attempt == nil then break end
				local Pending = Attempt.pending
				
				if Pending ~= nil and Attempt.answer == nil then
					local Request1 = Attempt.request
					
					if (Request1.placeId or (getRootPlaceId(Request1.universeId) or Request1.universeId)) ~= (Request.placeId or (getRootPlaceId(Request.universeId) or Request.universeId)) then
						if p1.getAttempt(false) == Attempt then
							p1.setAttempt(nil)
						end
						Pending:cancel()
					end
				end
				return
			until true
			local Attempt1 = { request = Request }
			p1.setAttempt(Attempt1)
			local DataResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(Request.universeId).data(false)
			local RootPlaceId = getRootPlaceId(Request.universeId)
			local config = {
				playabilityStatus = if DataResult then DataResult.playabilityStatus else nil,
				playability = DataResult,
				pageName = if Request.pageName == nil then p2.navigation.currentRoute(false) else Request.pageName,
				launchPlaceId = if Request.placeId == nil or RootPlaceId == nil then nil else Request.placeId
			}
			runChecks(Attempt1, config, 1):andThen(function(Result)
				-- upvalues: p1 (upval), Attempt1 (copy), launchGame (upval), Request (copy), config (copy)
				if p1.getAttempt(false) ~= Attempt1 then return end
				if p1.getAttempt(false) == Attempt1 then
					p1.setAttempt(nil)
				end
				if Result == "continue" then
					launchGame(Request, config)
					
					return
				end
				if type(Result) == "table" then
					Result.reroute()
				end
			end):catch(function(Err)
				-- upvalues: GamePlayButton1 (upval)
				GamePlayButton1.warning("a launch attempt failed in a check, the launch or the reroute; the play press ended", { error = tostring(Err) })
			end):finally(function()
				-- upvalues: Attempt1 (copy), p1 (upval)
				if p1.getAttempt(false) == Attempt1 then
					p1.setAttempt(nil)
				end
			end)
		end
		
		local function inviteParty(Request)
			-- upvalues: getRootPlaceId (upval), GetSquadsFacadeModule (upval), INVITETYPEPRIVATEPARTYSERVER (upval)
			local RootPlaceId = getRootPlaceId(Request.universeId)
			
			if RootPlaceId ~= nil then
				GetSquadsFacadeModule().createExperienceInvite({
					rootPlaceId = RootPlaceId,
					inviteType = if Request.isPrivateParty then INVITETYPEPRIVATEPARTYSERVER else nil
				})
				
				return
			end
		end
		
		local _ = function()
			-- upvalues: HostFlagsModule (upval), StubSurfacesModule (upval)
			if HostFlagsModule().FFlagShipUnifiedPurchaseFlowToPaidAccess then
				StubSurfacesModule.open("UnifiedPurchasePrompt")
				
				return
			else
				StubSurfacesModule.open("PurchaseGame")
			end
		end
		
		local _ = function(p3, p4)
			-- upvalues: p1 (copy)
			p1.preparingPurchaseMap.set(p3, p4)
		end
		
		local function buyFiatPaidAccess(Request)
			-- upvalues: getRootPlaceId (upval), Parent (upval), p1 (copy), GamePlayButtonRequestsModule (upval), TryJsonDecodeFunction (upval), StubSurfacesModule (upval), GamePlayButtonAnalyticsModule (upval), p2 (copy)
			local UniverseId = Request.universeId
			local RootPlaceId = getRootPlaceId(UniverseId)
			local DataResult = require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().get(UniverseId).data(false)
			local FiatBasePriceId = if DataResult then DataResult.fiatBasePriceId else nil
			
			if RootPlaceId == nil or FiatBasePriceId == nil then return end
			if not p1.getPreparingPurchase(false)[UniverseId] then
				p1.preparingPurchaseMap.set(UniverseId, true)
				local IdentityCheckResult = p1.identityCheck()
				GamePlayButtonRequestsModule.PostFiatPaidAccessPurchase({
					rootPlaceId = RootPlaceId,
					expectedBasePriceId = FiatBasePriceId
				}):andThen(function(Result)
					-- upvalues: IdentityCheckResult (copy), TryJsonDecodeFunction (upval), StubSurfacesModule (upval), Parent (upval), UniverseId (copy)
					if not IdentityCheckResult() then return end
					local CheckoutUrl = if type(Result) == "table" then Result.checkoutUrl else nil
					local TryJsonDecodeResult = if type(CheckoutUrl) == "string" then TryJsonDecodeFunction(CheckoutUrl) else nil
					
					if type(TryJsonDecodeResult) == "table" and TryJsonDecodeResult.checkoutUrl ~= nil then
						StubSurfacesModule.open("FiatPurchasePage", function()
							-- upvalues: Parent (upval), UniverseId (upval)
							require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().refetch(UniverseId):catch(function() end)
							require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().refetch(UniverseId):catch(function() end)
							require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().refetch(UniverseId):catch(function() end)
						end)
						
						return
					end
				end):catch(function() end):finally(function()
					-- upvalues: IdentityCheckResult (copy), UniverseId (copy), p1 (upval)
					if IdentityCheckResult() then
						p1.preparingPurchaseMap.set(UniverseId, nil)
					end
				end)
				local DataResult1 = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(UniverseId).data(false)
				GamePlayButtonAnalyticsModule.sendUnlockPlayIntent({
					upsellName = "FiatPurchase",
					universeId = UniverseId,
					playabilityStatus = if DataResult1 then DataResult1.playabilityStatus else nil,
					pageName = if Request.pageName == nil then p2.navigation.currentRoute(false) else Request.pageName
				})
				
				return
			end
		end
		
		local AwaitReleaseResult = nil
		
		return {
			press = function(Tbl)
				-- upvalues: launchPlayable (copy), LaunchPrivatePlaytestModule (upval), p2 (copy), inviteParty (copy), logInvalidPlayIntent (copy), HostFlagsModule (upval), StubSurfacesModule (upval), buyFiatPaidAccess (copy)
				local State = Tbl.state
				
				if State == "Playable" or State == "ActionNeeded" then
					launchPlayable(Tbl)
					
					return
				end
				if State == "DemoMode" then
					local Copy = table.clone(Tbl)
					Copy.actionType = "DemoPlayButtonClick"
					launchPlayable(Copy)
					
					return
				end
				if State == "Playtest" then
					LaunchPrivatePlaytestModule(Tbl, if Tbl.pageName == nil then p2.navigation.currentRoute(false) else Tbl.pageName)
					
					return
				end
				if State == "PlayableWithParty" then
					inviteParty(Tbl)
					
					return
				end
				if State == "Loading" or State == "WaitingForParty" or State == "UnplayableOther" or State == "EarlyAccessLocked" then
					logInvalidPlayIntent(Tbl)
					
					return
				end
				if State == "PaidAccess" then
					if HostFlagsModule().FFlagShipUnifiedPurchaseFlowToPaidAccess then
						StubSurfacesModule.open("UnifiedPurchasePrompt")
						
						return
					else
						StubSurfacesModule.open("PurchaseGame")
						
						return
					end
				elseif State == "FiatPaidAccess" then
					buyFiatPaidAccess(Tbl)
				end
			end,
			answer = function(p3)
				-- upvalues: p1 (copy)
				local Attempt = p1.getAttempt(false)
				
				if Attempt == nil then return end
				local AnswerFunction: (any) -> () = Attempt.answer
				
				if AnswerFunction then
					AnswerFunction(p3)
				end
			end,
			releaseAfterUnmount = function(p3, p4)
				-- upvalues: AwaitReleaseResult (ref), PressCaptureModule (upval)
				if AwaitReleaseResult then
					AwaitReleaseResult()
				end
				AwaitReleaseResult = PressCaptureModule.awaitRelease(p3, p4)
			end,
			isPreparingPurchase = function(p3, p4): boolean
				-- upvalues: p1 (copy)
				return p1.getPreparingPurchase(p3)[p4] == true
			end
		}
	end
}