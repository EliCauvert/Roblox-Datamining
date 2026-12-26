-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PromiseModule = require(script:FindFirstAncestor("CredentialsProtocol").Parent.Promise)

return function()
	-- upvalues: PromiseModule (copy)
	local Total = 0
	local Tbl = {}
	local Methods = {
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
			-- upvalues: PromiseModule (upval), Total (ref), Methods (copy)
			function PromiseModule._getTime()
				-- upvalues: Total (upval)
				return Total
			end
			
			PromiseModule._timeEvent = Methods
		end,
		restore = function()
			-- upvalues: PromiseModule (upval), GetTime (copy), TimeEvent (copy)
			PromiseModule._getTime = GetTime
			PromiseModule._timeEvent = TimeEvent
		end,
		advance = function(p1)
			-- upvalues: Total (ref), Tbl (copy)
			Total += p1
			
			for i in table.clone(Tbl) do
				i()
			end
		end
	}
end