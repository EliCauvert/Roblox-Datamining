-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.MomentsTypes)
local _ = require(script.Parent.MomentsStoreTypes)
local ReactToFeedItemModule = require(script.Parent.Requests.reactToFeedItem)
local ReactToFeedItemV2Module = require(script.Parent.Requests.reactToFeedItemV2)
local CreateMomentsEmojiSetsStoreModule = require(script.Parent.createMomentsEmojiSetsStore)
local FFlagMomentsEmojiSetsApiModule = require(script.Parent.FFlagMomentsEmojiSetsApi)
local FFlagMomentsComments = require(Parent.SharedFlags).FFlagMomentsComments

return function(p1)
	-- upvalues: HttpClientModule (copy), ReactToFeedItemModule (copy), ReactToFeedItemV2Module (copy), PromiseModule (copy), FFlagMomentsEmojiSetsApiModule (copy), FFlagMomentsComments (copy), CreateMomentsEmojiSetsStoreModule (copy)
	local p2 = p1 or {}
	
	local function reactToFeedItem(p3)
		-- upvalues: HttpClientModule (upval), ReactToFeedItemModule (upval), p2 (copy)
		return HttpClientModule.asPromise(ReactToFeedItemModule(p3, p2.network))
	end
	
	local function reactToFeedItemV2(p3)
		-- upvalues: HttpClientModule (upval), ReactToFeedItemV2Module (upval), p2 (copy), PromiseModule (upval)
		return HttpClientModule.asPromise(ReactToFeedItemV2Module(p3, p2.network)):catch(function(Err)
			-- upvalues: PromiseModule (upval)
			warn(`[Moments] Failed to react to feed item (v2): {tostring(Err)}`)
			
			return PromiseModule.reject(Err)
		end)
	end
	
	if not FFlagMomentsEmojiSetsApiModule and not FFlagMomentsComments then
		return { reactToFeedItem = reactToFeedItem }
	end
	local MomentsEmojiSetsStoreModule = CreateMomentsEmojiSetsStoreModule(p2)
	local Data = {
		reactToFeedItem = reactToFeedItem,
		getAndFetchEmojiSets = MomentsEmojiSetsStoreModule.getAndFetchEmojiSets
	}
	
	if FFlagMomentsComments then
		Data.getCachedEmojiCatalog = MomentsEmojiSetsStoreModule.getCachedEmojiCatalog
	end
	if FFlagMomentsEmojiSetsApiModule then
		Data.reactToFeedItemV2 = reactToFeedItemV2
		Data.getEmojis = MomentsEmojiSetsStoreModule.getEmojis
	end
	return Data
end