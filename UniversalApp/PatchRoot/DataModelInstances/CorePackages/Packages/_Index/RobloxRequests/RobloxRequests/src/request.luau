-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script.Parent.Parent
local Lib = Parent.lib
local Src = Parent.src
local Parent1 = Parent.Parent
local HttpService = game:GetService("HttpService")
local UrlModule = require(Lib.url)
local PromiseModule = require(Parent1.Promise)
local JsonModule = require(Src.json)
local ResponseModule = require(Src.response)
local CookiesModule = require(Src.cookies)
local RatelimitModule = require(Src.ratelimit)
local UtilModule = require(Src.util)
local CacheModule = require(Src.cache)
local Module = {}
Module.__index = Module

function Module.new(Text: string, Input_url, Elapsed)
	-- upvalues: Module (copy), UrlModule (copy), RatelimitModule (copy), CookiesModule (copy)
	local Meta = setmetatable({}, Module)
	local Elapsed1 = Elapsed or {}
	local ParseResult = UrlModule.parse(Input_url)
	local Headers = Elapsed1.headers or {}
	Meta.method = Text:upper()
	Meta.url = ParseResult
	Meta.input_url = Input_url
	Meta.headers = Headers
	Meta.query = {}
	Meta.data = nil
	Meta._ratelimits = { RatelimitModule.get("http", 250, 30) }
	Meta.ignore_ratelimit = Elapsed1.ignore_ratelimit or false
	
	if Elapsed1.data then
		Meta:set_data(Elapsed1.data)
	end
	Meta:set_query(Elapsed1.query or {})
	local Cookies = Elapsed1.cookies or {}
	
	if not Cookies.__cookiejar then
		local NewCookies = CookiesModule.new()
		
		if Cookies then
			for i, Cooky in pairs(Cookies) do
				NewCookies:insert(i, Cooky)
			end
		end
		Cookies = NewCookies
	end
	Meta.cookies = Cookies
	Meta.headers.Cookie = Cookies:string(Input_url)
	Meta._callback = nil
	Meta._log = Elapsed1.log == nil or Elapsed1.log
	
	return Meta
end

function Module:set_headers(List)
	for i, Value in pairs(List) do
		self.headers[i] = Value
	end
	return self
end

Module.update_headers = UtilModule.deprecate(Module.set_headers, "0.5", "update_headers")

function Module:set_query(Query)
	for i, Value in pairs(Query) do
		self.query[i] = Value
	end
	self.url:setQuery(self.query)
	
	return self
end

Module.update_query = UtilModule.deprecate(Module.set_headers, "0.5", "update_query")

function Module:set_data(EncResult)
	-- upvalues: JsonModule (copy)
	if type(EncResult) == "table" then
		if EncResult.__FormData then
			self.headers["Content-Type"] = EncResult.content_type
			EncResult = EncResult:build()
		else
			EncResult = JsonModule.enc(EncResult)
			self.headers["Content-Type"] = "application/json"
		end
	end
	self.data = EncResult
	
	return self
end

function Module._ratelimit(p1): boolean
	for _, Ratelimit in ipairs(p1._ratelimits) do
		if not Ratelimit:request() then
			return false
		end
	end
	return true
end

function Module:_send()
	-- upvalues: CacheModule (copy), ResponseModule (copy), HttpService (copy)
	local Data = {
		Url = self.url:build(),
		Method = self.method,
		Headers = self.headers
	}
	
	if self.data ~= nil then
		Data.Body = self.data
	end
	local Segment = Data.Url:sub(-1, -1) == "/" and Data.Url:sub(1, -2) or Data.Url
	local RequestName: string = ("Request_%s_%s_%s"):format(self.method, Segment, Data.Body or "")
	
	if self.method:upper() == "GET" and CacheModule.is_cached(Data.Url, RequestName) then
		local CurrentTime = tick()
		local Cached, Cached2 = CacheModule.get_cached(Data.Url, RequestName)
		
		if CurrentTime - Cached.timestamp <= CacheModule.get_expire(Data.Url) then
			local NewResponse = ResponseModule.new(self, Cached, tick() - CurrentTime)
			NewResponse.from_cache = true
			print("[http]", Cached2:upper(), "CACHE |", NewResponse.method, NewResponse.url)
			
			return NewResponse
		end
	end
	local Count = 0
	local Flag = false
	local NewResult = nil
	local Input_url = nil
	while Count < 5 do
		if not self.ignore_ratelimit and not self:_ratelimit() then
			warn("[http] Rate limit exceeded. Retrying in 5 seconds")
			Count += 1
			wait(5)
			continue
		end
		local CurrentTime = tick()
		Input_url = HttpService:RequestAsync(Data)
		NewResult = ResponseModule.new(self, Input_url, tick() - CurrentTime)
		self.timestamp = CurrentTime
		Flag = true
		break
	end
	if not Flag then
		error("[http] Rate limit still exceeded after 5 attempts")
	end
	if self._log then
		print("[http]", NewResult.code, NewResult.message, "|", NewResult.method, NewResult.url, "(", tostring(math.floor(self._ratelimits[#self._ratelimits]:consumption() * 1000) * 0.1) .. "%", "ratelimit )")
	end
	if self._callback then
		self._callback(NewResult)
	end
	if self.method:upper() == "GET" and NewResult.ok and CacheModule.should_cache(Data.Url) then
		CacheModule.update_cache(Data.Url, RequestName, Input_url)
	end
	return NewResult
end

function Module:send(p2)
	-- upvalues: PromiseModule (copy)
	if p2 then
		return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
			-- upvalues: self (copy)
			local Success, Result = pcall(self._send, self)
			
			if Success and Result.ok then
				Callback(Result)
				
				return
			end
			if Success then
				Callback1({ request_sent = true, response = Result })
			else
				Callback1({ request_sent = false, error = Result })
			end
		end)
	else
		return self:_send()
	end
end

function Module:promise()
	return self:send(true)
end

return Module