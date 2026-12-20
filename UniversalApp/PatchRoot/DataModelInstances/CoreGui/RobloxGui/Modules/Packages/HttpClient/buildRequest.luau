local Parent = script:FindFirstAncestor("HttpClient").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local HttpClient = require(Parent.Host.createLogger)("HttpClient")
local config = {
	accountinformation = "accountinformation",
	ads = "ads",
	api = "api",
	apis = "apis",
	auth = "auth",
	create = "create",
	develop = "develop",
	friends = "friends",
	games = "games",
	groups = "groups",
	notifications = "notifications",
	thumbnails = "thumbnails",
	thumbnailsDelivery = "thumbnailsdelivery",
	voice = "voice",
	www = "www"
}
local HttpClientBaseDomain = HostScopeModule.declare("HttpClient.baseDomain", function(): string
	-- upvalues: HttpClient (copy)
	local BaseUrl: string = game:GetService("ContentProvider").BaseUrl
	local _, EndIndex = string.find(BaseUrl, "://", 1, true)
	local FoundAt = if EndIndex == nil then nil else string.find(BaseUrl, ".", EndIndex + 1, true)
	
	if FoundAt == nil then
		HttpClient.error("the engine's base URL does not parse; requests use production's domain", { baseUrl = BaseUrl })
		
		return "roblox.com"
	else
		local Segment = string.sub(BaseUrl, FoundAt + 1)
		
		return if string.sub(Segment, -1) == "/" then string.sub(Segment, 1, -2) else Segment
	end
end)

local function noAnalytics() end

local function _(p1, p2)
	return if p1.kind == "field" then p2[p1.field] elseif p1.kind == "literal" then p1.value elseif p1.enabled() then p2[p1.field] else nil
end

local _ = function(p1, p2): string
	-- upvalues: config (copy), HttpClientBaseDomain (copy)
	local Entry = if p1 == nil then nil else config[p1]
	assert(Entry, `unknown request base "{tostring(p2)}"`)
	
	return `https://{Entry}.{HttpClientBaseDomain.get()}{p2}`
end

local function urlEncode(Input)
	return game:GetService("HttpService"):UrlEncode(Input)
end

local _ = function(Text: string, p1, p2): string
	-- upvalues: urlEncode (copy)
	return (string.gsub(Text, "{([^{}]+)}", function(Match)
		-- upvalues: p1 (copy), p2 (copy), urlEncode (upval)
		local Text = tostring(p1[Match])
		
		return if p2 == nil or p2[Match] ~= "url" then Text else urlEncode(Text)
	end))
end

local function originUrl(p1, Origin, p2): string
	-- upvalues: urlEncode (copy)
	local v1 = p2[Origin]
	local Text = if typeof(v1) == "string" then v1 else nil
	assert(Text ~= nil and (string.match(Text, "^https://[%w%-%.]+$") ~= nil or string.match(Text, "^https://[%w%-%.]+:%d+$") ~= nil), `request {p1.name}: field "{Origin}" must be an origin (https://<host>), got {tostring(v1)}`)
	local PathEncode = p1.pathEncode
	
	return Text .. string.gsub(p1.path, "{([^{}]+)}", function(Match)
		-- upvalues: p2 (copy), PathEncode (copy), urlEncode (upval)
		local Text = tostring(p2[Match])
		
		return if PathEncode == nil or PathEncode[Match] ~= "url" then Text else urlEncode(Text)
	end)
end

local _ = function(Text: string): string
	return (string.gsub(Text, "[^%w_%-%.!~*'()]", function(Text: string): string
		return string.format("%%%02X", string.byte(Text))
	end))
end

