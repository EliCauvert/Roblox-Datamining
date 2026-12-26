-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilderModule = require(Parent.UrlBuilder)
local UrlBase = UrlBuilderModule.UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local FFlagBuildWithGroups = require(Parent.SharedFlags).FFlagBuildWithGroups
local _ = require(script.Parent.UniverseSearchStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return function(p1, p2)
	-- upvalues: UrlBase (copy), FFlagBuildWithGroups (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), UrlBuilderModule (copy)
	local p3 = p2 or {}
	local BaseUrl = p3.baseUrl or UrlBase.APIS
	
	if FFlagBuildWithGroups and p1.creators ~= nil then
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "universes-search.multi-creator-search",
			network = WithCsrfRetryModule(p3.network or HttpClientModule.createRequestInternalNetwork()),
			url = BaseUrl .. "/universes/v1/search",
			body = {
				creators = p1.creators,
				surface = p1.surface,
				search = p1.search,
				isArchived = p1.isArchived,
				isPublic = p1.isPublic,
				isShared = p1.isShared,
				isTeamCreateEnabled = p1.isTeamCreateEnabled,
				sortParam = p1.sortParam,
				sortOrder = p1.sortOrder,
				needsAssetOptions = p1.needsAssetOptions,
				limit = p1.pageSize,
				cursor = p1.cursor
			},
			decode = function(p4)
				return p4
			end
		})))
	end
	local T = {}
	
	if p1.creatorType ~= nil then
		T.CreatorType = p1.creatorType
	end
	if p1.creatorTargetId ~= nil then
		T.CreatorTargetId = p1.creatorTargetId
	end
	if p1.surface ~= nil then
		T.Surface = p1.surface
	end
	if p1.search ~= nil then
		T.Search = p1.search
	end
	if p1.isArchived ~= nil then
		T.IsArchived = tostring(p1.isArchived)
	end
	if p1.isPublic ~= nil then
		T.IsPublic = tostring(p1.isPublic)
	end
	if p1.isShared ~= nil then
		T.IsShared = tostring(p1.isShared)
	end
	if p1.isTeamCreateEnabled ~= nil then
		T.IsTeamCreateEnabled = tostring(p1.isTeamCreateEnabled)
	end
	if p1.sortParam ~= nil then
		T.SortParam = p1.sortParam
	end
	if p1.sortOrder ~= nil then
		T.SortOrder = p1.sortOrder
	end
	if p1.needsAssetOptions ~= nil then
		T.NeedsAssetOptions = tostring(p1.needsAssetOptions)
	end
	if p1.pageIndex ~= nil then
		T.PageIndex = p1.pageIndex
	end
	if p1.pageSize ~= nil then
		T.PageSize = p1.pageSize
	end
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "universes-search.search",
		network = p3.network,
		url = UrlBuilderModule.UrlBuilder.addQueryString(BaseUrl .. "/universes/v1/search", T),
		decode = function(p4)
			return p4
		end
	})))
end