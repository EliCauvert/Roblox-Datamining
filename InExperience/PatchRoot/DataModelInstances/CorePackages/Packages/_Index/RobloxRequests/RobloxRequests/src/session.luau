-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent.Parent
local _ = Parent.lib
local Src = Parent.src
local RequestModule = require(Src.request)
local CookiesModule = require(Src.cookies)
local RatelimitModule = require(Src.ratelimit)
local UtilModule = require(Src.util)

local function randomString(A): string
	local Text = ""
	
	for _ = 1, A do
		Text ..= string.char(math.random(97, 122))
	end
	return Text
end

local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy), CookiesModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.headers = {}
	Meta.cookies = CookiesModule.new()
	Meta.base_url = p1 or ""
	Meta._ratelimit = nil
	Meta.ignore_ratelimit = false
	Meta.before_request = nil
	Meta.after_request = nil
	Meta.no_stats = false
	Meta.log = true
	
	return Meta
end

function Module:set_ratelimit(p1, p2)
	-- upvalues: RatelimitModule (copy), randomString (copy)
	if not p1 then
		self:disable_ratelimit()
	end
	local p3 = p2 or 60
	
	if self._ratelimit then
		RatelimitModule.ratelimit[self._ratelimit.id] = nil
	end
	self._ratelimit = RatelimitModule.get("http.session-" .. randomString(12), p1, p3)
end

function Module:disable_ratelimit()
	-- upvalues: RatelimitModule (copy)
	if self._ratelimit then
		RatelimitModule.ratelimit[self._ratelimit.id] = nil
		self._ratelimit = nil
	end
end

function Module:set_headers(Headers)
	for i, Header in pairs(Headers) do
		self.headers[i] = Header
	end
	return self
end

function Module:Request(p1, Text: string, p2)
	-- upvalues: RequestModule (copy)
	local p3 = p2 or {}
	
	if Text:sub(1, 7) ~= "http://" and Text:sub(1, 8) ~= "https://" then
		Text = self.base_url .. Text
	end
	local NewRequest = RequestModule.new(p1, Text, {
		headers = self.headers,
		query = p3.query,
		data = p3.data,
		log = if p3.log == nil then self.log else p3.log,
		cookies = p3.cookies or self.cookies,
		ignore_ratelimit = p3.ignore_ratelimit or self.ignore_ratelimit,
		no_stats = self.no_stats or false
	})
	
	if self._ratelimit then
		table.insert(NewRequest._ratelimits, self._ratelimit)
	end
	NewRequest:set_headers(p3.headers or {})
	
	function NewRequest._callback(p4)
		-- upvalues: self (copy)
		for _, Cooky in ipairs(p4.cookies.cookies) do
			table.insert(self.cookies.cookies, Cooky)
		end
	end
	
	return NewRequest
end

function Module:request(p4, p5, p6)
	return self:Request(p4, p5, p6 or {}):send()
end

Module.send = UtilModule.deprecate(Module.request, "0.5", "Session:send")

function Module:promise_request(p4, p5, p6)
	return self:Request(p4, p5, p6 or {}):send(true)
end

Module.promise_send = UtilModule.deprecate(Module.promise_request, "0.5", "Session:promise_send")

for _, Text in pairs({
	"GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "PATCH"
}) do
	Module[Text:lower()] = function(p4, p5, p6)
		-- upvalues: Text (copy)
		return p4:send(Text, p5, p6)
	end
	
	Module["promise_" .. Text:lower()] = function(p4, p5, p6)
		-- upvalues: Text (copy)
		return p4:promise_send(Text, p5, p6)
	end
end
return Module