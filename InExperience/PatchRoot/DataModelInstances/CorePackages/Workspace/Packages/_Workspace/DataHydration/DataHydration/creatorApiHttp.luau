-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilderModule = require(Parent.UrlBuilder)
local UrlBase = UrlBuilderModule.UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local Module = {
	baseUrl = function(p1)
		-- upvalues: UrlBase (copy)
		return (p1 or {}).baseUrl or UrlBase.APIS
	end,
	withoutRestrictedAcceptHeader = function(MutatingNetwork)
		return {
			request = function(Tbl, p1)
				-- upvalues: MutatingNetwork (copy)
				local Headers = nil
				
				if Tbl.headers ~= nil then
					local T = {}
					
					for i, Header in Tbl.headers do
						if string.lower(i) ~= "accept" then
							T[i] = Header
						end
					end
					Headers = T
				end
				local Copy = table.clone(Tbl)
				Copy.headers = Headers
				
				return MutatingNetwork.request(Copy, p1)
			end
		}
	end
}

function Module.readNetwork(p1)
	-- upvalues: Module (copy), HttpClientModule (copy)
	local p2 = p1 or {}
	local ReadNetwork = p2.readNetwork or p2.network
	
	if ReadNetwork == nil then
		local RequestInternalNetwork = HttpClientModule.createRequestInternalNetwork()
		
		return Module.withoutRestrictedAcceptHeader(if p2.retryReads == false then RequestInternalNetwork else HttpClientModule.withRetry(RequestInternalNetwork))
	else
		return Module.withoutRestrictedAcceptHeader(ReadNetwork)
	end
end

function Module.mutatingNetwork(p1)
	-- upvalues: Module (copy), WithCsrfRetryModule (copy), HttpClientModule (copy)
	local p2 = p1 or {}
	
	return Module.withoutRestrictedAcceptHeader(p2.mutatingNetwork or (p2.network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())))
end

function Module.imagePart(p1)
	return {
		name = "imageFile",
		value = p1.content,
		fileName = p1.fileName,
		contentType = p1.contentType
	}
end

function Module.buildMultipartBody(List): string
	local List1 = {}
	
	for _, Value in List do
		table.insert(List1, "--" .. "-------CreatorMonetizationFormBoundary" .. "\r\n" .. (if Value.fileName == nil then ("Content-Disposition: form-data; name=\"%s\""):format(Value.name) else ("Content-Disposition: form-data; name=\"%s\"; filename=\"%s\""):format(Value.name, Value.fileName)) .. "\r\n" .. (if Value.contentType == nil then "" else "Content-Type: " .. Value.contentType .. "\r\n") .. "\r\n" .. Value.value .. "\r\n")
	end
	table.insert(List1, "---------CreatorMonetizationFormBoundary--\r\n")
	
	return table.concat(List1)
end

local function tryJsonDecode(Buf) --[[ Line: 118 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if Buf == nil or Buf == "" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, if typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf)
		
		return if Success then Result else nil
	end
end

local function isOk(StatusCode: number): boolean --[[ Line: 127 | Recovered 2 calls inlined by the compiler ]]
	return StatusCode >= 200 and StatusCode < 300
end

function Module.errorFrom(p1)
	-- upvalues: HttpService (copy), tryJsonDecode (copy)
	local ResponseBody = p1.responseBody
	local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
	if typeof(TryJsonDecodeResult) == "table" then
		local ErrorMessage = TryJsonDecodeResult.errorMessage or TryJsonDecodeResult.message
		
		if typeof(ErrorMessage) == "string" then
			return if typeof(TryJsonDecodeResult.errorCode) == "string" then `{TryJsonDecodeResult.errorCode}: {ErrorMessage}` else ErrorMessage, p1.statusCode
		end
	end
	return ("http %d: %s"):format(p1.statusCode, if typeof(p1.responseBody) == "buffer" then buffer.tostring(p1.responseBody) else p1.responseBody or ""), p1.statusCode
end

function Module.jsonDecoder(Callback)
	-- upvalues: Module (copy), HttpService (copy), tryJsonDecode (copy), isOk (copy)
	return function(p1)
		-- upvalues: Module (upval), Callback (copy), HttpService (upval), tryJsonDecode (upval), isOk (upval)
		local StatusCode: number = p1.statusCode
		
		if isOk(StatusCode) then
			local ResponseBody = p1.responseBody
			local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
			return Callback(TryJsonDecodeResult), nil, nil
		else
			local ErrorFromResult, ErrorFromResult2 = Module.errorFrom(p1)
			
			return nil, ErrorFromResult, ErrorFromResult2
		end
	end
end

function Module.noContentDecoder(Callback)
	-- upvalues: Module (copy), isOk (copy)
	return function(p1)
		-- upvalues: Module (upval), Callback (copy), isOk (upval)
		local StatusCode: number = p1.statusCode
		
		if isOk(StatusCode) then
			return Callback(), nil, nil
		else
			local ErrorFromResult, ErrorFromResult2 = Module.errorFrom(p1)
			
			return nil, ErrorFromResult, ErrorFromResult2
		end
	end
end

function Module.multipart(NetworkImpl, Method, Url, p1, AnalyticsKey, Decode)
	-- upvalues: HttpClientModule (copy), Module (copy)
	return HttpClientModule.asPromise(HttpClientModule.createRequest({
		networkImpl = NetworkImpl,
		method = Method,
		url = Url,
		body = Module.buildMultipartBody(p1),
		headers = {},
		encode = HttpClientModule.encodeRaw("multipart/form-data; boundary=-------CreatorMonetizationFormBoundary"),
		decode = Decode,
		analyticsKey = AnalyticsKey
	}))
end

function Module.json(NetworkImpl, Method, Url, Body, AnalyticsKey, Decode)
	-- upvalues: HttpClientModule (copy)
	return HttpClientModule.asPromise(HttpClientModule.createRequest({
		networkImpl = NetworkImpl,
		method = Method,
		url = Url,
		body = Body,
		headers = {},
		decode = Decode,
		analyticsKey = AnalyticsKey
	}))
end

function Module.get(p1, Url, AnalyticsKey, p2)
	-- upvalues: HttpClientModule (copy), Module (copy)
	return HttpClientModule.asPromise(HttpClientModule.createRequest({
		method = "GET",
		body = nil,
		networkImpl = Module.readNetwork(p1),
		url = Url,
		headers = {},
		analyticsKey = AnalyticsKey,
		decode = Module.jsonDecoder(p2)
	}))
end

function Module.withQuery(p1, List)
	-- upvalues: UrlBuilderModule (copy)
	local T = {}
	
	for i, Value in List do
		if Value ~= nil and Value ~= "" then
			T[i] = Value
		end
	end
	if next(T) == nil then
		return p1
	else
		return UrlBuilderModule.UrlBuilder.addQueryString(p1, T)
	end
end

return Module