-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchGameMediaModule = require(script.Parent.fetchGameMedia)
local GameMediaStoreTypesModule = require(script.Parent.GameMediaStoreTypes)
local FFlagMyStatsMediaSelector = require(Parent.SharedFlags).FFlagMyStatsMediaSelector

return function()
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), FFlagMyStatsMediaSelector (copy), DiscoveryEventErrorLogger (copy), FetchGameMediaModule (copy), GameMediaStoreTypesModule (copy)
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = CreateDataCacheModule(),
		replaceItems = FFlagMyStatsMediaSelector,
		logError = function(p1)
			-- upvalues: DiscoveryEventErrorLogger (upval)
			if type(p1) == "table" and p1.errorType then
				DiscoveryEventErrorLogger.reportError(p1.errorType, p1.errorMessage)
			else
				DiscoveryEventErrorLogger.reportError("FetchGameMediaError", (tostring(p1)))
			end
		end,
		fetchFn = function(p1, _)
			-- upvalues: FetchGameMediaModule (upval), GameMediaStoreTypesModule (upval)
			return FetchGameMediaModule(p1):andThen(function(Result)
				-- upvalues: GameMediaStoreTypesModule (upval)
				if not Result or not Result.responseBody then
					error({
						errorType = "FetchGameMediaResponseError",
						errorMessage = if Result then "Missing response body" else "No response"
					})
				end
				local GameMediaResponseValidatorResult, GameMediaResponseValidatorResult2 = GameMediaStoreTypesModule.gameMediaResponseValidator(Result.responseBody)
				
				if not GameMediaResponseValidatorResult then
					error({
						errorType = "FetchGameMediaResponseInvalidInterface",
						errorMessage = GameMediaResponseValidatorResult2
					})
				end
				local VideoInfos = {}
				local Data = Result.responseBody.data
				
				if Data then
					for _, Entry in Data do
						if Entry.imageId then
							table.insert(VideoInfos, {
								imageId = Entry.imageId,
								assetTypeId = Entry.assetTypeId,
								videoId = Entry.videoId,
								videoHash = Entry.videoHash,
								videoTitle = Entry.videoTitle
							})
						end
					end
				end
				return VideoInfos
			end)
		end
	})
	
	return {
		getAndFetchGameMedia = DataResolverModule.getAndFetchItem,
		getGameMedia = DataResolverModule.getCachedItem,
		fetchGameMedia = DataResolverModule.fetchItem,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end