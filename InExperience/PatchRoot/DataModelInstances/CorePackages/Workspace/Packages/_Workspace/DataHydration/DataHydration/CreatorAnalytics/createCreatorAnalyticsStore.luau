-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.HttpClient)
local FFlagBuildExperienceAnalyticsBreakdownsModule = require(DataHydration.CreatorAnalytics.FFlagBuildExperienceAnalyticsBreakdowns)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local FetchResourceMetricModule = require(script.Parent.fetchResourceMetric)
local FetchMetricMetadataModule = require(script.Parent.fetchMetricMetadata)
local CreatorAnalyticsStoreTypesModule = require(script.Parent.CreatorAnalyticsStoreTypes)

local function encodeFilters(Filters)
	-- upvalues: CryoModule (copy)
	local List = {}
	
	for _, Value in CryoModule.List.sort(Filters, function(p1, p2): boolean
		return if p1.dimension == p2.dimension then p1.operation < p2.operation else p1.dimension < p2.dimension
	end) do
		table.insert(List, {
			Value.dimension,
			CryoModule.List.sort(Value.values),
			Value.operation
		})
	end
	return List
end

local function decodeFilters(List)
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, {
			dimension = Value[1],
			values = Value[2],
			operation = Value[3]
		})
	end
	return List1
end

local function encodeBreakdowns(Breakdowns)
	local List = {}
	
	for _, Breakdown in Breakdowns do
		table.insert(List, { Breakdown.dimensions })
	end
	return List
end

local function decodeBreakdowns(List)
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, { dimensions = Value[1] })
	end
	return List1
end

local function paramsKey(CachedUniverseMetricParams)
	-- upvalues: encodeFilters (copy), encodeBreakdowns (copy), HttpService (copy)
	return HttpService:JSONEncode({
		CachedUniverseMetricParams.resourceType, CachedUniverseMetricParams.resourceId,
		CachedUniverseMetricParams.metric, CachedUniverseMetricParams.granularity,
		CachedUniverseMetricParams.lookbackSeconds, CachedUniverseMetricParams.endTime,
		encodeFilters(CachedUniverseMetricParams.filters or {}),
		encodeBreakdowns(CachedUniverseMetricParams.breakdowns or {}),
		CachedUniverseMetricParams.includeAdvancedFields,
		CachedUniverseMetricParams.analyticsKey
	})
end

local function paramsFromKey(Input)
	-- upvalues: HttpService (copy), decodeFilters (copy), decodeBreakdowns (copy)
	local Data = HttpService:JSONDecode(Input)
	
	return {
		resourceType = Data[1],
		resourceId = Data[2],
		metric = Data[3],
		granularity = Data[4],
		lookbackSeconds = Data[5],
		endTime = Data[6],
		filters = if Data[7] then decodeFilters(Data[7]) else nil,
		breakdowns = if Data[8] then decodeBreakdowns(Data[8]) else nil,
		includeAdvancedFields = Data[9],
		analyticsKey = Data[10]
	}
end

local function toCachedUniverseMetricParams(CachedUniverseMetricParams)
	-- upvalues: CreatorAnalyticsStoreTypesModule (copy), FFlagBuildExperienceAnalyticsBreakdownsModule (copy)
	return {
		analyticsKey = "build-experience.experience-analytics-metric",
		resourceType = CreatorAnalyticsStoreTypesModule.ResourceType.Universe,
		resourceId = tostring(CachedUniverseMetricParams.universeId),
		metric = CachedUniverseMetricParams.metric,
		granularity = CachedUniverseMetricParams.granularity,
		lookbackSeconds = CachedUniverseMetricParams.lookbackSeconds,
		endTime = CachedUniverseMetricParams.endTime,
		filters = if FFlagBuildExperienceAnalyticsBreakdownsModule then CachedUniverseMetricParams.filters else nil,
		breakdowns = if FFlagBuildExperienceAnalyticsBreakdownsModule then CachedUniverseMetricParams.breakdowns else nil,
		includeAdvancedFields = FFlagBuildExperienceAnalyticsBreakdownsModule
	}
end

local function toCachedResourceMetricParams(CachedUniverseMetricParams)
	return {
		includeAdvancedFields = true,
		analyticsKey = "data-hydration.resource-analytics-metric",
		resourceType = CachedUniverseMetricParams.resourceType,
		resourceId = CachedUniverseMetricParams.resourceId,
		metric = CachedUniverseMetricParams.metric,
		granularity = CachedUniverseMetricParams.granularity,
		lookbackSeconds = CachedUniverseMetricParams.lookbackSeconds,
		endTime = CachedUniverseMetricParams.endTime,
		filters = CachedUniverseMetricParams.filters,
		breakdowns = CachedUniverseMetricParams.breakdowns
	}
