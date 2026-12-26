-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PromiseModule = require(script:FindFirstAncestor("AppChat").Parent.Promise)
local Module = {}
Module.__index = Module

function Module:onBeforeSendingMessage(_) end

function Module:sendMessage(_)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.reject("Not implemented")
end

function Module:onSuccess(_, p1)
	return p1
end

function Module:onFailure(_, p1)
	return p1
end

return Module