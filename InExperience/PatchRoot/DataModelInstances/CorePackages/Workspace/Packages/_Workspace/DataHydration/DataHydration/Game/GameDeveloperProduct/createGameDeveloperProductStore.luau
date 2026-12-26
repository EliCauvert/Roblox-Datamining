-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local PromiseModule = require(Parent.Promise)
local DiscoveryUtilsModule = require(Parent.DiscoveryUtils)
local LogResponseErrorFunction = DiscoveryUtilsModule.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtilsModule.DiscoveryEventErrorLogger
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.GameDeveloperProductStoreTypes)
local FetchGameDeveloperProductStatusesModule = require(script.Parent.fetchGameDeveloperProductStatuses)

local function buildStatusesKey(Text, Text1): string
	return Text .. "|" .. Text1
end

return function()
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), LogResponseErrorFunction (copy), DiscoveryEventErrorLogger (copy), PromiseModule (copy), FetchGameDeveloperProductStatusesModule (copy)
	local DataCacheModule = CreateDataCacheModule()
	local DataCacheModule1 = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = DataCacheModule1,
		logError = function(p1)
			-- upvalues: LogResponseErrorFunction (upval), DiscoveryEventErrorLogger (upval)
			LogResponseErrorFunction("game-transactions/v1/receipts", {
				StatusCode = if type(p1) == "table" and p1.StatusCode then p1.StatusCode else nil
			})
			DiscoveryEventErrorLogger.reportError("GameDeveloperProductStore", "Failed to fetch developer product statuses", { err = tostring(p1) })
		end,
		fetchFn = function(Text: string, p1)
			-- upvalues: PromiseModule (upval), FetchGameDeveloperProductStatusesModule (upval), DataCacheModule (copy)
			local Match, Match2 = string.match(Text, "^(.-)|(.+)$")
			
			if Match == nil or Match2 == nil then
				return PromiseModule.reject("Invalid developer product statuses key: " .. tostring(Text))
			else
				return FetchGameDeveloperProductStatusesModule.fetch(Match, Match2):andThen(function(Result)
					-- upvalues: p1 (copy), DataCacheModule (upval)
					local T = {}
					
					for i, Count in Result.counts do
						T[i] = { pendingReceiptCount = Count }
					end
					local DataResult = p1 and p1.data(false)
					
					if DataResult and DataResult.counts then
						for Count1 in DataResult.counts do
							if Result.counts[Count1] == nil then
								T[Count1] = { pendingReceiptCount = 0 }
							end
						end
					end
					if next(T) ~= nil then
						DataCacheModule.updateItems(T)
					end
					return Result
				end)
			end
		end
	})
	
	return {
		getGameDeveloperProductInfo = DataCacheModule.getItem,
		updateGameDeveloperProductInfos = DataCacheModule.updateItems,
		fetchStatuses = function(Text, Text1)
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.fetchItem(Text .. "|" .. Text1)
		end,
		clear = function()
			-- upvalues: DataCacheModule1 (copy), DataResolverModule (copy), DataCacheModule (copy)
			DataCacheModule1.clear()
			DataResolverModule.clear()
			DataCacheModule.clear()
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy), DataCacheModule (copy)
			DataResolverModule.dispose()
			DataCacheModule.dispose()
		end
	}
end