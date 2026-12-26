-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local CreateDataCacheModule = require(script.Parent.Parent.createDataCache)
local _ = require(script.Parent.types)
local _ = require(DataHydration.DataHydrationTypes)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset

local function defaultDailyLimit()
	return {
		additionalUsageEnabled = false,
		dailyLimitSet = true,
		dailyLimit = 100
	}
end

local function defaultQuota()
	return {
		freeTrialDailyAllowance = 100,
		freeTrialRemaining = 72,
		freeTrialPctUsed = 28,
		nextResetEligibleTime = "2026-07-17T00:00:00Z",
		robuxBalance = 500,
		robuxSpentToday = 0,
		limitRemaining = 100,
		freeTrialResetPeriod = "Daily",
		limitSettings = {
			additionalUsageEnabled = false,
			dailyLimitSet = true,
			dailyLimit = 100
		}
	}
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), FFlagDataHydrationAccountReset (copy), LuauPolyfillModule (copy), PromiseModule (copy)
	local p2 = p1 or {}
	local DataCacheModule = CreateDataCacheModule(300, 300)
	local DataCacheModule1 = CreateDataCacheModule(300, 300)
	local T = {}
	local Flag = false
	
	local function getTierEntry(Product, Tier)
		-- upvalues: FFlagDataHydrationAccountReset (upval), Flag (ref), T (copy), CreateDataCacheModule (upval)
		assert(FFlagDataHydrationAccountReset, "Tier quota requires FFlagDataHydrationAccountReset")
		assert(not Flag, "Creator Credit tier store is disposed")
		assert(Product == "PRODUCT_BUILD" or Product == "PRODUCT_BUILD_IN_STUDIO", "Invalid quota product")
		assert(Tier == "default" or Tier == "advanced", "Invalid model tier")
		local Text: string = `{Product}:{Tier}`
		
		if T[Text] == nil then
			T[Text] = {
				requested = false,
				cache = CreateDataCacheModule(300, 300),
				product = Product,
				tier = Tier
			}
		end
		return T[Text]
	end
	
	local function setTierQuota(Product, Tier, Tbl) --[[ Line: 95 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: getTierEntry (copy)
		local TierEntry = getTierEntry(Product, Tier)
		TierEntry.quota = Tbl
		TierEntry.error = nil
		TierEntry.cache.replaceItem("current-user", (table.clone(Tbl)))
	end
	
	local function refreshTierQuotaSummary(Product, Tier)
		-- upvalues: getTierEntry (copy), setTierQuota (copy)
		local TierEntry = getTierEntry(Product, Tier)
		TierEntry.requested = true
		
		if TierEntry.error == nil and TierEntry.quota ~= nil then
			local Quota = TierEntry.quota
			setTierQuota(Product, Tier, Quota)
			
			return TierEntry.cache.getItem("current-user")
		else
			TierEntry.cache.getItem("current-user")
			TierEntry.cache.markItemsAsFailed({ "current-user" })
			
			return TierEntry.cache.getItem("current-user")
		end
	end
	
	if FFlagDataHydrationAccountReset and p2.initialTierQuotas then
		for i, InitialTierQuota in p2.initialTierQuotas do
			for i1, Value in InitialTierQuota do
				setTierQuota(i, i1, Value)
			end
		end
	end
	if p2.initialQuota then
		DataCacheModule.replaceItem("current-user", p2.initialQuota)
	end
	if p2.initialDailyLimit then
		DataCacheModule1.replaceItem("current-user", p2.initialDailyLimit)
	end
	local v1 = nil
	local v2 = 0
	
	local function scheduleAutoPopulate()
		-- upvalues: v1 (ref), v2 (ref), DataCacheModule (copy), LuauPolyfillModule (upval)
		if v1 == nil then return end
		local v3 = v1
		
		if v2 <= 0 then
			DataCacheModule.replaceItem("current-user", v3)
		else
			LuauPolyfillModule.setTimeout(function()
				-- upvalues: DataCacheModule (upval), v3 (copy)
				DataCacheModule.replaceItem("current-user", v3)
			end, v2 * 1000)
		end
	end
	
	local Methods = {
		getQuotaSummary = function()
			-- upvalues: DataCacheModule (copy), v1 (ref), v2 (ref), LuauPolyfillModule (upval)
			local CurrentUserItem, CurrentUserItem2 = DataCacheModule.getItem("current-user")
			
			if CurrentUserItem2 then
				if v1 == nil then
					return CurrentUserItem
				end
				local v3 = v1
				
				if v2 <= 0 then
					DataCacheModule.replaceItem("current-user", v3)
					
					return CurrentUserItem
				end
				LuauPolyfillModule.setTimeout(function()
					-- upvalues: DataCacheModule (upval), v3 (copy)
					DataCacheModule.replaceItem("current-user", v3)
				end, v2 * 1000)
			end
			return CurrentUserItem
		end,
		getQuotaSummarySignals = function()
			-- upvalues: DataCacheModule (copy)
			return (DataCacheModule.getItem("current-user"))
		end,
		refreshQuotaSummary = function()
			-- upvalues: DataCacheModule (copy), v1 (ref), PromiseModule (upval)
			local DataResult = DataCacheModule.getItem("current-user").data(false)
			local v3 = v1 or (DataResult or {
				freeTrialDailyAllowance = 100,
				freeTrialRemaining = 72,
				freeTrialPctUsed = 28,
				nextResetEligibleTime = "2026-07-17T00:00:00Z",
				robuxBalance = 500,
				robuxSpentToday = 0,
				limitRemaining = 100,
				freeTrialResetPeriod = "Daily",
				limitSettings = {
					additionalUsageEnabled = false,
					dailyLimitSet = true,
					dailyLimit = 100
				}
			})
			DataCacheModule.replaceItem("current-user", v3)
			
			return PromiseModule.resolve(v3)
		end,
		getDailyLimit = function()
			-- upvalues: DataCacheModule1 (copy)
			if DataCacheModule1.getItem("current-user").data(false) == nil then
				DataCacheModule1.replaceItem("current-user", {
					additionalUsageEnabled = false,
					dailyLimitSet = true,
					dailyLimit = 100
				})
			end
			return (DataCacheModule1.getItem("current-user"))
		end,
		getDailyLimitSignals = function()
			-- upvalues: DataCacheModule1 (copy)
			return (DataCacheModule1.getItem("current-user"))
		end,
		refreshDailyLimit = function()
			-- upvalues: DataCacheModule1 (copy), PromiseModule (upval)
			local DataResult = DataCacheModule1.getItem("current-user").data(false) or {
				additionalUsageEnabled = false,
				dailyLimitSet = true,
				dailyLimit = 100
			}
			DataCacheModule1.replaceItem("current-user", DataResult)
			
			return PromiseModule.resolve(DataResult)
		end,
		setDailyLimit = function(p3)
			-- upvalues: DataCacheModule1 (copy), FFlagDataHydrationAccountReset (upval), T (copy), refreshTierQuotaSummary (copy), PromiseModule (upval)
			DataCacheModule1.replaceItem("current-user", p3)
			
			if FFlagDataHydrationAccountReset then
				for _, Value in T do
					Value.cache.clear()
					
					if Value.requested then
						refreshTierQuotaSummary(Value.product, Value.tier)
					end
				end
			end
			return PromiseModule.resolve(p3)
		end,
		clear = function()
			-- upvalues: DataCacheModule (copy), DataCacheModule1 (copy), FFlagDataHydrationAccountReset (upval), T (copy)
			DataCacheModule.clear()
			DataCacheModule1.clear()
			
			if FFlagDataHydrationAccountReset then
				for _, Value in T do
					Value.cache.clear()
					Value.quota = nil
					Value.error = nil
				end
			end
		end,
		dispose = function()
			-- upvalues: FFlagDataHydrationAccountReset (upval), Flag (ref), DataCacheModule (copy), DataCacheModule1 (copy), T (copy)
			if FFlagDataHydrationAccountReset then
				if Flag then return end
				Flag = true
			end
			DataCacheModule.dispose()
			DataCacheModule1.dispose()
			
			if FFlagDataHydrationAccountReset then
				for _, Value in T do
					Value.cache.dispose()
				end
			end
		end,
		_setQuota = function(p4)
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.replaceItem("current-user", p4)
		end,
		_setDailyLimit = function(p4)
			-- upvalues: DataCacheModule1 (copy)
			DataCacheModule1.replaceItem("current-user", p4)
		end,
		_setError = function()
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.markItemsAsFailed({ "current-user" })
		end,
		_setLoading = function()
			-- upvalues: DataCacheModule (copy)
			DataCacheModule.clear()
		end,
		_setAutoPopulate = function(p4, p5)
			-- upvalues: v1 (ref), v2 (ref)
			v1 = p4 or {
				freeTrialDailyAllowance = 100,
				freeTrialRemaining = 72,
				freeTrialPctUsed = 28,
				nextResetEligibleTime = "2026-07-17T00:00:00Z",
				robuxBalance = 500,
				robuxSpentToday = 0,
				limitRemaining = 100,
				freeTrialResetPeriod = "Daily",
				limitSettings = {
					additionalUsageEnabled = false,
					dailyLimitSet = true,
					dailyLimit = 100
				}
			}
			v2 = p5 or 0
		end
	}
	
	if FFlagDataHydrationAccountReset then
		function Methods.getTierQuotaSummary(Product, Tier)
			-- upvalues: getTierEntry (copy), refreshTierQuotaSummary (copy)
			local TierEntry = getTierEntry(Product, Tier)
			TierEntry.requested = true
			local CurrentUserItem, CurrentUserItem2 = TierEntry.cache.getItem("current-user")
			
			if CurrentUserItem2 and TierEntry.quota then
				refreshTierQuotaSummary(Product, Tier)
			end
			return CurrentUserItem
		end
		
		function Methods.getTierQuotaSummarySignals(Product, Tier)
			-- upvalues: getTierEntry (copy)
			return getTierEntry(Product, Tier).cache.getItem("current-user")
		end
		
		Methods.refreshTierQuotaSummary = refreshTierQuotaSummary
		Methods._setTierQuota = setTierQuota
		
		function Methods._setTierError(Product, Tier, p4)
			-- upvalues: getTierEntry (copy)
			local TierEntry = getTierEntry(Product, Tier)
			TierEntry.error = p4 or { errorMessage = "Mock tier quota failed" }
			TierEntry.cache.getItem("current-user")
			TierEntry.cache.markItemsAsFailed({ "current-user" })
		end
		
		function Methods._setTierLoading(Product, Tier)
			-- upvalues: getTierEntry (copy)
			local TierEntry = getTierEntry(Product, Tier)
			TierEntry.cache.clear()
			TierEntry.quota = nil
			TierEntry.error = nil
		end
		
		function Methods._setTierRefreshQuota(Product, Tier, Quota)
			-- upvalues: getTierEntry (copy)
			local TierEntry = getTierEntry(Product, Tier)
			TierEntry.quota = Quota
			TierEntry.error = nil
		end
	end
	return Methods
end