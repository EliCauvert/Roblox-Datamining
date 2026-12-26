-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local CryoModule = require(Parent.Cryo)
local PromiseModule = require(Parent.Promise)
local RequestsModule = require(script.Parent.Requests)
local _ = require(script.Parent.FollowingStoreTypes)
local ClassifyFollowingErrorModule = require(script.Parent.classifyFollowingError)
game:DefineFastInt("FollowingStoreProcessDelaySec", 1)

local function getFIntFollowingStoreProcessDelaySec()
	return game:GetFastInt("FollowingStoreProcessDelaySec")
end

local function normalizeId(p1) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
	return if p1 == nil then nil else tostring(p1)
end

return function()
	-- upvalues: CreateDataCacheModule (copy), RequestsModule (copy), CreateDataResolverModule (copy), CryoModule (copy), PromiseModule (copy), ClassifyFollowingErrorModule (copy), normalizeId (copy)
	local DataCacheModule = CreateDataCacheModule()
	local DataCacheModule1 = CreateDataCacheModule()
	
	local function fetchFollowingExists(p1)
		-- upvalues: RequestsModule (upval), normalizeId (upval)
		return RequestsModule.GetFollowingExists(p1):andThen(function(Result)
			-- upvalues: p1 (copy), normalizeId (upval)
			local IsFollowing = {}
			local IsFollowed = {}
			
			for _, Value in if Result and Result.followings then Result.followings else {} do
				local UserId = Value.userId
				local v1 = normalizeId(UserId)
				
				if v1 then
					IsFollowing[v1] = Value.isFollowing == true
					IsFollowed[v1] = Value.isFollowed == true
				end
			end
			for _, Value in p1 do
				if IsFollowing[Value] == nil then
					IsFollowing[Value] = false
				end
				if IsFollowed[Value] == nil then
					IsFollowed[Value] = false
				end
			end
			return { isFollowing = IsFollowing, isFollowed = IsFollowed }
		end)
	end
	
	local DataResolverModule = CreateDataResolverModule({
		requestBatchSize = 100,
		supportsMutations = true,
		cache = DataCacheModule,
		queueProcessDelaySec = game:GetFastInt("FollowingStoreProcessDelaySec"),
		fetchFn = function(p2)
			-- upvalues: CryoModule (upval), RequestsModule (upval), DataCacheModule1 (copy)
			local KeysResult = CryoModule.Dictionary.keys(p2)
			
			return RequestsModule.GetFollowingExists(KeysResult):andThen(function(Result)
				-- upvalues: KeysResult (copy)
				local IsFollowing = {}
				local IsFollowed = {}
				
				for _, Value in if Result and Result.followings then Result.followings else {} do
					local UserId = Value.userId
					local v2 = normalizeId(UserId)
					
					if v2 then
						IsFollowing[v2] = Value.isFollowing == true
						IsFollowed[v2] = Value.isFollowed == true
					end
				end
				for _, Value in KeysResult do
					if IsFollowing[Value] == nil then
						IsFollowing[Value] = false
					end
					if IsFollowed[Value] == nil then
						IsFollowed[Value] = false
					end
				end
				return { isFollowing = IsFollowing, isFollowed = IsFollowed }
			end):andThen(function(Result)
				-- upvalues: DataCacheModule1 (upval)
				DataCacheModule1.replaceItems(Result.isFollowed)
				
				return Result.isFollowing
			end)
		end
	})
	local DataResolverModule1 = CreateDataResolverModule({
		requestBatchSize = 100,
		supportsMutations = true,
		cache = DataCacheModule1,
		queueProcessDelaySec = game:GetFastInt("FollowingStoreProcessDelaySec"),
		fetchFn = function(p3)
			-- upvalues: CryoModule (upval), RequestsModule (upval), DataCacheModule (copy)
			local KeysResult = CryoModule.Dictionary.keys(p3)
			
			return RequestsModule.GetFollowingExists(KeysResult):andThen(function(Result)
				-- upvalues: KeysResult (copy)
				local IsFollowing = {}
				local IsFollowed = {}
				
				for _, Value in if Result and Result.followings then Result.followings else {} do
					local UserId = Value.userId
					local v3 = normalizeId(UserId)
					
					if v3 then
						IsFollowing[v3] = Value.isFollowing == true
						IsFollowed[v3] = Value.isFollowed == true
					end
				end
				for _, Value in KeysResult do
					if IsFollowing[Value] == nil then
						IsFollowing[Value] = false
					end
					if IsFollowed[Value] == nil then
						IsFollowed[Value] = false
					end
				end
				return { isFollowing = IsFollowing, isFollowed = IsFollowed }
			end):andThen(function(Result)
				-- upvalues: DataCacheModule (upval)
				DataCacheModule.replaceItems(Result.isFollowing)
				
				return Result.isFollowed
			end)
		end
	})
	local GetOptimisticCachedItemFunction1 = DataResolverModule.getOptimisticCachedItem
	local GetOptimisticAndFetchItemFunction = DataResolverModule.getOptimisticAndFetchItem
	local GetOptimisticCachedItemFunction = DataResolverModule1.getOptimisticCachedItem
	local GetOptimisticAndFetchItemFunction1 = DataResolverModule1.getOptimisticAndFetchItem
	
	local function writeFollowing(p4, IsFollowing, Callback, p5)
		-- upvalues: DataResolverModule (copy), PromiseModule (upval), ClassifyFollowingErrorModule (upval)
		DataResolverModule.setMutation(p4, IsFollowing)
		
		return Callback(p4, p5):andThen(function()
			-- upvalues: DataResolverModule (upval), p4 (copy), IsFollowing (copy)
			DataResolverModule.commitMutation(p4)
			
			return { type = "success", isFollowing = IsFollowing }
		end, function(p6)
			-- upvalues: DataResolverModule (upval), p4 (copy), PromiseModule (upval), ClassifyFollowingErrorModule (upval)
			DataResolverModule.clearMutation(p4)
			
			return PromiseModule.reject(ClassifyFollowingErrorModule(p6))
		end)
	end
	
	return {
		GetIsFollowing = function(p4, p5)
			-- upvalues: GetOptimisticCachedItemFunction1 (copy), DataResolverModule1 (copy), GetOptimisticAndFetchItemFunction (copy)
			if p5 and p5.skipFetch then
				return GetOptimisticCachedItemFunction1(p4)
			elseif DataResolverModule1.isRequestInQueueOrInFlight(p4) then
				return GetOptimisticCachedItemFunction1(p4)
			else
				return GetOptimisticAndFetchItemFunction(p4)
			end
		end,
		GetIsFollowed = function(p4, p5)
			-- upvalues: GetOptimisticCachedItemFunction (copy), DataResolverModule (copy), GetOptimisticAndFetchItemFunction1 (copy)
			if p5 and p5.skipFetch then
				return GetOptimisticCachedItemFunction(p4)
			elseif DataResolverModule.isRequestInQueueOrInFlight(p4) then
				return GetOptimisticCachedItemFunction(p4)
			else
				return GetOptimisticAndFetchItemFunction1(p4)
			end
		end,
		Follow = function(p4, p5)
			-- upvalues: writeFollowing (copy), RequestsModule (upval)
			return writeFollowing(p4, true, RequestsModule.FollowUser, p5)
		end,
		Unfollow = function(p4, p5)
			-- upvalues: writeFollowing (copy), RequestsModule (upval)
			return writeFollowing(p4, false, RequestsModule.UnfollowUser, p5)
		end,
		clear = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy)
			DataResolverModule.clear()
			DataResolverModule1.clear()
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy), DataResolverModule1 (copy)
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
		end
	}
end