local function queryString(Query, p1): string
	local List = {}
	
	for i in Query do
		table.insert(List, i)
	end
	table.sort(List)
	local List1 = {}
	
	for _, Text in List do
		local QueryEntry = Query[Text]
		local Value = if QueryEntry.kind == "field" then p1[QueryEntry.field] elseif QueryEntry.kind == "literal" then QueryEntry.value elseif QueryEntry.enabled() then p1[QueryEntry.field] else nil
		
		if typeof(Value) ~= "table" then
			if Value ~= nil then
				table.insert(List1, `{string.gsub(Text, "[^%w_%-%.!~*'()]", function(Text: string): string
					return string.format("%%%02X", string.byte(Text))
				end)}={string.gsub(tostring(Value), "[^%w_%-%.!~*'()]", function(Text: string): string
					return string.format("%%%02X", string.byte(Text))
				end)}`)
				continue
			end
			continue
		end
		for _, value in Value do
			table.insert(List1, `{string.gsub(Text, "[^%w_%-%.!~*'()]", function(Text: string): string
				return string.format("%%%02X", string.byte(Text))
			end)}={string.gsub(tostring(value), "[^%w_%-%.!~*'()]", function(Text: string): string
				return string.format("%%%02X", string.byte(Text))
			end)}`)
		end
	end
	return if #List1 > 0 then "?" .. table.concat(List1, "&") else ""
end

local function entries(Body, p2)
	local t = {}
	
	for i, value in Body do
		t[i] = if value.kind == "field" then p2[value.field] elseif value.kind == "literal" then value.value elseif value.enabled() then p2[value.field] else nil
	end
	return t
end

local _ = function(p3, p4)
	-- upvalues: entries (copy)
	if p3.body ~= nil then
		return (entries(p3.body, p4))
	end
	local BodyField = p3.bodyField
	
	if BodyField == nil then
		return nil
	else
		local v1 = p4[BodyField]
		
		return if p3.encoding == "protobuf" and typeof(v1) == "table" then v1:encode() else v1
	end
end

local function headers(p3, p4)
	local ResponseEncoding = p3.responseEncoding or (p3.encoding or "json")
	local config = {
		Accept = if ResponseEncoding == "protobuf" then "application/x-protobuf" else "application/json"
	}
	
	if p3.headers ~= nil then
		for i, header in p3.headers do
			local Value = if header.kind == "field" then p4[header.field] elseif header.kind == "literal" then header.value elseif header.enabled() then p4[header.field] else nil
			
			if Value ~= nil then
				config[i] = tostring(Value)
			end
		end
	end
	return config
end

local function buildFetchOptions(p5, p6, p7)
	-- upvalues: originUrl (copy), urlEncode (copy), config (copy), HttpClientBaseDomain (copy), queryString (copy), headers (copy), entries (copy), noAnalytics (copy)
	local T = if p6 == nil then {} else p6
	local P24 = p7 or {}
	local IsIsStreaming = p5.isStreaming == true
	assert(IsIsStreaming == (P24.onMessage ~= nil), `request {p5.name}: {if IsIsStreaming then "streams, so a send passes onMessage" else "does not stream"}`)
	local Decode = P24.decode or function(p8)
		return p8
	end
	local Retry = if P24.retry == nil then p5.retry else P24.retry
	local TransportTimeoutMsFunction = p5.transportTimeoutMs
	local Origin = p5.origin
	assert(Origin == nil or p5.base == nil, `request {p5.name}: declares both base and origin`)
	local OriginUrlResult = nil
	
	if Origin == nil then
		local Base = p5.base
		local PathEncode = p5.pathEncode
		local Replaced = string.gsub(p5.path, "{([^{}]+)}", function(Match)
			-- upvalues: T (copy), PathEncode (copy), urlEncode (upval)
			local Text = tostring(T[Match])
			
			return if PathEncode == nil or PathEncode[Match] ~= "url" then Text else urlEncode(Text)
		end)
		local Entry = if Base == nil then nil else config[Base]
		assert(Entry, `unknown request base "{tostring(Base)}"`)
		OriginUrlResult = `https://{Entry}.{HttpClientBaseDomain.get()}{Replaced}`
	else
		OriginUrlResult = originUrl(p5, Origin, T)
	end
	local config1 = {
		method = p5.method,
		url = OriginUrlResult .. (if p5.query == nil then "" else queryString(p5.query, T)),
		headers = headers(p5, T)
	}
	local EntriesResult = nil
	
	if p5.body == nil then
		local BodyField = p5.bodyField
		
		if BodyField == nil then
			EntriesResult = nil
		else
			local Entry = T[BodyField]
			EntriesResult = if p5.encoding == "protobuf" and typeof(Entry) == "table" then Entry:encode() else Entry
		end
	else
		EntriesResult = entries(p5.body, T)
	end
	config1.body = EntriesResult
	config1.requestEncoding = p5.encoding
	config1.responseEncoding = p5.responseEncoding or p5.encoding
	config1.decode = Decode
	config1.analyticsKey = P24.analyticsKey or (p5.analyticsKey or p5.name)
	config1.analytics = if p5.shouldSendAnalytics == false then noAnalytics else P24.analytics
	config1.retry = Retry
	config1.statusCodeActions = P24.statusCodeActions
	config1.network = P24.network
	config1.onMessage = P24.onMessage
	config1.priority = if P24.priority == nil then p5.priority else P24.priority
	config1.timeoutMs = if P24.timeoutMs == nil then if TransportTimeoutMsFunction == nil then nil else TransportTimeoutMsFunction() else P24.timeoutMs
	
	return config1
