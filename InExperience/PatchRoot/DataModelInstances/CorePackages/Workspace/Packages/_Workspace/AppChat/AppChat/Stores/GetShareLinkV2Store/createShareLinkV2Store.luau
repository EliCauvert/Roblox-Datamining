-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpClientModule = require(Parent.HttpClient)
local ClassifyShareLinkV2Module = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.classifyShareLinkV2)
local FFlagAppChatGenericShareLinkCardModule = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local NewResult = require(AppChat.Logger):new(script.Name)
local FetchResolvedShareLinkModule = require(script.Parent.Requests.fetchResolvedShareLink)

return function(p1)
	-- upvalues: DataHydrationModule (copy), NewResult (copy), HttpClientModule (copy), FetchResolvedShareLinkModule (copy), ClassifyShareLinkV2Module (copy), FFlagAppChatGenericShareLinkCardModule (copy)
	local p2 = p1 or {}
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		replaceItems = true,
		cache = DataHydrationModule.createDataCache(p2.ttlSeconds, p2.failedTtlSeconds),
		logError = function(p3)
			-- upvalues: NewResult (upval)
			NewResult:warning(`Error resolving share link v2: {tostring(p3)}`)
		end,
		fetchFn = function(p3)
			-- upvalues: HttpClientModule (upval), FetchResolvedShareLinkModule (upval), p2 (copy), ClassifyShareLinkV2Module (upval)
			return HttpClientModule.asPromise(FetchResolvedShareLinkModule(p3, p2.network)):andThen(ClassifyShareLinkV2Module)
		end
	})
	local Tbl = {}
	
	return {
		getCachedClassification = DataResolver.getCachedItem,
		fetchClassification = DataResolver.fetchItem,
		getAndFetchClassification = DataResolver.getAndFetchItem,
		claimFirstRenderLog = function(Key): boolean
			-- upvalues: Tbl (copy)
			if Tbl[Key] then
				return false
			else
				Tbl[Key] = true
				
				return true
			end
		end,
		clear = if FFlagAppChatGenericShareLinkCardModule then function()
			-- upvalues: Tbl (copy), DataResolver (copy)
			table.clear(Tbl)
			DataResolver.clear()
		end else DataResolver.clear,
		dispose = DataResolver.dispose
	}
end