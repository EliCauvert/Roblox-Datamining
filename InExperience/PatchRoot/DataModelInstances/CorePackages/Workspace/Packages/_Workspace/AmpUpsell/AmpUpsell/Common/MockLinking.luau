-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local PromiseModule = require(script:FindFirstAncestor("AmpUpsell").Parent.Promise)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:registerURL(_) end

function Module:detectURL(_) end

function Module:isInternalDlicEnabled(): boolean
	return false
end

function Module:createInternalDlic(_, _): string
	return "mock-deeplink-id"
end

function Module:detectDeeplinkIntent(_) end

function Module:listenForLuaURLs(_) end

function Module:stopListeningForLuaURLs() end

function Module:openURL(LastOpenedURL)
	-- upvalues: PromiseModule (copy)
	self.lastOpenedURL = LastOpenedURL
	
	return PromiseModule.resolve(true)
end

function Module:isURLRegistered(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve(true)
end

return Module