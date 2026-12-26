-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.UniverseCreateStoreTypes)

local function tryJsonDecode(Buf) --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if Buf == nil or Buf == "" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, if typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf)
		
		return if Success then Result else nil
	end
end

local function decode(p1)
	-- upvalues: HttpService (copy), tryJsonDecode (copy)
	local ResponseBody = p1.responseBody
	local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
	if typeof(TryJsonDecodeResult) == "table" and typeof(TryJsonDecodeResult.code) == "string" and typeof(TryJsonDecodeResult.message) == "string" then
		return nil, ("%s: %s"):format(TryJsonDecodeResult.code, TryJsonDecodeResult.message), p1.statusCode
	elseif p1.statusCode < 200 or p1.statusCode >= 300 then
		return nil, ("http %d: %s"):format(p1.statusCode, if typeof(p1.responseBody) == "buffer" then buffer.tostring(p1.responseBody) else p1.responseBody or ""), p1.statusCode
	else
		return TryJsonDecodeResult, nil, nil
	end
end

return function(Body, p1)
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy), UrlBase (copy), decode (copy)
	local p2 = p1 or {}
	local Network = p2.network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
	
	return HttpClientModule.asPromise((HttpClientModule.createRequest({
		method = "POST",
		analyticsKey = "universes-create.create",
		networkImpl = Network,
		url = (p2.baseUrl or UrlBase.APIS) .. "/universes/v1/universes/create",
		body = Body,
		decode = decode
	})))
end