-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local _ = require(Parent.Signals)
local RequestsModule = require(script.Parent.Requests)
local _ = require(script.Parent.FriendsRequestsStoreTypes)

local function resolveLocalUserId(Enabled) --[[ Line: 35 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy)
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(Enabled)
	
	if CurrentUserId == "" then
		local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
		
		return if LocalPlayerUserId then tostring(LocalPlayerUserId) else ""
	else
		return CurrentUserId
	end
end

return function()
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), RequestsModule (copy), LocalUserIdStore (copy), GetLocalPlayerUserIdFunction (copy), resolveLocalUserId (copy)
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataCacheModule,
		fetchFn = function(_)
			-- upvalues: RequestsModule (upval)
			return RequestsModule.GetNewFriendRequestsCount():andThen(function(Result)
				return if Result and Result.count then Result.count else 0
			end)
		end
	})
	
	return {
		getUnseenRequestCount = function(p1)
			-- upvalues: LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), DataResolverModule (copy), resolveLocalUserId (upval)
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			if p1 and p1.skipFetch then
				return DataResolverModule.getCachedItem(ResolveLocalUserIdResult)
			else
				return DataResolverModule.getAndFetchItem(ResolveLocalUserIdResult)
			end
		end,
		refetchUnseenRequestCount = function()
			-- upvalues: DataResolverModule (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local FetchItemFunction: (any) -> () = DataResolverModule.fetchItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			FetchItemFunction(ResolveLocalUserIdResult)
		end,
		clearUnseenRequest = function()
			-- upvalues: RequestsModule (upval), DataCacheModule (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			return RequestsModule.ClearNewFriendRequests():andThen(function()
				-- upvalues: DataCacheModule (upval), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
				local ReplaceItemFunction: (any, any) -> () = DataCacheModule.replaceItem
				local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
				ReplaceItemFunction(ResolveLocalUserIdResult, 0)
			end)
		end,
		clearUnseenRequestCount = function()
			-- upvalues: DataCacheModule (copy), LocalUserIdStore (upval), GetLocalPlayerUserIdFunction (upval), resolveLocalUserId (upval)
			local ReplaceItemFunction: (any, any) -> () = DataCacheModule.replaceItem
			local ResolveLocalUserIdResult: string = resolveLocalUserId(false)
			ReplaceItemFunction(ResolveLocalUserIdResult, 0)
		end,
		clear = function()
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.dispose()
		end
	}
end