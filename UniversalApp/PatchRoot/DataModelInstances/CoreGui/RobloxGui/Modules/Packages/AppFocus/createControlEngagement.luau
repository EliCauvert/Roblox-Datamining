local _ = script:FindFirstAncestor("AppFocus").Parent

return function(p1, Callback)
	local v1 = nil
	local Count = 0
	local Flag = false
	local NavigateBack = p1.onActionReleased("NavigateBack", function()
		-- upvalues: Flag (ref)
		if Flag then
			Flag = false
		end
	end)
	
	return table.freeze({
		engage = function(p2)
			-- upvalues: Count (ref), v1 (ref), Flag (ref), p1 (copy)
			Count += 1
			local Count1: number = Count
			v1 = p2
			Flag = false
			
			return function()
				-- upvalues: Count1 (copy), Count (upval), v1 (upval), Flag (upval), p1 (upval)
				if Count1 == Count then
					v1 = nil
					Flag = p1.isActionHeld("NavigateBack")
				end
			end
		end,
		takeBack = function(): boolean
			-- upvalues: v1 (ref), Count (ref), Flag (ref), Callback (copy)
			local v2 = v1
			
			if v2 == nil then
				return false
			else
				Count += 1
				v1 = nil
				Flag = false
				Callback(v2)
				
				return true
			end
		end,
		getBlocksBack = function()
			-- upvalues: v1 (ref), Flag (ref)
			return v1 ~= nil or Flag
		end,
		destroy = function()
			-- upvalues: NavigateBack (copy), Count (ref), v1 (ref), Flag (ref)
			NavigateBack()
			Count += 1
			v1 = nil
			Flag = false
		end
	})
end