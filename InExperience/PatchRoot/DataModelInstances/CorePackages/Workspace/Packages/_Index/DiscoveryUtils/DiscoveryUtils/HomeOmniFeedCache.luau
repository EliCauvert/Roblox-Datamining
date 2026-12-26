-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local DiscoveryUtils = script:FindFirstAncestor("DiscoveryUtils")
local DiscoveryClientAppStorageModule = require(DiscoveryUtils.DiscoveryClientAppStorage)
local DiscoveryEventErrorLoggerModule = require(DiscoveryUtils.Telemetry.DiscoveryEventErrorLogger)
local LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache = game:DefineFastString("LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache", `{100000000}:20,{100000001}:20,{100000003}:20`)

return {
	HOME_OMNI_FEED_CACHE_VERSION = 2,
	HOME_SDUI_FEED_CACHE_VERSION = 3,
	cacheOmniRecommendationsData = function(p1)
		-- upvalues: LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache (copy), DiscoveryClientAppStorageModule (copy), DiscoveryEventErrorLoggerModule (copy)
		assert(p1.pageType, "pageType is required")
		assert(p1.sorts, "sorts is required")
		assert(p1.contentMetadata, "contentMetadata is required")
		assert(p1.contentMetadata.Game, "contentMetadata.Game is required")
		task.spawn(function()
			-- upvalues: LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache (upval), p1 (copy), DiscoveryClientAppStorageModule (upval), DiscoveryEventErrorLoggerModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache (upval), p1 (upval), DiscoveryClientAppStorageModule (upval)
				local T = {}
				
				for _, Value in string.split(LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache, ",") do
					local Parts = string.split(Value, ":")
					local Number: number? = tonumber(Parts[1])
					local Number1: number? = tonumber(Parts[2])
					
					if Number and Number1 then
						T[Number] = { count = 0, cap = Number1 }
					end
				end
				local Sorts = {}
				
				for _, Sort in p1.sorts do
					local Entry = T[Sort.topicId]
					
					if Entry ~= nil and Sort.recommendationList ~= nil then
						local Copy = table.clone(Sort)
						
						if Entry.cap <= Entry.count then continue end
						local RecommendationList = {}
						
						for _, Value1 in Sort.recommendationList do
							if Entry.cap <= Entry.count then break end
							table.insert(RecommendationList, Value1)
							Entry.count += 1
						end
						Copy.recommendationList = RecommendationList
						table.insert(Sorts, Copy)
					end
				end
				local Game1 = {}
				
				for _, Sort in ipairs(Sorts) do
					for _, Value2 in ipairs(Sort.recommendationList) do
						if Value2.contentType == "Game" then
							local Text = tostring(Value2.contentId)
							local GameEntry = p1.contentMetadata.Game[Text]
							
							if GameEntry then
								local Copy = table.clone(GameEntry)
								Copy.playerCount = nil
								Game1[Text] = Copy
							end
						end
					end
				end
				DiscoveryClientAppStorageModule.setJsonStorageData(DiscoveryClientAppStorageModule.CacheKey.HomeOmniFeedCache, {
					pageType = p1.pageType,
					sorts = Sorts,
					contentMetadata = { Game = Game1 }
				}, 2)
			end)
			
			if not Success then
				DiscoveryEventErrorLoggerModule.reportError("HomeOmniFeedCacheError", Result)
			end
		end)
	end,
	getTopicIdToNumCacheItems = function()
		-- upvalues: LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache (copy)
		local T = {}
		
		for _, Value in string.split(LuaAppOmniRecommendationsTopicIdAndNumberOfItemsToCache, ",") do
			local Parts = string.split(Value, ":")
			local Number: number? = tonumber(Parts[1])
			local Number1: number? = tonumber(Parts[2])
			
			if Number and Number1 then
				T[tostring(Number)] = { count = 0, cap = Number1 }
			end
		end
		return T
	end,
	cacheSduiHomePageData = function(p2)
		-- upvalues: DiscoveryClientAppStorageModule (copy), DiscoveryEventErrorLoggerModule (copy)
		task.spawn(function()
			-- upvalues: DiscoveryClientAppStorageModule (upval), p2 (copy), DiscoveryEventErrorLoggerModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: DiscoveryClientAppStorageModule (upval), p2 (upval)
				DiscoveryClientAppStorageModule.setJsonStorageData(DiscoveryClientAppStorageModule.CacheKey.HomeOmniFeedCache, p2, 3)
			end)
			
			if not Success then
				DiscoveryEventErrorLoggerModule.reportError("HomeSduiFeedCacheError", Result)
			end
		end)
	end,
	getCachedSduiHomePageData = function()
		-- upvalues: DiscoveryClientAppStorageModule (copy)
		local JsonStorageData = DiscoveryClientAppStorageModule.getJsonStorageData(DiscoveryClientAppStorageModule.CacheKey.HomeOmniFeedCache, 3)
		
		return if type(JsonStorageData) == "string" then JsonStorageData else nil
	end
}