-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.ServerManagementStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.APIS
end

local function resolveMutatingNetwork(p1) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

return {
	fetchListRestartStatuses = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "server-management.list-restart-statuses",
			network = p3.network,
			url = ("%s%s/universes/%d/restarts"):format(p3.baseUrl or UrlBase.APIS, "/server-management/v1", p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	fetchForecastRestart = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "server-management.forecast-restart",
			network = p3.network,
			url = ("%s%s/universes/%d/restarts:forecast"):format(p3.baseUrl or UrlBase.APIS, "/server-management/v1", p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	launchRestart = function(p1, p2, p3)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p4 = p3 or {}
		local _ = p4.network
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "server-management.launch-restart",
			network = resolveMutatingNetwork(p3),
			url = ("%s%s/universes/%d/restarts"):format(p4.baseUrl or UrlBase.APIS, "/server-management/v1", p1),
			body = p2 or {},
			decode = function(p5)
				return p5
			end
		})))
	end
}