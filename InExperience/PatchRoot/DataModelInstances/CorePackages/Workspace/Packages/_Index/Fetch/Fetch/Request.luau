-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local InstanceofFunction = require(script.Parent.Parent.LuauPolyfill).instanceof
local Headers = require(script.Parent.Headers).Headers
local Body = require(script.Parent.Body).Body
local AbortSignal = require(script.Parent.AbortSignal).AbortSignal
local Meta = setmetatable({}, { __index = Body })
Meta.__index = Meta

function Meta.new(Body1, p1)
	-- upvalues: InstanceofFunction (copy), Meta (copy), Body (copy), Headers (copy), AbortSignal (copy)
	local p2 = p1 or {}
	local Url = nil
	local v1 = nil
	
	if type(Body1) == "string" then
		Url = Body1
		v1 = {}
	elseif InstanceofFunction(Body1, Meta) then
		Url = Body1.url
		v1 = Body1
	else
		error("The first argument of Request.new() must be a string or Request object")
	end
	local Body2 = if p2.body or not InstanceofFunction(Body1, Meta) then nil else Body1.body
	local Meta1 = setmetatable(Body.new(p2.body or Body2), Meta)
	Meta1.method = p2.method or (v1.method or "GET")
	
	if (p2.body or Body2) and (Meta1.method == "GET" or Meta1.method == "HEAD") then
		error(string.format("'body' should not be provided as an option for request method %s", Meta1.method))
	end
	Meta1.url = Url
	local Headers1 = v1.headers or Headers.new()
	Meta1.headers = if p2.headers then Headers.new(p2.headers) else Headers1
	Meta1.cache = p2.cache or (v1.cache or Enum.HttpCachePolicy.None)
	Meta1.signal = p2.signal or (v1.signal or AbortSignal.abort("Request Cancelled"))
	Meta1.destination = "document"
	Meta1.referrer = "client"
	Meta1.referrerPolicy = "no-referrer"
	Meta1.mode = p2.mode or "cors"
	Meta1.credentials = p2.credentials or (v1.credentials or "omit")
	Meta1.redirect = p2.redirect or (v1.redirect or "error")
	Meta1.integrity = p2.integrity or (v1.integrity or "")
	Meta1.keepalive = p2.keepalive or (v1.keepalive or false)
	Meta1.isReloadNavigation = false
	Meta1.isHistoryNavigation = false
	Meta1.duplex = p2.duplex or (v1.duplex or "half")
	
	return Meta1
end

function Meta.clone(p1)
	-- upvalues: Meta (copy)
	return Meta.new(p1)
end

return { Request = Meta }