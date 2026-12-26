-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local SignalsModule = require(Parent.Signals)
local SignalsUtilsModule = require(Parent.SignalsUtils)
local RequestBuildGameCardsModule = require(DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards)
local BuildGameCardsStatus = require(script.Parent.BuildGameCardsStoreTypes).BuildGameCardsStatus

return function(p1)
	-- upvalues: RequestBuildGameCardsModule (copy), BuildGameCardsStatus (copy), SignalsUtilsModule (copy), SignalsModule (copy)
	local p2 = p1 or {}
	local RequestBuildGameCardsModule1 = if p2.requestGameCards == nil then RequestBuildGameCardsModule else p2.requestGameCards
	local SessionId = 0
	local SessionScopedSignal, SessionScopedSignal2 = SignalsUtilsModule.createSessionScopedSignal(function()
		-- upvalues: SessionId (ref), BuildGameCardsStatus (upval)
		SessionId += 1
		
		return {
			isLoadingMore = false,
			seed = nil,
			cursor = nil,
			pageLimit = nil,
			sessionId = SessionId,
			cards = {},
			status = BuildGameCardsStatus.Idle
		}
	end)
	local v1 = nil
	local Count = 0
	
	local function cancel() --[[ Line: 80 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Count (ref), v1 (ref)
		Count += 1
		
		if v1 ~= nil then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
	end
	
	local function startRequest(p3, Callback: (any) -> ())
		-- upvalues: Count (ref), v1 (ref), SessionScopedSignal (copy), RequestBuildGameCardsModule1 (copy), p2 (copy), SignalsModule (upval), cancel (copy)
		cancel()
		local Count1: number = Count
		local SessionId = SessionScopedSignal(false).sessionId
		local RequestBuildGameCardsModuleResult = RequestBuildGameCardsModule1({
			limit = p3.limit,
			seed = p3.seed,
			cursor = p3.cursor,
			url = p2.url,
			network = p2.network,
			getAuthHeaders = p2.getAuthHeaders
		})
		local Flag = false
		local Effect = nil
		
		local function cleanup() --[[ Line: 105 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: Effect (ref), RequestBuildGameCardsModuleResult (copy)
			if Effect ~= nil then
				local Callback: () -> () = Effect
				Effect = nil
				Callback()
			end
			RequestBuildGameCardsModuleResult.dispose()
		end
		
		local function settle(p4)
			-- upvalues: Flag (ref), Count1 (copy), Count (upval), v1 (upval), Effect (ref), RequestBuildGameCardsModuleResult (copy), SessionScopedSignal (upval), SessionId (copy), Callback (copy), cleanup (copy)
			if Flag or p4.status == "pending" then return end
			Flag = true
			
			if Count1 == Count then
				v1 = nil
			end
			cleanup()
			if Count1 == Count and SessionScopedSignal(false).sessionId == SessionId then
				Callback(p4)
			end
		end
		
		local StateResult = RequestBuildGameCardsModuleResult.state(false)
		
		if StateResult.status == "pending" then
			v1 = function()
				-- upvalues: Flag (ref), Effect (ref), RequestBuildGameCardsModuleResult (copy), cleanup (copy)
				Flag = true
				cleanup()
			end
			
			Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: RequestBuildGameCardsModuleResult (copy), Flag (ref), Count1 (copy), Count (upval), v1 (upval), Effect (ref), SessionScopedSignal (upval), SessionId (copy), Callback (copy), cleanup (copy)
				local StateResult = RequestBuildGameCardsModuleResult.state(p4)
				
				if not Flag then
					if StateResult.status == "pending" then return end
					Flag = true
					
					if Count1 == Count then
						v1 = nil
					end
					cleanup()
					if Count1 == Count then
						if SessionScopedSignal(false).sessionId ~= SessionId then return end
						Callback(StateResult)
					end
				end
			end)
			
			return
		end
		if not Flag and StateResult.status ~= "pending" then
			Flag = true
			
			if Count1 == Count then
				v1 = nil
			end
			cleanup()
			if Count1 == Count and SessionScopedSignal(false).sessionId == SessionId then
				Callback(StateResult)
			end
		end
	end
	
	local function fetchInitialPage(p3)
		-- upvalues: SessionScopedSignal (copy), SessionScopedSignal2 (copy), BuildGameCardsStatus (upval), startRequest (copy)
		local Limit = if p3 == nil then nil else p3.limit
		local OnSettled = if p3 == nil then nil else p3.onSettled
		SessionScopedSignal2({
			isLoadingMore = false,
			seed = nil,
			cursor = nil,
			sessionId = SessionScopedSignal(false).sessionId,
			cards = {},
			status = BuildGameCardsStatus.Loading,
			pageLimit = Limit
		})
		startRequest({ limit = Limit }, function(p4)
			-- upvalues: SessionScopedSignal (upval), SessionScopedSignal2 (upval), BuildGameCardsStatus (upval), Limit (copy), OnSettled (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			local Result = p4.result
			
			if p4.status == "succeeded" and Result ~= nil then
				SessionScopedSignal2({
					isLoadingMore = false,
					sessionId = SessionScopedSignalResult.sessionId,
					cards = Result.gameCards,
					status = BuildGameCardsStatus.Succeeded,
					seed = Result.seed,
					cursor = Result.cursor,
					pageLimit = Limit
				})
				
				if OnSettled ~= nil then
					OnSettled(true, Result)
				end
			else
				SessionScopedSignal2({
					isLoadingMore = false,
					seed = nil,
					cursor = nil,
					sessionId = SessionScopedSignalResult.sessionId,
					cards = {},
					status = BuildGameCardsStatus.Failed,
					pageLimit = Limit
				})
				
				if OnSettled ~= nil then
					OnSettled(false, nil)
				end
			end
		end)
	end
	
	local function reset()
		-- upvalues: Count (ref), v1 (ref), SessionScopedSignal (copy), SessionScopedSignal2 (copy), BuildGameCardsStatus (upval), cancel (copy)
		cancel()
		SessionScopedSignal2({
			isLoadingMore = false,
			seed = nil,
			cursor = nil,
			pageLimit = nil,
			sessionId = SessionScopedSignal(false).sessionId,
			cards = {},
			status = BuildGameCardsStatus.Idle
		})
	end
	
	return {
		getCards = SignalsModule.createComputed(function(p3)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p3).cards
		end),
		getStatus = SignalsModule.createComputed(function(p3)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p3).status
		end),
		getIsLoadingMore = SignalsModule.createComputed(function(p3)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p3).isLoadingMore
		end),
		getHasMore = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: SessionScopedSignal (copy)
			local SessionScopedSignalResult = SessionScopedSignal(p3)
			
			return SessionScopedSignalResult.cursor ~= nil and SessionScopedSignalResult.seed ~= nil
		end),
		getSeed = SignalsModule.createComputed(function(p3)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p3).seed
		end),
		getCursor = SignalsModule.createComputed(function(p3)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p3).cursor
		end),
		ensureLoaded = function(p3): boolean
			-- upvalues: SessionScopedSignal (copy), BuildGameCardsStatus (upval), fetchInitialPage (copy)
			local Status = SessionScopedSignal(false).status
			
			if Status == BuildGameCardsStatus.Loading or Status == BuildGameCardsStatus.Succeeded then
				return false
			else
				fetchInitialPage(p3)
				
				return true
			end
		end,
		fetchInitialPage = fetchInitialPage,
		loadNextPage = function(p3): boolean
			-- upvalues: SessionScopedSignal (copy), BuildGameCardsStatus (upval), SessionScopedSignal2 (copy), startRequest (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			
			if SessionScopedSignalResult.status == BuildGameCardsStatus.Succeeded and not SessionScopedSignalResult.isLoadingMore and SessionScopedSignalResult.seed ~= nil and SessionScopedSignalResult.cursor ~= nil then
				local PageLimit = if p3 == nil or p3.limit == nil then SessionScopedSignalResult.pageLimit else p3.limit
				local OnSettled = if p3 == nil then nil else p3.onSettled
				local Seed = SessionScopedSignalResult.seed
				local Cursor = SessionScopedSignalResult.cursor
				SessionScopedSignal2({
					isLoadingMore = true,
					sessionId = SessionScopedSignalResult.sessionId,
					cards = SessionScopedSignalResult.cards,
					status = BuildGameCardsStatus.Succeeded,
					seed = Seed,
					cursor = Cursor,
					pageLimit = SessionScopedSignalResult.pageLimit
				})
				startRequest({ limit = PageLimit, seed = Seed, cursor = Cursor }, function(p4)
					-- upvalues: SessionScopedSignal (upval), SessionScopedSignal2 (upval), BuildGameCardsStatus (upval), OnSettled (copy)
					local SessionScopedSignalResult = SessionScopedSignal(false)
					local Result = p4.result
					
					if p4.status == "succeeded" and Result ~= nil then
						local Cards = SessionScopedSignalResult.cards
						
						if #Result.gameCards > 0 then
							Cards = table.clone(SessionScopedSignalResult.cards)
							
							for _, GameCard in Result.gameCards do
								table.insert(Cards, GameCard)
							end
						end
						SessionScopedSignal2({
							isLoadingMore = false,
							sessionId = SessionScopedSignalResult.sessionId,
							cards = Cards,
							status = BuildGameCardsStatus.Succeeded,
							seed = Result.seed,
							cursor = Result.cursor,
							pageLimit = SessionScopedSignalResult.pageLimit
						})
						
						if OnSettled ~= nil then
							OnSettled(true, Result)
						end
					else
						local StatusCode = if p4.response == nil then nil else p4.response.statusCode
						local IsNotStatusCodeMatch: boolean = StatusCode ~= nil and (StatusCode >= 400 and StatusCode < 500 and (StatusCode ~= 408 and StatusCode ~= 429))
						SessionScopedSignal2({
							isLoadingMore = false,
							sessionId = SessionScopedSignalResult.sessionId,
							cards = SessionScopedSignalResult.cards,
							status = BuildGameCardsStatus.Succeeded,
							seed = SessionScopedSignalResult.seed,
							cursor = if IsNotStatusCodeMatch then nil else SessionScopedSignalResult.cursor,
							pageLimit = SessionScopedSignalResult.pageLimit
						})
						
						if OnSettled ~= nil then
							OnSettled(false, nil)
						end
					end
				end)
				
				return true
			else
				return false
			end
		end,
		reset = reset,
		dispose = reset
	}
end