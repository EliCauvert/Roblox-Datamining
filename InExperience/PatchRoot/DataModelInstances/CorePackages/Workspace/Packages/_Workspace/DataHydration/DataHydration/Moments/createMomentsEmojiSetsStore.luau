-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.MomentsTypes)
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(script.Parent.MomentsStoreTypes)
local GetEmojiSetsModule = require(script.Parent.Requests.getEmojiSets)
local DecodeEmojiSetsModule = require(script.Parent.Util.decodeEmojiSets)
local ResolveMomentsEmojiCatalogModule = require(script.Parent.Util.resolveMomentsEmojiCatalog)
local ValidateMomentsEmojiCatalogModule = require(script.Parent.Util.validateMomentsEmojiCatalog)

local function shouldRefreshCachedEmojiSets(p1): boolean
	return p1 == nil
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), HttpClientModule (copy), GetEmojiSetsModule (copy), ValidateMomentsEmojiCatalogModule (copy), PromiseModule (copy), shouldRefreshCachedEmojiSets (copy), ResolveMomentsEmojiCatalogModule (copy), DecodeEmojiSetsModule (copy)
	local p2 = p1 or {}
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		replaceItems = true,
		cache = CreateDataCacheModule(),
		fetchFn = function(_, _)
			-- upvalues: HttpClientModule (upval), GetEmojiSetsModule (upval), p2 (copy), ValidateMomentsEmojiCatalogModule (upval), PromiseModule (upval)
			return HttpClientModule.asPromise(GetEmojiSetsModule(p2.network)):andThen(function(Result)
				-- upvalues: ValidateMomentsEmojiCatalogModule (upval), PromiseModule (upval)
				if ValidateMomentsEmojiCatalogModule.isValidCachedGetEmojiSetsResponse(Result) then
					return Result
				else
					return PromiseModule.reject("Moments emoji-api returned an invalid or empty catalog")
				end
			end)
		end
	})
	
	return {
		getAndFetchEmojiSets = function()
			-- upvalues: DataResolverModule (copy), shouldRefreshCachedEmojiSets (upval)
			return DataResolverModule.getAndFetchItem("emoji-sets", shouldRefreshCachedEmojiSets)
		end,
		getEmojis = function(p3)
			-- upvalues: DataResolverModule (copy), ResolveMomentsEmojiCatalogModule (upval)
			return ResolveMomentsEmojiCatalogModule.resolveMomentsEmojiCatalog((DataResolverModule.getCachedItem("emoji-sets").data(p3))).emojis
		end,
		getCachedEmojiCatalog = function(p3)
			-- upvalues: DataResolverModule (copy), ValidateMomentsEmojiCatalogModule (upval), DecodeEmojiSetsModule (upval)
			local EmojiSetsCachedItem = DataResolverModule.getCachedItem("emoji-sets")
			local DataResult = EmojiSetsCachedItem.data(p3)
			
			return if ValidateMomentsEmojiCatalogModule.isValidCachedGetEmojiSetsResponse(DataResult) then {
				source = "cache",
				emojis = DecodeEmojiSetsModule.flattenEmojis(DataResult),
				status = EmojiSetsCachedItem.status(p3)
			} else {
				source = "unavailable",
				emojis = {},
				status = EmojiSetsCachedItem.status(p3)
			}
		end,
		dispose = function()
			-- upvalues: DataResolverModule (copy)
			DataResolverModule.dispose()
		end
	}
end