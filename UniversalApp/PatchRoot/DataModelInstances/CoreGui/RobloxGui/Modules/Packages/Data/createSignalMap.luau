local SignalsModule = require(script:FindFirstAncestor("Data").Parent.Signals)

return function(Tbl)
	-- upvalues: SignalsModule (copy)
	local Copy = table.clone(Tbl)
	local Count = 0
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	local function _()
		-- upvalues: Count (ref), Signal2 (copy)
		Count += 1
		Signal2(Count)
	end
	
	return table.freeze({
		get = function(p1)
			-- upvalues: Signal (copy), Copy (copy)
			Signal(p1)
			
			return Copy
		end,
		version = Signal,
		set = function(Key, p1)
			-- upvalues: Copy (copy), Count (ref), Signal2 (copy)
			if Copy[Key] ~= p1 then
				Copy[Key] = p1
				Count += 1
				Signal2(Count)
			end
		end,
		update = function(Callback: (any) -> ())
			-- upvalues: Copy (copy), Count (ref), Signal2 (copy)
			Callback(Copy)
			Count += 1
			Signal2(Count)
		end,
		clear = function()
			-- upvalues: Copy (copy), Count (ref), Signal2 (copy)
			if next(Copy) ~= nil then
				table.clear(Copy)
				Count += 1
				Signal2(Count)
			end
		end
	})
end