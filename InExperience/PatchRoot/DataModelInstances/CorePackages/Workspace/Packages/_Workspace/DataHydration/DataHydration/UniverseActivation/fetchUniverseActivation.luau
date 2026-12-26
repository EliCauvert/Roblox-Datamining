-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.UniverseActivationStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function eligibilityUrl(p1, p2): string
	return ("%s/v1/universes/%d/activation-eligibility"):format(p1, p2)
end

local function activateUrl(p1, p2): string
	return ("%s/v1/universes/%d/activate"):format(p1, p2)
end

local function deactivateUrl(p1, p2): string
	return ("%s/v1/universes/%d/deactivate"):format(p1, p2)
end

local function v2ConfigurationUrl(p1, p2): string
	return ("%s/v2/universes/%d/configuration"):format(p1, p2)
end

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.new("develop")
end

local function resolveMutatingNetwork(p1) --[[ Line: 39 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

return {
	fetchEligibility = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "universe-activation.get-eligibility",
			legacy = true,
			network = p3.network,
			url = ("%s/v1/universes/%d/activation-eligibility"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	activate = function(p1, p2, p3)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p4 = p3 or {}
		local _ = p4.network
		local BaseUrl = p4.baseUrl or UrlBase.new("develop")
		local Body = {}
		
		if p2 and p2.versionId ~= nil then
			Body.versionId = p2.versionId
		end
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "universe-activation.activate",
			legacy = true,
			network = resolveMutatingNetwork(p3),
			url = ("%s/v1/universes/%d/activate"):format(BaseUrl, p1),
			body = Body,
			decode = function(_)
				return { isActive = true }
			end
		})))
	end,
	deactivate = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p3 = p2 or {}
		local _ = p3.network
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "universe-activation.deactivate",
			legacy = true,
			network = resolveMutatingNetwork(p2),
			url = ("%s/v1/universes/%d/deactivate"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			body = {},
			decode = function(_)
				return { isActive = false }
			end
		})))
	end,
	fetchAudiences = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "universe-activation.get-audiences",
			legacy = true,
			network = p3.network,
			url = ("%s/v2/universes/%d/configuration"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end,
	setAudiences = function(Id, Audiences, p1)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p2 = p1 or {}
		local _ = p2.network
		
		return AsPromiseFunction((FetchFunction({
			method = "PATCH",
			analyticsKey = "universe-activation.set-audiences",
			legacy = true,
			network = resolveMutatingNetwork(p1),
			url = ("%s/v2/universes/%d/configuration"):format(p2.baseUrl or UrlBase.new("develop"), Id),
			body = { audiences = Audiences },
			decode = function(p3)
				-- upvalues: Id (copy), Audiences (copy)
				return if p3 and typeof(p3) == "table" and p3.audiences ~= nil then p3 else { id = Id, audiences = Audiences }
			end
		})))
	end
}