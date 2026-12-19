local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local t = {}
	local t1 = {}
	
	local function _(p1)
		-- upvalues: t1 (copy), t (copy)
		local Entry = t1[p1]
		
		if Entry ~= nil then
			Entry.set(t[p1] ~= nil)
		end
	end
	
	return {
		mount = function(Key)
			-- upvalues: t (copy), t1 (copy)
			t[Key] = (t[Key] or 0) + 1
			
			if t[Key] == 1 then
				local Entry = t1[Key]
				
				if Entry ~= nil then
					Entry.set(t[Key] ~= nil)
				end
			end
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), t (upval), Key (copy), t1 (upval)
				if Flag then return end
				Flag = true
				local EntryDelta = t[Key] - 1
				t[Key] = if EntryDelta > 0 then EntryDelta else nil
				
				if EntryDelta <= 0 then
					local Entry = t1[Key]
					
					if Entry ~= nil then
						Entry.set(t[Key] ~= nil)
					end
				end
			end
		end,
		attached = function(Key, p1)
			-- upvalues: t1 (copy), SignalsModule (upval), t (copy)
			local Entry = t1[Key]
			
			if Entry == nil then
				local Signal, Signal2 = SignalsModule.createSignal(t[Key] ~= nil)
				Entry = { get = Signal, set = Signal2 }
				t1[Key] = Entry
			end
			return Entry.get(p1)
		end
	}
end