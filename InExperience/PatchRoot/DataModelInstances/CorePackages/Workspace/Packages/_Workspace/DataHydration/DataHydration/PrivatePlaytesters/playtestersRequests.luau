-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function playtestersUrl(p1, p2): string
	return ("%s/v1/universes/%d/configuration/playtesters"):format(p1, p2)
end

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.new("develop")
end

local function resolveMutatingNetwork(p1) --[[ Line: 42 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

local function decodePlaytesterIds(p1)
	local List = {}
	local Playtesters = if type(p1) == "table" then p1.playtesters else nil
	
	if type(Playtesters) == "table" then
		for _, Playtester in Playtesters do
			if type(Playtester) == "number" then
				table.insert(List, Playtester)
			elseif type(Playtester) == "table" then
				local UserId = Playtester.userId or Playtester.id
				
				if type(UserId) == "number" then
					table.insert(List, UserId)
				end
			end
		end
	end
	return List
end

local function decodeEligibleIds(p2)
	local Playtesters = if type(p2) == "table" then p2.playtesters else nil
	
	if type(Playtesters) ~= "table" then
		error("playtesters eligibility response has no playtesters list")
	end
	local UserIds = {}
	
	for _, Playtester in Playtesters do
		if type(Playtester) == "table" then
			local UserId = Playtester.userId
			
			if Playtester.isEligible == true and type(UserId) == "number" then
				table.insert(UserIds, UserId)
			end
		end
	end
	return UserIds
end

return {
	fetchPlaytesters = function(p3, p4)
		-- upvalues: UrlBase (copy), FetchFunction (copy), decodePlaytesterIds (copy), AsPromiseFunction (copy)
		local p5 = p4 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "private-playtesters.fetch",
			legacy = true,
			network = p5.network,
			url = ("%s/v1/universes/%d/configuration/playtesters"):format(p5.baseUrl or UrlBase.new("develop"), p3),
			decode = decodePlaytesterIds
		})))
	end,
	addPlaytester = function(p3, Playtesters, p4)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), decodePlaytesterIds (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p5 = p4 or {}
		local _ = p5.network
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "private-playtesters.add",
			legacy = true,
			network = resolveMutatingNetwork(p4),
			url = ("%s/v1/universes/%d/configuration/playtesters"):format(p5.baseUrl or UrlBase.new("develop"), p3),
			body = { playtesters = Playtesters },
			decode = decodePlaytesterIds
		})))
	end,
	fetchEligiblePlaytesters = function(p3, Playtesters, p4)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), decodeEligibleIds (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p5 = p4 or {}
		local _ = p5.network
		
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "private-playtesters.eligibility",
			legacy = true,
			network = resolveMutatingNetwork(p4),
			url = ("%s/v1/universes/%d/configuration/playtesters"):format(p5.baseUrl or UrlBase.new("develop"), p3) .. "/eligibility",
			body = { playtesters = Playtesters },
			decode = decodeEligibleIds
		})))
	end,
	removePlaytester = function(p3, p4, p5)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), decodePlaytesterIds (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p6 = p5 or {}
		local _ = p6.network
		
		return AsPromiseFunction((FetchFunction({
			method = "DELETE",
			analyticsKey = "private-playtesters.remove",
			legacy = true,
			network = resolveMutatingNetwork(p5),
			url = ("%s/v1/universes/%d/configuration/playtesters"):format(p6.baseUrl or UrlBase.new("develop"), p3),
			body = { playtesters = { p4 } },
			decode = decodePlaytesterIds
		})))
	end
}