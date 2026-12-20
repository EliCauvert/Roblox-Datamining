return function(Callback)
	local Count = 0
	
	return table.freeze({
		begin = function()
			-- upvalues: Count (ref), Callback (copy)
			Count += 1
			Callback(true)
			local Flag = false
			
			return function()
				-- upvalues: Flag (ref), Count (upval), Callback (upval)
				if not Flag then
					Flag = true
					Count -= 1
					Callback(Count > 0)
					
					return
				end
			end
		end
	})
end