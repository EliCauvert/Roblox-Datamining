local CallGuardedModule = require(script:FindFirstAncestor("Pulse").Parent.Host.callGuarded)
local PulseErrorsModule = require(script.Parent.Generated.PulseErrors)

local function reportListenerError(p1, p2)
	-- upvalues: PulseErrorsModule (copy)
	PulseErrorsModule.report("listener", p1, p2)
end

return function()
	-- upvalues: CallGuardedModule (copy), reportListenerError (copy)
	local List = {}
	local Count = 0
	local Flag = false
	
	local function compact()
		-- upvalues: List (copy), Flag (ref)
		local Count = 0
		local CountList = #List
		
		for i = 1, CountList do
			local Entry = List[i]
			
			if Entry.isActive then
				Count += 1
				List[Count] = Entry
			end
		end
		for _ = Count + 1, CountList do
			table.remove(List)
		end
		Flag = false
	end
	
	return table.freeze({
		pulse = table.freeze({
			subscribe = function(Listener)
				-- upvalues: List (copy), Flag (ref), Count (ref), compact (copy)
				local config = { isActive = true, listener = Listener }
				table.insert(List, config)
				
				return function()
					-- upvalues: config (copy), Flag (upval), Count (upval), compact (upval)
					if not config.isActive then return end
					config.isActive = false
					Flag = true
					
					if Count == 0 then
						compact()
					end
				end
			end
		}),
		emit = function()
			-- upvalues: Count (ref), List (copy), CallGuardedModule (upval), reportListenerError (upval), Flag (ref), compact (copy)
			Count += 1
			
			for i = 1, #List do
				local Entry = List[i]
				
				if Entry.isActive then
					CallGuardedModule(reportListenerError, "Pulse.listener", Entry.listener)
				end
			end
			Count -= 1
			
			if Count == 0 and Flag then
				compact()
			end
		end
	})
end