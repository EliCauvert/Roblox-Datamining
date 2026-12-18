local Count = 0
local Tbl = {}

local function _()
	-- upvalues: Tbl (copy)
	for i in table.clone(Tbl) do
		i()
	end
end

return {
	claim = function()
		-- upvalues: Count (ref), Tbl (copy)
		Count += 1
		
		for i in table.clone(Tbl) do
			i()
		end
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), Count (upval), Tbl (upval)
			if Flag then return end
			Flag = true
			Count -= 1
			
			for i in table.clone(Tbl) do
				i()
			end
		end
	end,
	isClaimed = function(): boolean
		-- upvalues: Count (ref)
		return Count > 0
	end,
	subscribe = function(Key)
		-- upvalues: Tbl (copy)
		Tbl[Key] = true
		
		return function()
			-- upvalues: Tbl (upval), Key (copy)
			Tbl[Key] = nil
		end
	end
}