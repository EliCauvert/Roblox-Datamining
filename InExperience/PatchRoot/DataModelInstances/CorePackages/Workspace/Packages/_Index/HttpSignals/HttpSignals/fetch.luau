-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CreateSignalFunction = require(script.Parent.Parent.Signals).createSignal
local _ = require(script.Parent.types)
local HttpService = game:GetService("HttpService")

return function(Options)
	-- upvalues: CreateSignalFunction (copy), HttpService (copy)
	local Signal, Signal2 = CreateSignalFunction(function()
		return { status = "pending" }
	end)
	local RequestInternalResult = HttpService:RequestInternal(Options)
	RequestInternalResult:Start(function(p1, Data)
		-- upvalues: Signal2 (copy)
		if p1 then
			Signal2({ status = "success", data = Data })
		else
			Signal2({ status = "error", error = Data })
		end
	end)
	
	return Signal, function()
		-- upvalues: RequestInternalResult (copy)
		RequestInternalResult:Cancel()
	end
end