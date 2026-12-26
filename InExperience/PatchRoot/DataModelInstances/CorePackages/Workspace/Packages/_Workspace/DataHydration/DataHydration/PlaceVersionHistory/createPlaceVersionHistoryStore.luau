-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchPlaceVersionHistoryModule = require(script.Parent.fetchPlaceVersionHistory)
local _ = require(script.Parent.PlaceVersionHistoryStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchPlaceVersionHistoryModule (copy), PromiseModule (copy), SignalsModule (copy), CryoModule (copy)
	local p2 = p1 or {}
	local Data = {
		network = p2.network,
		baseUrl = p2.baseUrl,
		developBaseUrl = p2.developBaseUrl
	}
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy)
		return FetchPlaceVersionHistoryModule.fetchHistory(p3, Data)
	end)
	local SingleEntityResolverModule1 = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy)
		return FetchPlaceVersionHistoryModule.fetchHistory(p3, Data, { isPublished = true, pageSize = 1 }):andThen(function(Result)
			return { placeVersion = Result.placeVersions[1] }
		end)
	end, { resolver = { replaceItems = true } })
	local T = {}
	local ResolveResult = PromiseModule.resolve()
	
	local function getFetchingMoreHistorySignal(Key) --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), SignalsModule (upval)
		local Entry = T[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(false)
			Entry = { getIsFetching = Signal, setIsFetching = Signal2 }
			T[Key] = Entry
		end
		return Entry
	end
	
	return {
		getHistory = SingleEntityResolverModule.get,
		fetchHistory = SingleEntityResolverModule.fetch,
		getAndFetchHistory = SingleEntityResolverModule.getAndFetch,
		updateHistory = SingleEntityResolverModule.update,
		fetchPageHistory = function(p3, p4)
			-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchPlaceVersionHistoryModule.fetchHistory(p3, Data, p4):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.update(p3, Result)
				
				return Result
			end)
		end,
		fetchMoreHistory = function(Key, Cursor)
			-- upvalues: SingleEntityResolverModule (copy), T (copy), SignalsModule (upval), ResolveResult (copy), FetchPlaceVersionHistoryModule (upval), Data (copy), CryoModule (upval)
			local DataResult = SingleEntityResolverModule.get(Key).data(false)
			local Entry = T[Key]
			
			if Entry == nil then
				local Signal, Signal2 = SignalsModule.createSignal(false)
				Entry = { getIsFetching = Signal, setIsFetching = Signal2 }
				T[Key] = Entry
			end
			if DataResult == nil or not DataResult.hasMore or DataResult.nextCursor ~= Cursor or Cursor == "" or Entry.getIsFetching(false) then
				return ResolveResult
			else
				Entry.setIsFetching(true)
				local Promise = FetchPlaceVersionHistoryModule.fetchHistory(Key, Data, {
					cursor = Cursor,
					pageSize = FetchPlaceVersionHistoryModule.DEFAULT_HISTORY_PAGE_SIZE
				}):andThen(function(Result)
					-- upvalues: SingleEntityResolverModule (upval), Key (copy), DataResult (copy), Cursor (copy), CryoModule (upval)
					if SingleEntityResolverModule.get(Key).data(false) == DataResult then
						SingleEntityResolverModule.cache.replaceItem(tostring(Key), {
							hasMore = Result.hasMore and Result.nextCursor ~= Cursor,
							nextCursor = Result.nextCursor,
							placeVersions = CryoModule.List.join(DataResult.placeVersions or {}, Result.placeVersions or {})
						})
					end
				end)
				Promise:finally(function()
					-- upvalues: Entry (copy)
					Entry.setIsFetching(false)
				end)
				
				return Promise
			end
		end,
		getIsFetchingMoreHistory = function(p3)
			-- upvalues: T (copy), SignalsModule (upval), getFetchingMoreHistorySignal (copy)
			return getFetchingMoreHistorySignal(p3).getIsFetching
		end,
		getLiveVersion = SingleEntityResolverModule1.get,
		fetchLiveVersion = SingleEntityResolverModule1.fetch,
		getAndFetchLiveVersion = SingleEntityResolverModule1.getAndFetch,
		revertVersion = function(AssetId, AssetId1, AssetVersionNumber)
			-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchPlaceVersionHistoryModule.revertVersion(AssetId1, AssetVersionNumber, Data):andThen(function(_)
				-- upvalues: AssetId1 (copy), AssetVersionNumber (copy), SingleEntityResolverModule (upval), AssetId (copy)
				local Data = {
					assetId = AssetId1,
					assetVersionNumber = AssetVersionNumber
				}
				SingleEntityResolverModule.fetch(AssetId)
				
				return Data
			end):catch(function(Err)
				error(Err)
			end)
		end,
		rollbackPlace = function(p3, p4, p5, p6)
			-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchPlaceVersionHistoryModule.rollbackPlace(p3, p4, p5, p6, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.fetch(p3)
				
				return Result
			end):catch(function(Err)
				error(Err)
			end)
		end,
		addVersionNote = function(p3, Version, p4)
			-- upvalues: FetchPlaceVersionHistoryModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchPlaceVersionHistoryModule.addVersionNote(p3, Version, p4, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy), Version (copy), p4 (copy)
				local DataResult = SingleEntityResolverModule.get(p3).data(false)
				
				if DataResult == nil or typeof(DataResult.placeVersions) ~= "table" then
					return Result
				end
				local PlaceVersions = {}
				
				for i, PlaceVersion in DataResult.placeVersions do
					if PlaceVersion.version ~= Version then
						PlaceVersions[i] = PlaceVersion
						continue
					end
					local T = {}
					
					for i1, Value in PlaceVersion do
						T[i1] = Value
					end
					T.title = p4.title
					T.description = p4.description
					PlaceVersions[i] = T
				end
				SingleEntityResolverModule.cache.replaceItem(tostring(p3), {
					hasMore = DataResult.hasMore,
					nextCursor = DataResult.nextCursor,
					placeVersions = PlaceVersions
				})
				
				return Result
			end)
		end,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy)
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule1.clear()
		end,
		dispose = function()
			-- upvalues: SingleEntityResolverModule (copy), SingleEntityResolverModule1 (copy)
			SingleEntityResolverModule.dispose()
			SingleEntityResolverModule1.dispose()
		end
	}
end