end

local function metricsKey(Tbl)
	-- upvalues: HttpService (copy)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return HttpService:JSONEncode(Copy)
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), paramsFromKey (copy), FetchResourceMetricModule (copy), paramsKey (copy), toCachedResourceMetricParams (copy), toCachedUniverseMetricParams (copy), FetchMetricMetadataModule (copy), HttpService (copy), metricsKey (copy)
	local p2 = p1 or {}
	local T = {}
	
	local function trackPoll(Promise)
		-- upvalues: T (ref)
		T[Promise] = true
		Promise:finally(function()
			-- upvalues: T (upval), Promise (copy)
			T[Promise] = nil
		end)
		
		return Promise
	end
	
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = CreateDataCacheModule(p2.seriesTtlSeconds or 86400, p2.failedTtlSeconds),
		fetchFn = function(p3, _)
			-- upvalues: paramsFromKey (upval), FetchResourceMetricModule (upval), p2 (copy), T (ref)
			local ParamsFromKeyResult = paramsFromKey(p3)
			local ResourceMetricModule = FetchResourceMetricModule(ParamsFromKeyResult, {
				network = p2.network,
				baseUrl = p2.baseUrl,
				delay = p2.delay,
				includeAdvancedFields = ParamsFromKeyResult.includeAdvancedFields,
				analyticsKey = ParamsFromKeyResult.analyticsKey
			})
			T[ResourceMetricModule] = true
			ResourceMetricModule:finally(function()
				-- upvalues: T (upval), ResourceMetricModule (copy)
				T[ResourceMetricModule] = nil
			end)
			
			return ResourceMetricModule
		end
	})
	
	local function getAndFetchResourceMetric(p3)
		-- upvalues: DataResolverModule (copy), paramsKey (upval), toCachedResourceMetricParams (upval)
		return (DataResolverModule.getAndFetchItem(paramsKey((toCachedResourceMetricParams(p3)))))
	end
	
	local function getAndFetchMetric(p3)
		-- upvalues: DataResolverModule (copy), paramsKey (upval), toCachedUniverseMetricParams (upval)
		return (DataResolverModule.getAndFetchItem(paramsKey((toCachedUniverseMetricParams(p3)))))
	end
	
	local function refetchResourceMetric(p3)
		-- upvalues: DataResolverModule (copy), paramsKey (upval), toCachedResourceMetricParams (upval)
		DataResolverModule.fetchItem(paramsKey((toCachedResourceMetricParams(p3))))
	end
	
	local function refetchMetric(p3)
		-- upvalues: DataResolverModule (copy), paramsKey (upval), toCachedUniverseMetricParams (upval)
		DataResolverModule.fetchItem(paramsKey((toCachedUniverseMetricParams(p3))))
	end
	
	local DataResolverModule1 = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = CreateDataCacheModule(p2.metadataTtlSeconds or 600, p2.failedTtlSeconds),
		fetchFn = function(Input, _)
			-- upvalues: FetchMetricMetadataModule (upval), HttpService (upval), p2 (copy), T (ref)
			local MetricMetadataModule = FetchMetricMetadataModule(HttpService:JSONDecode(Input), {
				network = p2.network,
				baseUrl = p2.baseUrl,
				delay = p2.delay
			})
			T[MetricMetadataModule] = true
			MetricMetadataModule:finally(function()
				-- upvalues: T (upval), MetricMetadataModule (copy)
				T[MetricMetadataModule] = nil
			end)
			
			return MetricMetadataModule
		end
	})
	
	return {
		getAndFetchResourceMetric = getAndFetchResourceMetric,
		refetchResourceMetric = refetchResourceMetric,
		getAndFetchMetric = getAndFetchMetric,
		refetchMetric = refetchMetric,
		getAndFetchMetricMetadata = function(p3)
			-- upvalues: DataResolverModule1 (copy), metricsKey (upval)
			return (DataResolverModule1.getAndFetchItem(metricsKey(p3)))
		end,
		dispose = function()
			-- upvalues: T (ref), DataResolverModule (copy), DataResolverModule1 (copy)
			local List = {}
			
			for i in T do
				table.insert(List, i)
			end
			T = {}
			
			for _, Value in List do
				Value:cancel()
			end
			DataResolverModule.dispose()
			DataResolverModule1.dispose()
		end
	}
end