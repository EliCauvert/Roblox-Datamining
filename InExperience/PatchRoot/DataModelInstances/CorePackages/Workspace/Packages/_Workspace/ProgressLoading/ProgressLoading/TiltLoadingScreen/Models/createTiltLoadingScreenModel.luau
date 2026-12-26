-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.6ms ]]

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent1 = Parent.Parent
local SignalsModule = require(Parent1.Signals)
local HttpModule = require(Parent1.Http)
local DataHydrationModule = require(Parent1.DataHydration)
local QueueExperimentation = require(Parent1.SocialExperiments).QueueExperimentation
local CachedPolicyServiceModule = require(Parent1.CachedPolicyService)
local MarketplaceGetMarketplaceAssetStoreModule = require(Parent1.DataHydration.MarketplaceGetMarketplaceAssetStore)
local LoadingScreenTelemetryModule = require(Parent.LoadingScreenTelemetry)
local SharedFlagsModule = require(Parent1.SharedFlags)
local ConstantsModule = require(TiltLoadingScreen.Constants)
local MarketplaceService = game:GetService("MarketplaceService")
local ExperienceService = game:GetService("ExperienceService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local FFlagEnableLuaAppsFollowUserId = SharedFlagsModule.FFlagEnableLuaAppsFollowUserId
local FFlagLoadingScreenSharedUniverseId = SharedFlagsModule.FFlagLoadingScreenSharedUniverseId
local CreateDataCacheFunction = DataHydrationModule.createDataCache
local CreateDataResolverFunction = DataHydrationModule.createDataResolver
local QueuePositionEnabledEngineFeature = game:GetEngineFeature("QueuePositionEnabled")
local FFlagEnableLuaAppsFollowUserId1 = game:GetEngineFeature("ExperienceServiceFollowUserIdEnabled") and FFlagEnableLuaAppsFollowUserId
local PlaceJoinStateEnabledEngineFeature = game:GetEngineFeature("PlaceJoinStateEnabled")
local RequestInternalWrapperResult = HttpModule.NetworkLayers.requestInternalWrapper((game:GetService("HttpService")))

local function defaultFetchUniverseId(p1)
	-- upvalues: HttpModule (copy), RequestInternalWrapperResult (copy)
	local v1, v2 = RequestInternalWrapperResult(string.format("%suniverses/v1/places/%d/universe", HttpModule.Url.APIS_URL, p1), "GET"):await()
	
	return if v1 and v2 and v2.responseBody then v2.responseBody.universeId else nil
end

local function defaultFetchProductInfo(AssetId)
	-- upvalues: MarketplaceService (copy)
	return (MarketplaceService:GetProductInfoAsync(AssetId))
end

local function defaultFetchPlayerLocalizationChoice(UniverseId)
	-- upvalues: RequestInternalWrapperResult (copy), HttpModule (copy)
	return RequestInternalWrapperResult(string.format("%sv1/user-localization-settings/player-choice/%s", HttpModule.Url.GAME_INTERNATIONALIZATION_URL, UniverseId), "GET"):andThen(function(Result)
		-- upvalues: UniverseId (copy)
		if not Result or not Result.responseBody then
			error({
				errorType = "PlayerLocalizationChoiceResponseError",
				responseCode = Result and Result.responseCode,
				errorMessage = if Result then "Missing response body" else "No response",
				customFields = { universeId = UniverseId }
			})
		end
		local ResponseBody = Result.responseBody
		
		if ResponseBody.IsPlayerChoiceEnabled == nil then
			error({
				errorType = "PlayerLocalizationChoiceMissingKey",
				errorMessage = "Missing IsPlayerChoiceEnabled in response body",
				responseCode = Result.responseCode,
				customFields = { universeId = UniverseId, responseBody = ResponseBody }
			})
		end
		return ResponseBody
	end)
end

local function getQueueTreatment()
	-- upvalues: PlaceJoinStateEnabledEngineFeature (copy), QueueExperimentation (copy), ConstantsModule (copy)
	return if PlaceJoinStateEnabledEngineFeature then if QueueExperimentation.getIsAutoJoinNewServerEnabled() then ConstantsModule.AUTO_JOIN_TREATMENT elseif QueueExperimentation.getIsJoinNewServerButtonEnabled() then ConstantsModule.JOIN_NEW_SERVER_TREATMENT else nil else nil
end

return function(p1: number, p2, p3)
	-- upvalues: ExperienceService (copy), GuiService (copy), defaultFetchUniverseId (copy), defaultFetchProductInfo (copy), CachedPolicyServiceModule (copy), defaultFetchPlayerLocalizationChoice (copy), MarketplaceGetMarketplaceAssetStoreModule (copy), CreateDataCacheFunction (copy), CreateDataResolverFunction (copy), LoadingScreenTelemetryModule (copy), SignalsModule (copy), FFlagLoadingScreenSharedUniverseId (copy), PlaceJoinStateEnabledEngineFeature (copy), QueueExperimentation (copy), ConstantsModule (copy), FFlagEnableLuaAppsFollowUserId1 (copy), QueuePositionEnabledEngineFeature (copy), UserInputService (copy)
	local DataModel = if p2 and p2.dataModel then p2.dataModel else game
	local ExperienceService1 = if p2 and p2.experienceService then p2.experienceService else ExperienceService
	local GuiService1 = if p2 and p2.guiService then p2.guiService else GuiService
	local FetchUniverseId = p2 and p2.fetchUniverseId or defaultFetchUniverseId
	local FetchProductInfo = p2 and p2.fetchProductInfo or defaultFetchProductInfo
	local FetchIsSubjectToChinaPolicies = p2 and p2.fetchIsSubjectToChinaPolicies or function()
		-- upvalues: CachedPolicyServiceModule (upval)
		return CachedPolicyServiceModule:IsSubjectToChinaPolicies()
	end
	local FetchPlayerLocalizationChoice = p2 and p2.fetchPlayerLocalizationChoice or defaultFetchPlayerLocalizationChoice
	
	local function readServerStatusText() --[[ Line: 159 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: GuiService1 (copy)
		if GuiService1.GetUiMessage then
			local Success, Result = pcall(GuiService1.GetUiMessage, GuiService1)
			
			return if Success and type(Result) == "string" then Result else ""
		else
			return ""
		end
	end
	
	local MarketplaceGetMarketplaceAssetStoreModuleResult = MarketplaceGetMarketplaceAssetStoreModule(false)
	local DataCache = CreateDataCacheFunction()
	local DataResolver = CreateDataResolverFunction({
		supportsMultiGet = false,
		cache = DataCache,
		logError = function(p4)
			-- upvalues: LoadingScreenTelemetryModule (upval)
			if type(p4) == "table" then
				LoadingScreenTelemetryModule.countPlayerLocalizationChoiceFailed({ responseCode = p4.responseCode, errorType = p4.errorType })
			else
				LoadingScreenTelemetryModule.countPlayerLocalizationChoiceFailed({ errorType = "PlayerLocalizationChoiceFetchError" })
			end
		end,
		fetchFn = function(p4)
			-- upvalues: FetchPlayerLocalizationChoice (copy)
			return FetchPlayerLocalizationChoice(p4)
		end
	})
	local PlaceId = if p3 == nil and not (p1 > 0) then DataModel.PlaceId else p1
	local Signal, Signal2 = SignalsModule.createSignal(if PlaceId > 0 then PlaceId else 0)
	local GameId = if p3 == nil then DataModel.GameId else p3
	local GetJoiningUniverseId = if FFlagLoadingScreenSharedUniverseId and p2 then p2.getJoiningUniverseId else nil
	local Signal1, Signal2_1 = SignalsModule.createSignal(if GameId > 0 then GameId else 0)
	local Callback = GetJoiningUniverseId or Signal1
	local AutoJoinTreatment = if p3 == nil and PlaceJoinStateEnabledEngineFeature then if QueueExperimentation.getIsAutoJoinNewServerEnabled() then ConstantsModule.AUTO_JOIN_TREATMENT elseif QueueExperimentation.getIsJoinNewServerButtonEnabled() then ConstantsModule.JOIN_NEW_SERVER_TREATMENT else nil else nil
	local Signal3 = SignalsModule.createSignal(AutoJoinTreatment)
	local Signal4, Signal2_2 = SignalsModule.createSignal("")
	local Signal5, Signal2_3 = SignalsModule.createSignal(nil)
	local CreateSignalFunction = SignalsModule.createSignal
	local v1 = nil
	
	if p3 == nil then
		v1 = readServerStatusText()
	else
		v1 = ""
	end
	local Signal6, Signal2_4 = CreateSignalFunction(v1)
	local Signal7, Signal2_5 = SignalsModule.createSignal(0)
	local Signal8, Signal2_6 = SignalsModule.createSignal(false)
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local Connection = nil
	local Connection1 = nil
	local PlaceJoinStateChangedConnection = nil
	local QueuePositionChangedConnection = nil
	local UiMessageChangedConnection = nil
	local DeferredThread = nil
	local DeferredThread1 = nil
	local Flag3 = false
	local Flag4 = false
	
	local function cancel(Thread) --[[ Line: 250 | Recovered 16 calls inlined by the compiler ]]
		if Thread and coroutine.status(Thread) ~= "dead" then
			task.cancel(Thread)
		end
	end
	
	local function disconnect(Connection) --[[ Line: 256 | Recovered 13 calls inlined by the compiler ]]
		if Connection then
			Connection:Disconnect()
		end
		return nil
	end
	
	local function readFollowUserId() --[[ Line: 263 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FFlagEnableLuaAppsFollowUserId1 (upval), ExperienceService1 (copy)
		if FFlagEnableLuaAppsFollowUserId1 and ExperienceService1.GetFollowUserId then
			local Success, Result = pcall(ExperienceService1.GetFollowUserId, ExperienceService1)
			
			return if Success and type(Result) == "number" then Result else 0
		else
			return 0
		end
	end
	
	local function readExposureFollowUserId() --[[ Line: 271 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ExperienceService1 (copy)
		if ExperienceService1.GetFollowUserId then
			local Success, Result = pcall(ExperienceService1.GetFollowUserId, ExperienceService1)
			
			return if Success and type(Result) == "number" then Result else 0
		else
			return 0
		end
	end
	
	local function readQueuePosition() --[[ Line: 279 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: QueuePositionEnabledEngineFeature (upval), ExperienceService1 (copy)
		if QueuePositionEnabledEngineFeature and ExperienceService1.GetQueuePosition then
			local Success, Result = pcall(ExperienceService1.GetQueuePosition, ExperienceService1)
			
			return if Success and type(Result) == "number" then Result else nil
		else
			return nil
		end
	end
	
	local function updateQueuePosition() --[[ Line: 287 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal2_3 (copy), QueuePositionEnabledEngineFeature (upval), ExperienceService1 (copy), readQueuePosition (copy)
		local QueuePosition = readQueuePosition()
		Signal2_3(QueuePosition)
	end
	
	local function logQueueExposureIfNeeded(QueuedState) --[[ Line: 291 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag3 (ref), ConstantsModule (upval), Signal (copy), ExperienceService1 (copy), QueueExperimentation (upval), readExposureFollowUserId (copy)
		if not (Flag3 or QueuedState ~= ConstantsModule.QUEUED_STATE or Signal(false) <= 0) then
			local ExposureFollowUserId = readExposureFollowUserId()
			if not (ExposureFollowUserId <= 0 or not QueueExperimentation.isInExperiment()) then
				Flag3 = true
				QueueExperimentation.logExposure()
			end
		end
	end
	
	local function updateJoinState(State)
		-- upvalues: Signal2_2 (copy), ConstantsModule (upval), Signal2_3 (copy), Flag3 (ref), Signal (copy), ExperienceService1 (copy), QueueExperimentation (upval), readExposureFollowUserId (copy)
		if type(State) ~= "string" then return end
		Signal2_2(State)
		
		if State ~= ConstantsModule.QUEUED_STATE then
			Signal2_3(nil)
		end
		if not (Flag3 or State ~= ConstantsModule.QUEUED_STATE or Signal(false) <= 0) then
			local ExposureFollowUserId = readExposureFollowUserId()
			if not (ExposureFollowUserId <= 0) then
				if not QueueExperimentation.isInExperiment() then return end
				Flag3 = true
				QueueExperimentation.logExposure()
			end
		end
	end
	
	local function resolveUniverseId(A: number)
		-- upvalues: Flag2 (ref), Callback (copy), Signal2_1 (copy), Connection1 (ref), disconnect (copy)
		if Flag2 or A <= 0 or Callback(false) > 0 then return end
		Signal2_1(A)
		local Connection = Connection1
		Connection1 = disconnect(Connection)
	end
	
	local function watchUniverseId()
		-- upvalues: Connection1 (ref), Flag2 (ref), GetJoiningUniverseId (copy), Callback (copy), DataModel (copy), Signal2_1 (copy), disconnect (copy)
		local Connection = Connection1
		Connection1 = disconnect(Connection)
		
		if Flag2 or GetJoiningUniverseId or Callback(false) > 0 then return end
		Connection1 = DataModel:GetPropertyChangedSignal("GameId"):Connect(function()
			-- upvalues: DataModel (upval), Flag2 (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval), disconnect (upval)
			local GameId: number = DataModel.GameId
			
			if not (Flag2 or GameId <= 0) then
				if Callback(false) > 0 then return end
				Signal2_1(GameId)
				local Connection = Connection1
				Connection1 = disconnect(Connection)
			end
		end)
		local GameId: number = DataModel.GameId
		
		if not (Flag2 or GameId <= 0) then
			if Callback(false) > 0 then return end
			Signal2_1(GameId)
			local Connection2 = Connection1
			Connection1 = disconnect(Connection2)
		end
	end
	
	local function fetchUniverseIdForPlace(p4)
		-- upvalues: GetJoiningUniverseId (copy), Callback (copy), DeferredThread1 (ref), FetchUniverseId (copy), Flag2 (ref), Signal (copy), Signal2_1 (copy), Connection1 (ref), cancel (copy), disconnect (copy)
		if GetJoiningUniverseId or Callback(false) > 0 then return end
		local DeferredThread = DeferredThread1
		cancel(DeferredThread)
		DeferredThread1 = task.defer(function()
			-- upvalues: FetchUniverseId (upval), p4 (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval), disconnect (upval)
			local Success, Result = pcall(FetchUniverseId, p4)
			
			if not (Flag2 or p4 ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
				if Callback(false) > 0 then return end
				Signal2_1(Result)
				local Connection = Connection1
				Connection1 = disconnect(Connection)
			end
		end)
	end
	
	local function fetchGameDataForPlace(p4)
		-- upvalues: DeferredThread (ref), FetchProductInfo (copy), Flag2 (ref), Signal (copy), MarketplaceGetMarketplaceAssetStoreModuleResult (copy), cancel (copy)
		local DeferredThread1 = DeferredThread
		cancel(DeferredThread1)
		DeferredThread = task.defer(function()
			-- upvalues: FetchProductInfo (upval), p4 (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
			local Success, Result = pcall(FetchProductInfo, p4)
			
			if not Success then
				print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
				
				return
			end
			if not Flag2 and p4 == Signal(false) then
				local Creator = Result.Creator
				MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(p4), {
					name = Result.Name or "",
					creatorName = Creator and Creator.Name or "",
					creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
				})
			end
		end)
	end
	
	local function resolveChinaPolicy()
		-- upvalues: FetchIsSubjectToChinaPolicies (copy), Flag2 (ref), Signal2_6 (copy)
		task.defer(function()
			-- upvalues: FetchIsSubjectToChinaPolicies (upval), Flag2 (upval), Signal2_6 (upval)
			local Success, Result = pcall(FetchIsSubjectToChinaPolicies)
			
			if not Flag2 and Success and type(Result) == "boolean" then
				Signal2_6(Result)
			end
		end)
	end
	
	local function beginRequests(A: number)
		-- upvalues: DeferredThread (ref), FetchProductInfo (copy), Flag2 (ref), Signal (copy), MarketplaceGetMarketplaceAssetStoreModuleResult (copy), GetJoiningUniverseId (copy), Callback (copy), DeferredThread1 (ref), FetchUniverseId (copy), Signal2_1 (copy), Connection1 (ref), cancel (copy)
		if A <= 0 then return end
		local DeferredThread2 = DeferredThread
		cancel(DeferredThread2)
		DeferredThread = task.defer(function()
			-- upvalues: FetchProductInfo (upval), A (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
			local Success, Result = pcall(FetchProductInfo, A)
			
			if not Success then
				print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
				
				return
			end
			if not Flag2 and A == Signal(false) then
				local Creator = Result.Creator
				MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(A), {
					name = Result.Name or "",
					creatorName = Creator and Creator.Name or "",
					creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
				})
			end
		end)
		
		if not GetJoiningUniverseId then
			if Callback(false) > 0 then return end
			local DeferredThread3 = DeferredThread1
			cancel(DeferredThread3)
			DeferredThread1 = task.defer(function()
				-- upvalues: FetchUniverseId (upval), A (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
				local Success, Result = pcall(FetchUniverseId, A)
				
				if not (Flag2 or A ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
					if Callback(false) > 0 then return end
					Signal2_1(Result)
					local Connection = Connection1
					Connection1 = disconnect(Connection)
				end
			end)
		end
	end
	
	local function resolvePlaceId(A: number)
		-- upvalues: Flag2 (ref), Signal (copy), Signal2 (copy), Connection (ref), DeferredThread (ref), FetchProductInfo (copy), MarketplaceGetMarketplaceAssetStoreModuleResult (copy), GetJoiningUniverseId (copy), Callback (copy), DeferredThread1 (ref), FetchUniverseId (copy), Signal2_1 (copy), Connection1 (ref), cancel (copy), disconnect (copy)
		if Flag2 or A <= 0 or Signal(false) == A then return end
		Signal2(A)
		local Connection2 = Connection
		Connection = disconnect(Connection2)
		
		if A <= 0 then return end
		local DeferredThread2 = DeferredThread
		cancel(DeferredThread2)
		DeferredThread = task.defer(function()
			-- upvalues: FetchProductInfo (upval), A (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
			local Success, Result = pcall(FetchProductInfo, A)
			
			if not Success then
				print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
				
				return
			end
			if not Flag2 and A == Signal(false) then
				local Creator = Result.Creator
				MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(A), {
					name = Result.Name or "",
					creatorName = Creator and Creator.Name or "",
					creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
				})
			end
		end)
		
		if not GetJoiningUniverseId then
			if Callback(false) > 0 then return end
			local DeferredThread3 = DeferredThread1
			cancel(DeferredThread3)
			DeferredThread1 = task.defer(function()
				-- upvalues: FetchUniverseId (upval), A (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
				local Success, Result = pcall(FetchUniverseId, A)
				
				if not (Flag2 or A ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
					if Callback(false) > 0 then return end
					Signal2_1(Result)
					local Connection = Connection1
					Connection1 = disconnect(Connection)
				end
			end)
		end
	end
	
	return {
		getAssetInfo = SignalsModule.createComputed(function(p4)
			-- upvalues: Signal (copy), MarketplaceGetMarketplaceAssetStoreModuleResult (copy)
			local SignalResult: number = Signal(p4)
			
			if SignalResult <= 0 then
				return nil
			else
				local DataResult = MarketplaceGetMarketplaceAssetStoreModuleResult.getMarketplaceAssetInfo((tostring(SignalResult))).data(p4)
				
				return if DataResult then {
					name = DataResult.name,
					creatorName = DataResult.creatorName,
					creatorHasVerifiedBadge = DataResult.creatorHasVerifiedBadge
				} else nil
			end
		end),
		getFollowUserId = Signal7,
		getIsAutoTranslated = SignalsModule.createComputed(function(p4)
			-- upvalues: Callback (copy), Flag (ref), LoadingScreenTelemetryModule (upval), DataResolver (copy)
			local CallbackResult: number = Callback(p4)
			
			if CallbackResult <= 0 then
				if not Flag then
					Flag = true
					LoadingScreenTelemetryModule.countAutoTranslateZeroUniverseId()
				end
				return nil
			else
				local DataResult = DataResolver.getAndFetchItem((tostring(CallbackResult))).data(p4)
				
				return if DataResult then DataResult.IsPlayerChoiceEnabled else nil
			end
		end),
		getIsSubjectToChinaPolicies = Signal8,
		getJoinState = Signal4,
		getQueuePosition = Signal5,
		getQueueTreatment = Signal3,
		getServerStatusText = Signal6,
		getUniverseId = Callback,
		launchExperience = function()
			-- upvalues: Signal (copy), ExperienceService1 (copy)
			local SignalResult: number = Signal(false)
			
			if SignalResult > 0 and ExperienceService1.LaunchExperience then
				ExperienceService1:LaunchExperience({ placeId = SignalResult })
			end
		end,
		logQueuedStateButtonClick = function(ButtonName, TimeElapsedMs)
			-- upvalues: AutoJoinTreatment (copy), LoadingScreenTelemetryModule (upval), FFlagEnableLuaAppsFollowUserId1 (upval), Signal7 (copy), Signal (copy), QueuePositionEnabledEngineFeature (upval), Signal5 (copy), Callback (copy)
			if AutoJoinTreatment then
				LoadingScreenTelemetryModule.logQueuedStateButtonClick({
					buttonName = ButtonName,
					joinTargetUserId = if FFlagEnableLuaAppsFollowUserId1 then Signal7(false) else nil,
					placeId = Signal(false),
					positionInQueue = if QueuePositionEnabledEngineFeature then Signal5(false) else nil,
					timeElapsedMs = TimeElapsedMs,
					universeId = Callback(false)
				})
			end
		end,
		showConnectionHealth = function()
			-- upvalues: GuiService1 (copy), Flag4 (ref)
			if GuiService1.ShowStatsBasedOnInputString then
				Flag4 = true
				GuiService1:ShowStatsBasedOnInputString("ConnectionHealth")
			end
		end,
		start = function()
			-- upvalues: Flag1 (ref), Flag2 (ref), p3 (copy), FetchIsSubjectToChinaPolicies (copy), Signal2_6 (copy), Signal (copy), DeferredThread (ref), FetchProductInfo (copy), MarketplaceGetMarketplaceAssetStoreModuleResult (copy), GetJoiningUniverseId (copy), Callback (copy), DeferredThread1 (ref), FetchUniverseId (copy), Signal2_1 (copy), Connection1 (ref), Connection (ref), DataModel (copy), Signal2 (copy), watchUniverseId (copy), Signal2_5 (copy), FFlagEnableLuaAppsFollowUserId1 (upval), ExperienceService1 (copy), GuiService1 (copy), UiMessageChangedConnection (ref), Signal2_4 (copy), QueueExperimentation (upval), Signal2_2 (copy), ConstantsModule (upval), Signal2_3 (copy), Flag3 (ref), PlaceJoinStateChangedConnection (ref), updateJoinState (copy), QueuePositionEnabledEngineFeature (upval), QueuePositionChangedConnection (ref), updateQueuePosition (copy), readServerStatusText (copy), cancel (copy), disconnect (copy), readFollowUserId (copy), readExposureFollowUserId (copy), readQueuePosition (copy), logQueueExposureIfNeeded (copy)
			if Flag1 or Flag2 then return end
			Flag1 = true
			
			if p3 == nil then
				if Signal(false) <= 0 then
					Connection = DataModel:GetPropertyChangedSignal("PlaceId"):Connect(function()
						-- upvalues: DataModel (upval), Flag2 (upval), Signal (upval), Signal2 (upval), Connection (upval), DeferredThread (upval), FetchProductInfo (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval), GetJoiningUniverseId (upval), Callback (upval), DeferredThread1 (upval), FetchUniverseId (upval), Signal2_1 (upval), Connection1 (upval), cancel (upval), disconnect (upval)
						local PlaceId: number = DataModel.PlaceId
						
						if not (Flag2 or PlaceId <= 0) then
							if Signal(false) == PlaceId then return end
							Signal2(PlaceId)
							local Connection2 = Connection
							Connection = disconnect(Connection2)
							
							if PlaceId <= 0 then return end
							local DeferredThread2 = DeferredThread
							cancel(DeferredThread2)
							DeferredThread = task.defer(function()
								-- upvalues: FetchProductInfo (upval), PlaceId (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
								local Success, Result = pcall(FetchProductInfo, PlaceId)
								
								if not Success then
									print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
									
									return
								end
								if not Flag2 and PlaceId == Signal(false) then
									local Creator = Result.Creator
									MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(PlaceId), {
										name = Result.Name or "",
										creatorName = Creator and Creator.Name or "",
										creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
									})
								end
							end)
							
							if not GetJoiningUniverseId then
								if Callback(false) > 0 then return end
								local DeferredThread3 = DeferredThread1
								cancel(DeferredThread3)
								DeferredThread1 = task.defer(function()
									-- upvalues: FetchUniverseId (upval), PlaceId (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
									local Success, Result = pcall(FetchUniverseId, PlaceId)
									
									if not (Flag2 or PlaceId ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
										if Callback(false) > 0 then return end
										Signal2_1(Result)
										local Connection = Connection1
										Connection1 = disconnect(Connection)
									end
								end)
							end
						end
					end)
				end
				watchUniverseId()
				task.defer(function()
					-- upvalues: FetchIsSubjectToChinaPolicies (upval), Flag2 (upval), Signal2_6 (upval)
					local Success, Result = pcall(FetchIsSubjectToChinaPolicies)
					
					if not Flag2 and Success and type(Result) == "boolean" then
						Signal2_6(Result)
					end
				end)
				local FollowUserId = readFollowUserId()
				Signal2_5(FollowUserId)
				
				if GuiService1.UiMessageChanged then
					UiMessageChangedConnection = GuiService1.UiMessageChanged:Connect(function(MsgType, NewUiMessage)
						-- upvalues: Signal2_4 (upval)
						if MsgType == Enum.UiMessageType.UiMessageInfo and type(NewUiMessage) == "string" then
							Signal2_4(NewUiMessage)
						end
					end)
				end
				local ServerStatusText = readServerStatusText()
				Signal2_4(ServerStatusText)
				
				if QueueExperimentation.isInExperiment() then
					if ExperienceService1.GetPlaceJoinState then
						local Success, Result = pcall(ExperienceService1.GetPlaceJoinState, ExperienceService1)
						
						if Success and type(Result) == "string" then
							Signal2_2(Result)
							
							if Result ~= ConstantsModule.QUEUED_STATE then
								Signal2_3(nil)
							end
							logQueueExposureIfNeeded(Result)
						end
					end
					if ExperienceService1.PlaceJoinStateChanged then
						PlaceJoinStateChangedConnection = ExperienceService1.PlaceJoinStateChanged:Connect(updateJoinState)
					end
					if QueuePositionEnabledEngineFeature and ExperienceService1.QueuePositionChanged then
						QueuePositionChangedConnection = ExperienceService1.QueuePositionChanged:Connect(updateQueuePosition)
					end
					if QueuePositionEnabledEngineFeature then
						updateQueuePosition()
					end
				end
				if Signal(false) <= 0 then
					local PlaceId: number = DataModel.PlaceId
					
					if not (Flag2 or PlaceId <= 0) then
						if Signal(false) == PlaceId then return end
						Signal2(PlaceId)
						local Connection2 = Connection
						Connection = disconnect(Connection2)
						
						if PlaceId <= 0 then return end
						local DeferredThread4 = DeferredThread
						cancel(DeferredThread4)
						DeferredThread = task.defer(function()
							-- upvalues: FetchProductInfo (upval), PlaceId (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
							local Success, Result = pcall(FetchProductInfo, PlaceId)
							
							if not Success then
								print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
								
								return
							end
							if not Flag2 and PlaceId == Signal(false) then
								local Creator = Result.Creator
								MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(PlaceId), {
									name = Result.Name or "",
									creatorName = Creator and Creator.Name or "",
									creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
								})
							end
						end)
						
						if not GetJoiningUniverseId then
							if Callback(false) > 0 then return end
							local DeferredThread5 = DeferredThread1
							cancel(DeferredThread5)
							DeferredThread1 = task.defer(function()
								-- upvalues: FetchUniverseId (upval), PlaceId (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
								local Success, Result = pcall(FetchUniverseId, PlaceId)
								
								if not (Flag2 or PlaceId ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
									if Callback(false) > 0 then return end
									Signal2_1(Result)
									local Connection = Connection1
									Connection1 = disconnect(Connection)
								end
							end)
							
							return
						end
					end
				else
					local SignalResult1: number = Signal(false)
					
					if SignalResult1 <= 0 then return end
					local DeferredThread6 = DeferredThread
					cancel(DeferredThread6)
					DeferredThread = task.defer(function()
						-- upvalues: FetchProductInfo (upval), SignalResult1 (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
						local Success, Result = pcall(FetchProductInfo, SignalResult1)
						
						if not Success then
							print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
							
							return
						end
						if not Flag2 and SignalResult1 == Signal(false) then
							local Creator = Result.Creator
							MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(SignalResult1), {
								name = Result.Name or "",
								creatorName = Creator and Creator.Name or "",
								creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
							})
						end
					end)
					
					if not GetJoiningUniverseId then
						if Callback(false) > 0 then return end
						local DeferredThread7 = DeferredThread1
						cancel(DeferredThread7)
						DeferredThread1 = task.defer(function()
							-- upvalues: FetchUniverseId (upval), SignalResult1 (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
							local Success, Result = pcall(FetchUniverseId, SignalResult1)
							
							if not (Flag2 or SignalResult1 ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
								if Callback(false) > 0 then return end
								Signal2_1(Result)
								local Connection = Connection1
								Connection1 = disconnect(Connection)
							end
						end)
					end
				end
			else
				task.defer(function()
					-- upvalues: FetchIsSubjectToChinaPolicies (upval), Flag2 (upval), Signal2_6 (upval)
					local Success, Result = pcall(FetchIsSubjectToChinaPolicies)
					
					if not Flag2 and Success and type(Result) == "boolean" then
						Signal2_6(Result)
					end
				end)
				local SignalResult: number = Signal(false)
				
				if SignalResult <= 0 then return end
				local DeferredThread2 = DeferredThread
				cancel(DeferredThread2)
				DeferredThread = task.defer(function()
					-- upvalues: FetchProductInfo (upval), SignalResult (copy), Flag2 (upval), Signal (upval), MarketplaceGetMarketplaceAssetStoreModuleResult (upval)
					local Success, Result = pcall(FetchProductInfo, SignalResult)
					
					if not Success then
						print(string.format("LoadingScreen:GetGameProductInfo: %s", (tostring(Result))))
						
						return
					end
					if not Flag2 and SignalResult == Signal(false) then
						local Creator = Result.Creator
						MarketplaceGetMarketplaceAssetStoreModuleResult.updateMarketplaceAssetInfo(tostring(SignalResult), {
							name = Result.Name or "",
							creatorName = Creator and Creator.Name or "",
							creatorHasVerifiedBadge = if Creator then Creator.HasVerifiedBadge == true else false
						})
					end
				end)
				
				if not GetJoiningUniverseId then
					if Callback(false) > 0 then return end
					local DeferredThread3 = DeferredThread1
					cancel(DeferredThread3)
					DeferredThread1 = task.defer(function()
						-- upvalues: FetchUniverseId (upval), SignalResult (copy), Flag2 (upval), Signal (upval), Callback (upval), Signal2_1 (upval), Connection1 (upval)
						local Success, Result = pcall(FetchUniverseId, SignalResult)
						
						if not (Flag2 or SignalResult ~= Signal(false) or not Success or type(Result) ~= "number" or Flag2 or Result <= 0) then
							if Callback(false) > 0 then return end
							Signal2_1(Result)
							local Connection = Connection1
							Connection1 = disconnect(Connection)
						end
					end)
				end
			end
		end,
		destroy = function()
			-- upvalues: Flag2 (ref), Connection (ref), Connection1 (ref), PlaceJoinStateChangedConnection (ref), QueuePositionChangedConnection (ref), UiMessageChangedConnection (ref), DeferredThread (ref), DeferredThread1 (ref), DataResolver (copy), DataCache (copy), Flag4 (ref), GuiService1 (copy), UserInputService (upval), cancel (copy), disconnect (copy)
			if Flag2 then return end
			Flag2 = true
			local Connection2 = Connection
			Connection = disconnect(Connection2)
			local Connection3 = Connection1
			Connection1 = disconnect(Connection3)
			local Connection4 = PlaceJoinStateChangedConnection
			PlaceJoinStateChangedConnection = disconnect(Connection4)
			local Connection5 = QueuePositionChangedConnection
			QueuePositionChangedConnection = disconnect(Connection5)
			local Connection6 = UiMessageChangedConnection
			UiMessageChangedConnection = disconnect(Connection6)
			local DeferredThread2 = DeferredThread
			cancel(DeferredThread2)
			local DeferredThread3 = DeferredThread1
			cancel(DeferredThread3)
			DataResolver.clear()
			DataCache.clear()
			DataResolver.dispose()
			
			if Flag4 and GuiService1.CloseStatsBasedOnInputString then
				local Connection7 = nil
				Connection7 = UserInputService.InputBegan:Connect(function()
					-- upvalues: Connection7 (ref), GuiService1 (upval)
					if Connection7 then
						Connection7:Disconnect()
						Connection7 = nil
					end
					GuiService1:CloseStatsBasedOnInputString("ConnectionHealth")
				end)
			end
		end
	}
end