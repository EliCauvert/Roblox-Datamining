local SignalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Signals)
local DefaultEventMapModule = require(script.Parent.Parent.defaultEventMap)

return function(p1)
	-- upvalues: SignalsModule (copy), DefaultEventMapModule (copy)
	local List = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Count = 0
	
	return {
		list = List,
		getVersion = Signal,
		open = function(Options, Callback: (any) -> ())
			-- upvalues: Count (ref), p1 (copy), DefaultEventMapModule (upval), List (copy), Signal2 (copy)
			Count += 1
			local config = {
				origin = nil,
				isOriginTaken = false,
				isClosed = false,
				isRefocusPending = false,
				backHandler = nil,
				backHandle = nil,
				options = Options,
				order = Count,
				stopBack = function() end
			}
			p1:registerEventMap(Options.root, DefaultEventMapModule)
			Callback(config)
			table.insert(List, config)
			Signal2(Count)
			
			return config
		end,
		raise = function(p2)
			-- upvalues: Count (ref), Signal2 (copy)
			Count += 1
			p2.order = Count
			Signal2(Count)
		end,
		remove = function(Value)
			-- upvalues: List (copy), p1 (copy), DefaultEventMapModule (upval)
			Value.isClosed = true
			table.remove(List, (table.find(List, Value)))
			Value.stopBack()
			p1:deregisterEventMap(Value.options.root, DefaultEventMapModule)
		end,
		bump = function()
			-- upvalues: Count (ref), Signal2 (copy)
			Count += 1
			Signal2(Count)
		end,
		destroy = function()
			-- upvalues: List (copy)
			for _, value in List do
				value.isClosed = true
				value.stopBack()
			end
			table.clear(List)
		end
	}
end