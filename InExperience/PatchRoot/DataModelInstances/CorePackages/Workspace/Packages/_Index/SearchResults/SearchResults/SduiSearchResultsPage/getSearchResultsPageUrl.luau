-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("SearchResults").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AddSystemInfoToArgsFunction = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local NewUrlBuilder = UrlBuilder.new({
	path = "search-api/v1/search-results-page-stream",
	base = Url.APIS_URL
})

return function(SearchQuery, SessionId, GlobalSessionId)
	-- upvalues: AddSystemInfoToArgsFunction (copy), UrlBuilder (copy), NewUrlBuilder (copy)
	local Data = {
		searchQuery = SearchQuery,
		sessionId = SessionId,
		globalSessionId = GlobalSessionId
	}
	AddSystemInfoToArgsFunction(Data)
	
	return UrlBuilder.addQueryString(NewUrlBuilder(), Data)
end