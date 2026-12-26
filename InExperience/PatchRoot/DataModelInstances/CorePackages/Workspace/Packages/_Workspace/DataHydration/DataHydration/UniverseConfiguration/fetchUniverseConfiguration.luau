-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.UniverseConfigurationStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function summaryUrl(p1, p2): string
	return ("%s/v1/universes/%d"):format(p1, p2)
end

local function configurationUrl(p1, p2): string
	return ("%s/v1/universes/%d/configuration"):format(p1, p2)
end

local function patchConfigurationUrl(p1, p2): string
	return ("%s/v2/universes/%d/configuration"):format(p1, p2)
end

local function teamCreateUrl(p1, p2): string
	return ("%s/v1/universes/%d/teamcreate"):format(p1, p2)
end

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.new("develop")
end

local function resolveMutatingNetwork(p1) --[[ Line: 40 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

return {
	fetchSummary = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "universe-configuration.get-summary",
			legacy = true,
			network = p3.network,
			url = ("%s/v1/universes/%d"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	fetchConfiguration = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "universe-configuration.get-configuration",
			legacy = true,
			network = p3.network,
			url = ("%s/v1/universes/%d/configuration"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	patchConfiguration = function(p1, Body, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p3 = p2 or {}
		local _ = p3.network
		
		return AsPromiseFunction((FetchFunction({
			method = "PATCH",
			analyticsKey = "universe-configuration.patch-configuration",
			legacy = true,
			network = resolveMutatingNetwork(p2),
			url = ("%s/v2/universes/%d/configuration"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			body = Body,
			decode = function(p4)
				if p4.studioAccessToApisAllowed ~= nil then
					p4.isStudioAccessToApisAllowed = p4.studioAccessToApisAllowed
				end
				return p4
			end
		})))
	end,
	fetchTeamCreate = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "universe-configuration.get-team-create",
			legacy = true,
			network = p3.network,
			url = ("%s/v1/universes/%d/teamcreate"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	setTeamCreate = function(p1, IsEnabled, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p3 = p2 or {}
		local _ = p3.network
		
		return AsPromiseFunction((FetchFunction({
			method = "PATCH",
			analyticsKey = "universe-configuration.set-team-create",
			legacy = true,
			network = resolveMutatingNetwork(p2),
			url = ("%s/v1/universes/%d/teamcreate"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			body = { isEnabled = IsEnabled },
			decode = function(_)
				-- upvalues: IsEnabled (copy)
				return { isEnabled = IsEnabled }
			end
		})))
	end
}