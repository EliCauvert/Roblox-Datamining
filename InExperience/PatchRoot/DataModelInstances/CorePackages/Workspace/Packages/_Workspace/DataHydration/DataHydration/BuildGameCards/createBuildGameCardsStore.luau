local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local SignalsModule = require(Parent.Signals)
local SignalsUtilsModule = require(Parent.SignalsUtils)
local RequestBuildGameCardsModule = require(DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards)
local BuildGameCardsStatus = require(script.Parent.BuildGameCardsStoreTypes).BuildGameCardsStatus

return function(p1)
	-- upvalues: RequestBuildGameCardsModule (copy), BuildGameCardsStatus (copy), SignalsUtilsModule (copy), SignalsModule (copy)
	local P0 = p1 or {}
	local RequestBuildGameCardsModule1 = if P0.requestGameCards == nil then RequestBuildGameCardsModule else P0.requestGameCards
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
	
	local function _()
		-- upvalues: Count (ref), v1 (ref)
		Count += 1
		
		if v1 ~= nil then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
	end
	
	local function startRequest(p2, Callback2: (any) -> ())
		-- upvalues: Count (ref), v1 (ref), SessionScopedSignal (copy), RequestBuildGameCardsModule1 (copy), P0 (copy), SignalsModule (upval)
		Count += 1
		
		if v1 ~= nil then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
		local Count1: number = Count
		local SessionId = SessionScopedSignal(false).sessionId
		local RequestBuildGameCardsModuleResult = RequestBuildGameCardsModule1({
			limit = p2.limit,
			seed = p2.seed,
			cursor = p2.cursor,
			url = P0.url,
			network = P0.network,
			getAuthHeaders = P0.getAuthHeaders
		})
		local Flag = false
		local Effect = nil
		
		local function _()
			-- upvalues: Effect (ref), RequestBuildGameCardsModuleResult (copy)
			if Effect ~= nil then
				local Callback: () -> () = Effect
				Effect = nil
				Callback()
			end
			RequestBuildGameCardsModuleResult.dispose()
		end
		
		local _ = function(p3)
			-- upvalues: Flag (ref), Count1 (copy), Count (upval), v1 (upval), Effect (ref), RequestBuildGameCardsModuleResult (copy), SessionScopedSignal (upval), SessionId (copy), Callback2 (copy)
			if Flag or p3.status == "pending" then return end
			Flag = true
			
			if Count1 == Count then
				v1 = nil
			end
			if Effect ~= nil then
				local Callback: () -> () = Effect
				Effect = nil
				Callback()
			end
			RequestBuildGameCardsModuleResult.dispose()
			
			if Count1 == Count and SessionScopedSignal(false).sessionId == SessionId then
				Callback2(p3)
				
				return
			end
		end
		
		local StateResult = RequestBuildGameCardsModuleResult.state(false)
		
		if StateResult.status == "pending" then
			v1 = function()
				-- upvalues: Flag (ref), Effect (ref), RequestBuildGameCardsModuleResult (copy)
				Flag = true
				
				if Effect ~= nil then
					local Callback: () -> () = Effect
					Effect = nil
					Callback()
				end
				RequestBuildGameCardsModuleResult.dispose()
			end
			
			Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: RequestBuildGameCardsModuleResult (copy), Flag (ref), Count1 (copy), Count (upval), v1 (upval), Effect (ref), SessionScopedSignal (upval), SessionId (copy), Callback2 (copy)
				local StateResult = RequestBuildGameCardsModuleResult.state(p3)
				
				if not Flag then
					if StateResult.status == "pending" then return end
					Flag = true
					
					if Count1 == Count then
						v1 = nil
					end
					if Effect ~= nil then
						local Callback: () -> () = Effect
						Effect = nil
						Callback()
					end
					RequestBuildGameCardsModuleResult.dispose()
					
					if Count1 == Count then
						if SessionScopedSignal(false).sessionId ~= SessionId then return end
						Callback2(StateResult)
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
			if Effect ~= nil then
				local Callback1: () -> () = Effect
				Effect = nil
				Callback1()
			end
			RequestBuildGameCardsModuleResult.dispose()
			
			if Count1 == Count and SessionScopedSignal(false).sessionId == SessionId then
				Callback2(StateResult)
			end
		end
	end
	
	local function fetchInitialPage(p2)
		-- upvalues: SessionScopedSignal (copy), SessionScopedSignal2 (copy), BuildGameCardsStatus (upval), startRequest (copy)
		local Limit = if p2 == nil then nil else p2.limit
		local OnSettled = if p2 == nil then nil else p2.onSettled
		SessionScopedSignal2({
			isLoadingMore = false,
			seed = nil,
			cursor = nil,
			sessionId = SessionScopedSignal(false).sessionId,
			cards = {},
			status = BuildGameCardsStatus.Loading,
			pageLimit = Limit
		})
		startRequest({ limit = Limit }, function(p3)
			-- upvalues: SessionScopedSignal (upval), SessionScopedSignal2 (upval), BuildGameCardsStatus (upval), Limit (copy), OnSettled (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			local Result = p3.result
			
			if p3.status == "succeeded" and Result ~= nil then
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
					
					return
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
		-- upvalues: Count (ref), v1 (ref), SessionScopedSignal (copy), SessionScopedSignal2 (copy), BuildGameCardsStatus (upval)
		Count += 1
		
		if v1 ~= nil then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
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
		getCards = SignalsModule.createComputed(function(p2)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p2).cards
		end),
		getStatus = SignalsModule.createComputed(function(p2)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p2).status
		end),
		getIsLoadingMore = SignalsModule.createComputed(function(p2)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p2).isLoadingMore
		end),
		getHasMore = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: SessionScopedSignal (copy)
			local SessionScopedSignalResult = SessionScopedSignal(p2)
			
			return SessionScopedSignalResult.cursor ~= nil and SessionScopedSignalResult.seed ~= nil
		end),
		getSeed = SignalsModule.createComputed(function(p2)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p2).seed
		end),
		getCursor = SignalsModule.createComputed(function(p2)
			-- upvalues: SessionScopedSignal (copy)
			return SessionScopedSignal(p2).cursor
		end),
		ensureLoaded = function(p2): boolean
			-- upvalues: SessionScopedSignal (copy), BuildGameCardsStatus (upval), fetchInitialPage (copy)
			local Status = SessionScopedSignal(false).status
			
			if Status == BuildGameCardsStatus.Loading or Status == BuildGameCardsStatus.Succeeded then
				return false
			else
				fetchInitialPage(p2)
				
				return true
			end
		end,
		fetchInitialPage = fetchInitialPage,
		loadNextPage = function(p2): boolean
			-- upvalues: SessionScopedSignal (copy), BuildGameCardsStatus (upval), SessionScopedSignal2 (copy), startRequest (copy)
			local SessionScopedSignalResult = SessionScopedSignal(false)
			
			if SessionScopedSignalResult.status == BuildGameCardsStatus.Succeeded and not SessionScopedSignalResult.isLoadingMore and SessionScopedSignalResult.seed ~= nil and SessionScopedSignalResult.cursor ~= nil then
				local PageLimit = if p2 == nil or p2.limit == nil then SessionScopedSignalResult.pageLimit else p2.limit
				local OnSettled = if p2 == nil then nil else p2.onSettled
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
				startRequest({ limit = PageLimit, seed = Seed, cursor = Cursor }, function(p3)
					-- upvalues: SessionScopedSignal (upval), SessionScopedSignal2 (upval), BuildGameCardsStatus (upval), OnSettled (copy)
					local SessionScopedSignalResult = SessionScopedSignal(false)
					local Result = p3.result
					
					if p3.status == "succeeded" and Result ~= nil then
						local Cards = SessionScopedSignalResult.cards
						
						if #Result.gameCards > 0 then
							Cards = table.clone(SessionScopedSignalResult.cards)
							
							for _, gameCard in Result.gameCards do
								table.insert(Cards, gameCard)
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
							
							return
						end
					else
						local StatusCode = if p3.response == nil then nil else p3.response.statusCode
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