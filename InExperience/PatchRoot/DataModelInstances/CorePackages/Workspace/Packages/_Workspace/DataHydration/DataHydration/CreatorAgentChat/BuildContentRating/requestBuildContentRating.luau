-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local GetDefaultAuthHeadersModule = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local ResolveCasApiUrlModule = require(script.Parent.Parent.Env.resolveCasApiUrl)
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local Set = { ready = true, applying = true, applied = true }

local function toEgsLocaleCode(LocaleCode): string --[[ Line: 57 | Recovered 1 call inlined by the compiler ]]
	return (string.gsub(string.lower(if LocaleCode == "" then "en-us" else LocaleCode), "-", "_"))
end

local function decodeContentRating(p1)
	-- upvalues: Set (copy)
	if typeof(p1) ~= "table" then
		error("content rating response is not an object")
	end
	local State = p1.state
	
	if State ~= "none" and State ~= "rating" and (typeof(State) ~= "string" or not Set[State]) then
		error(`content rating response has an unknown state: {tostring(State)}`)
	end
	local IsViewed = p1.viewed == true
	
	if Set[State] ~= true then
		return { state = State, viewed = IsViewed }
	end
	local RunId = p1.runId
	local Rating = p1.rating
	local DisplayName = if typeof(Rating) == "table" then Rating.displayName else nil
	
	if typeof(RunId) ~= "string" or RunId == "" or typeof(DisplayName) ~= "string" then
		error(`content rating response in state {State} is missing runId or rating`)
	end
	return {
		state = State,
		runId = RunId,
		displayName = DisplayName,
		viewed = IsViewed
	}
end

local function decodeApplyResult(_)
	return { state = "applying" }
end

local function post(p1, p2, Body, AnalyticsKey, Decode)
	-- upvalues: GetDefaultAuthHeadersModule (copy), HttpClientModule (copy), ResolveCasApiUrlModule (copy), WithCsrfRetryModule (copy)
	return HttpClientModule.fetch({
		method = "POST",
		url = p1.url or ResolveCasApiUrlModule(p2),
		headers = (p1.getAuthHeaders or GetDefaultAuthHeadersModule)(),
		body = Body,
		network = p1.network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork()),
		analyticsKey = AnalyticsKey,
		decode = Decode
	})
end

return {
	requestGet = function(p1)
		-- upvalues: post (copy), decodeContentRating (copy), toEgsLocaleCode (copy)
		local LocaleCode = p1.localeCode
		
		return post(p1, "/creator-agents-service/v1/build/content-rating/get", {
			universeId = p1.universeId,
			localeCode = toEgsLocaleCode(LocaleCode),
			markViewed = p1.markViewed
		}, "cas.content-rating.get", decodeContentRating)
	end,
	requestApply = function(p1)
		-- upvalues: post (copy), decodeApplyResult (copy)
		return post(p1, "/creator-agents-service/v1/build/content-rating/apply", { universeId = p1.universeId, runId = p1.runId }, "cas.content-rating.apply", decodeApplyResult)
	end
}