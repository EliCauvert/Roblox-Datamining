local Parent = script:FindFirstAncestor("PageRuntime").Parent
local SignalsModule = require(Parent.Signals)
local DumpViewModelTreeModule = require(script.Parent.dumpViewModelTree)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")

return function(Callback)
	-- upvalues: SignalsModule (copy), DumpViewModelTreeModule (copy), PageRuntime (copy)
	local v1 = false
	
	return SignalsModule.createEffect(function(p1)
		-- upvalues: Callback (copy), v1 (ref), DumpViewModelTreeModule (upval), PageRuntime (upval)
		local CallbackResult = Callback(p1)
		
		if CallbackResult and not v1 then
			task.defer(function()
				-- upvalues: DumpViewModelTreeModule (upval), PageRuntime (upval)
				local Success, Result = pcall(function()
					-- upvalues: DumpViewModelTreeModule (upval)
					return DumpViewModelTreeModule({ values = true })
				end)
				
				if Success then
					print(Result)
					
					return
				else
					PageRuntime.warning(`dumpViewModelTree failed: {tostring(Result)}`)
				end
			end)
		end
		v1 = CallbackResult
	end)
end