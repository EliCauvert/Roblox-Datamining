-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local Signal, Signal2 = require(script.Parent.Parent.Parent.Signals).createSignal("")

return {
	Get = function(_)
		-- upvalues: Signal (copy), HttpService (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if SignalResult == "" then
			SignalResult = HttpService:GenerateGUID(false)
			Signal2(SignalResult)
		end
		return SignalResult
	end,
	Refresh = function(_)
		-- upvalues: HttpService (copy), Signal2 (copy)
		local Guid = HttpService:GenerateGUID(false)
		Signal2(Guid)
		
		return Guid
	end,
	GetSignal = function(_)
		-- upvalues: Signal (copy)
		return Signal
	end
}