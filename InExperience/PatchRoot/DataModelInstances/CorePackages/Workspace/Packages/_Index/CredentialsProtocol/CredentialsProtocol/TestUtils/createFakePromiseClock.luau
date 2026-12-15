local PromiseModule = require(script:FindFirstAncestor("CredentialsProtocol").Parent.Promise)

return function()
	-- upvalues: PromiseModule (copy)
	local Total = 0
	local Tbl = {}
	local config = {
		Connect = function(_, Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = true
			
			return {
				Disconnect = function()
					-- upvalues: Tbl (upval), Key (copy)
					Tbl[Key] = nil
				end
			}
		end
	}
	local GetTime = PromiseModule._getTime
	local TimeEvent = PromiseModule._timeEvent
	
	return {
		install = function()
			-- upvalues: PromiseModule (upval), Total (ref), config (copy)
			function PromiseModule._getTime()
				-- upvalues: Total (upval)
				return Total
			end
			
			PromiseModule._timeEvent = config
		end,
		restore = function()
			-- upvalues: PromiseModule (upval), GetTime (copy), TimeEvent (copy)
			PromiseModule._getTime = GetTime
			PromiseModule._timeEvent = TimeEvent
		end,
		advance = function(Amount)
			-- upvalues: Total (ref), Tbl (copy)
			Total += Amount
			
			for i in table.clone(Tbl) do
				i()
			end
		end
	}
end