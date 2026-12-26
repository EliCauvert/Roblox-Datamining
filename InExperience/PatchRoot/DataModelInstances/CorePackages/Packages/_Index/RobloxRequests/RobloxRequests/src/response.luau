-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent
local Lib = Parent.lib
local Src = Parent.src
local NocasetableModule = require(Lib.nocasetable)
local HtmlModule = require(Lib.html)
local JsonModule = require(Src.json)
local CookiesModule = require(Src.cookies)
local List = { "text/html", "application/xhtml+xml" }
local Module = {}
Module.__index = Module

function Module.new(Request, p1, Response_time)
	-- upvalues: Module (copy), NocasetableModule (copy), CookiesModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.request = Request
	Meta.response_time = Response_time
	Meta.timestamp = Meta.request.timestamp
	Meta.url = Request.url
	Meta.method = Request.method
	Meta.code = p1.StatusCode
	Meta.status_code = p1.StatusCode
	Meta.success = p1.Success
	Meta.ok = Meta.status_code >= 200 and Meta.status_code < 300
	Meta.message = p1.StatusMessage
	Meta.headers = NocasetableModule(p1.Headers)
	Meta.content = p1.Body
	Meta.text = p1.Body
	Meta.headers["content-type"] = Meta.headers["content-type"] or "text/plain"
	Meta.from_cache = false
	local v1 = Meta.headers["content-type"]:split(";")
	Meta.content_type = v1[1]:lower()
	Meta.encoding = v1[2] and v1[2]:split("=")[2] or ""
	Meta.content_length = #Meta.text
	Meta.cookies = CookiesModule.new()
	
	if Meta.headers["set-cookie"] then
		Meta.cookies:SetCookie(Meta.headers["set-cookie"])
	end
	return Meta
end

function Module:expand() end

function Module:__tostring()
	return self.text
end

function Module:json()
	-- upvalues: JsonModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: JsonModule (upval), self (copy)
		return JsonModule.dec(self.text)
	end)
	
	if not Success then
		error(("[http] Failed to convert response content to JSON:\n%s"):format(self.text))
	end
	return Result
end

function Module:html(p1)
	-- upvalues: List (copy), HtmlModule (copy)
	if p1 or table.find(List, self.content_type) then
		return HtmlModule.parse(self.text, 100000, (tostring(self.url)))
	else
		error("[http] Response is not specified as HTML.")
	end
end

function Module:xml(p1)
	-- upvalues: HtmlModule (copy)
	if p1 or self.content_type:find("+xml") or self.content_type:find("/xml") then
		return HtmlModule.parse(self.text, 100000)
	else
		error("[http] Response is not specified as XML.")
	end
end

return Module