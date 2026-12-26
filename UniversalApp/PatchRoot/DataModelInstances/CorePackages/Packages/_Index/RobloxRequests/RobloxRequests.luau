-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Src = script.src
local HtmlModule = require(script.lib.html)
local RequestModule = require(Src.request)
local SessionModule = require(Src.session)
local FormModule = require(Src.form)
local RatelimitModule = require(Src.ratelimit)
local UtilModule = require(Src.util)
local FetchModule = require(Src.fetch)
local Module = {
	VERSION = "0.5.4",
	Request = RequestModule.new,
	Session = SessionModule.new,
	FormData = FormModule.FormData.new,
	File = FormModule.File.new,
	cache = require(Src.cache),
	request = function(p1, p2, p3)
		-- upvalues: RequestModule (copy)
		return RequestModule.new(p1, p2, p3 or {}):send()
	end
}
Module.send = UtilModule.deprecate(Module.request, "0.5", "http.send")

function Module.promise_request(p1, p2, p3)
	-- upvalues: RequestModule (copy)
	return RequestModule.new(p1, p2, p3 or {}):send(true)
end

Module.promise_send = UtilModule.deprecate(Module.promise_request, "0.5", "http.promise_send")
Module.fetch = FetchModule(Module.promise_request)

for _, Text in pairs({
	"GET", "POST", "HEAD", "OPTIONS", "PUT", "DELETE", "PATCH"
}) do
	Module[Text:lower()] = function(p1, p2)
		-- upvalues: Module (copy), Text (copy)
		return Module.request(Text, p1, p2)
	end
	
	Module["promise_" .. Text:lower()] = function(p1, p2)
		-- upvalues: Module (copy), Text (copy)
		return Module.promise_request(Text, p1, p2)
	end
end
function Module.set_ratelimit(p1, p2)
	-- upvalues: RatelimitModule (copy)
	local Http = RatelimitModule.get("http", p1, p2)
	print("[http] RateLimiter settings changed: ", Http.rate, "reqs /", Http.window_size, "secs")
end

function Module.parse_html(p1, p2)
	-- upvalues: HtmlModule (copy)
	return HtmlModule.parse(p1, 100000, p2)
end

Module.parse_xml = Module.parse_html

return Module