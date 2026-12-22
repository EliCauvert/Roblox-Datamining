local Parent = script:FindFirstAncestor("Adaptivity").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), HostFlagsModule (copy)
	return function(Callback1, Callback)
		-- upvalues: SignalsModule (upval), p1 (copy), HostFlagsModule (upval)
		return SignalsModule.createComputed(function(p2): number
			-- upvalues: Callback (copy), Callback1 (copy), p1 (upval), HostFlagsModule (upval)
			local CallbackResult = Callback(p2)
			local X: number = Callback1(p2).X
			
			return if p1 and X ~= 0 and (HostFlagsModule().FFlagLuaAppEnableWindowsHandheldScale and CallbackResult == Enum.DisplaySize.Small and X > 960) then X / 960 else 1
		end)
	end
end