end

local _ = function(p8, Text: string)
	local v1 = p8
	
	for i in string.gmatch(Text, "[^%.]+") do
		if typeof(v1) ~= "table" then
			return nil
		end
		v1 = v1[i]
	end
	return v1
end

local _ = function(p9, Text: string)
	local v2 = p9
	local v3 = nil
	
	for i in string.gmatch(Text, "[^%.]+") do
		if typeof(v2) == "table" then
			v2 = v2[i]
			continue
		else
			v3 = nil
		end
		return if typeof(v3) == "string" and v3 ~= "" then v3 else nil
	end
	v3 = v2
end

local _ = function(p10): boolean
	return p10.loadedCount == true
end

return table.freeze({
	requestUrl = function(p10, p11): string
		-- upvalues: config (copy), HttpClientBaseDomain (copy)
		local Entry = if p10 == nil then nil else config[p10]
		assert(Entry, `unknown request base "{tostring(p4)}"`)
		
		return `https://{Entry}.{HttpClientBaseDomain.get()}{p11}`
	end,
	sduiRequestUrl = function(p10): string
		-- upvalues: config (copy), HttpClientBaseDomain (copy)
		local Base = p10.base
		assert(Base ~= nil, `SDUI request {p10.name} has no service base`)
		local Path = p10.path
		local Entry = if Base == nil then nil else config[Base]
		assert(Entry, `unknown request base "{tostring(Base)}"`)
		
		return `https://{Entry}.{HttpClientBaseDomain.get()}{Path}`
	end,
	urlEncode = urlEncode,
	buildFetchOptions = buildFetchOptions,
	sendRequest = function(p10, p11, p12, Host)
		-- upvalues: buildFetchOptions (copy)
		local v4 = require(script.Parent.createHttpClient)({ host = Host })
		local FetchResult = v4.fetch((buildFetchOptions(p10, p11, p12)))
		
		return v4.asPromise(FetchResult), FetchResult
	end,
	firstRequest = function(p10, Tbl)
		local Pagination = p10.pagination
		
		if Pagination == nil or Pagination.token.loadedCount ~= true then
			return Tbl
		end
		local Copy = table.clone(Tbl)
		
		if Copy[Pagination.requestField] == nil then
			Copy[Pagination.requestField] = ""
		end
		return Copy
	end,
	nextRequest = function(p10, p11, p12, Callback, p13)
		local Pagination = p10.pagination
		
		if Pagination == nil then
			return nil
		end
		local Token = Pagination.token
		local Path: string = Token.path
		local v4 = nil
		
		if Token.loadedCount == true then
			local v5 = p12
			local v6 = nil
			
			for i in string.gmatch(Token.totalPath, "[^%.]+") do
				if typeof(v5) == "table" then
					v5 = v5[i]
					continue
				else
					v6 = nil
				end
				if p13 ~= nil and typeof(v6) == "number" and p13 < v6 then
					v4 = tostring(p13)
				end
			end
			v6 = v5
		elseif Callback then
			v4 = Callback(p12, Token)
		elseif Path ~= nil then
			local v7 = p12
			
			for i1 in string.gmatch(Path, "[^%.]+") do
				if typeof(v7) == "table" then
					v7 = v7[i1]
					continue
				else
					local v8 = nil
				end
				v4 = if typeof(v8) == "string" and v8 ~= "" then v8 else nil
			end
			local v8 = v7
		end
		if v4 == nil then
			return nil
		else
			local Copy = table.clone(p11 or {})
			Copy[Pagination.requestField] = v4
			
			return Copy
		end
	end
})