-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)

return function(Callback, Callback1)
	-- upvalues: ReactModule (copy), SignalsModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Callback (copy), Callback1 (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Callback (upval), Callback1 (upval)
			local T = {}
			
			for _, Value in Callback(p1) do
				T[if Callback1 then Callback1(Value) else Value.messageId] = Value
			end
			return T
		end)
	end, { Callback, Callback1 })
end