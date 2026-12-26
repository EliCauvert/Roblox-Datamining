-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Signal = require(script:FindFirstAncestor("AmpUpsell").Parent.AppCommonLib).Signal
local _ = require(script.Parent.Types)
local NewSignal = Signal.new()

return {
	requestOpen = function(Params)
		-- upvalues: NewSignal (copy)
		local Data = { handled = false, params = Params }
		NewSignal:fire(Data)
		
		return Data.handled
	end,
	subscribe = function(Callback)
		-- upvalues: NewSignal (copy)
		return NewSignal:connect(function(p1)
			-- upvalues: Callback (copy)
			if not p1.handled then
				p1.handled = true
				Callback(p1.params)
			end
		end)
	end
}