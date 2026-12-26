-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.UserSettingsStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function settingsAndOptionsUrl(): string --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpModule (copy)
	return `{HttpModule.Url.APIS_URL}user-settings-api/v1/user-settings`
end

local function normalizeCachedUserSettings(CurrentValues)
	if typeof(CurrentValues) ~= "table" then
		return {}
	end
	local T = {}
	
	for i, CurrentValue in CurrentValues do
		T[i] = { currentValue = CurrentValue }
	end
	return T
end

local function settingsUpdateUrl(): string --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpModule (copy)
	return `{HttpModule.Url.APIS_URL}user-settings-api/v1/user-settings`
end

return {
	fetchSettingsAndOptions = function(p1)
		-- upvalues: HttpClientModule (copy), FetchFunction (copy), HttpModule (copy), normalizeCachedUserSettings (copy), AsPromiseFunction (copy), settingsAndOptionsUrl (copy)
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "user-settings.settings-and-options.get",
			url = settingsAndOptionsUrl(),
			network = p1 and p1.network or HttpClientModule.createRequestInternalNetwork(),
			decode = function(p2)
				-- upvalues: normalizeCachedUserSettings (upval)
				return (normalizeCachedUserSettings(p2))
			end
		})))
	end,
	postUserSettings = function(Body, p1)
		-- upvalues: HttpClientModule (copy), FetchFunction (copy), HttpModule (copy), WithCsrfRetryModule (copy), AsPromiseFunction (copy), settingsUpdateUrl (copy)
		return AsPromiseFunction((FetchFunction({
			method = "POST",
			analyticsKey = "user-settings.update.post",
			url = settingsUpdateUrl(),
			body = Body,
			network = WithCsrfRetryModule(p1 and p1.network or HttpClientModule.createRequestInternalNetwork()),
			decode = function(_)
				-- upvalues: Body (copy)
				return Body
			end
		})))
	end
}