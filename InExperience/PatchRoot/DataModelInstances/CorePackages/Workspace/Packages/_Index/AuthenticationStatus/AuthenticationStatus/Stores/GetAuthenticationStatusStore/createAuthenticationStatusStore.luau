-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AuthenticationStatus").Parent
local SignalsModule = require(Parent.Signals)
local Unknown = require(Parent.RobloxAppEnums).LoginStatus.UNKNOWN

return function()
	-- upvalues: SignalsModule (copy), Unknown (copy)
	local Signal, Signal2 = SignalsModule.createSignal(Unknown)
	
	return {
		getStatus = Signal,
		setAuthenticationStatus = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(p1)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Unknown (upval)
			Signal2(Unknown)
		end
	}
end