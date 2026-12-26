-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.Parent.Parent.LuauPolyfill)
local Headers = require(script.Parent.Headers).Headers
local Body = require(script.Parent.Body).Body
local Meta = setmetatable({}, { __index = Body })
Meta.__index = Meta

function Meta.new(Body1, p1)
	-- upvalues: Body (copy), Meta (copy), Headers (copy)
	local p2 = p1 or {}
	local Meta1 = setmetatable(Body.new(Body1), Meta)
	Meta1.status = p2.status or 200
	Meta1.statusText = p2.statusText or ""
	Meta1.headers = Headers.new(p2.headers or {})
	Meta1.headers.guard = "response"
	Meta1.type = "text"
	Meta1.url = ""
	Meta1.redirected = false
	Meta1.ok = Meta1.status >= 200 and Meta1.status < 300
	
	return Meta1
end

function Meta.error()
	-- upvalues: Meta (copy)
	local NewMeta = Meta.new(nil, { status = 0 })
	NewMeta.type = "error"
	
	return NewMeta
end

function Meta:redirect(_)
	error("Response.redirect not implemented")
end

function Meta:STATIC_json(_)
	error("Response.json static method not implemented")
end

function Meta:clone()
	-- upvalues: Meta (copy)
	return Meta.new(self.body, {
		status = self.status,
		statusText = self.statusText,
		headers = self.headers.headerList
	})
end

return { Response = Meta }