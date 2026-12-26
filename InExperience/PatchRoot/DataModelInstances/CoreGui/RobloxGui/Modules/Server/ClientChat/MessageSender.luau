-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = script.Parent
local Module = {}
Module.__index = Module

function Module.SendMessage(p1, p2, p3)
	p1.SayMessageRequest:FireServer(p2, p3)
end

function Module.RegisterSayMessageFunction(p1, SayMessageRequest)
	p1.SayMessageRequest = SayMessageRequest
end

return ({
	new = function()
		-- upvalues: Module (copy)
		local Meta = setmetatable({}, Module)
		Meta.SayMessageRequest = nil
		
		return Meta
	end
}).new()