local RunService = game:GetService("RunService")
local _ = script:FindFirstAncestor("HostDev").Parent.Parent

return function(p1)
	-- upvalues: RunService (copy)
	local Count = 0
	local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
	local List = {}
	
	local function fireDue()
		-- upvalues: List (copy), Count (ref)
		local List1 = {}
		
		for Index, Timer in List do
			List1[Index] = { timer = Timer, index = Index }
		end
		table.sort(List1, function(A, B): boolean
			return if A.timer.at == B.timer.at then A.index < B.index else A.timer.at < B.timer.at
		end)
		
		for _, value in List1 do
			local Timer1 = value.timer
			
			if not Timer1.cancelled and Timer1.at <= Count + 0.000000001 then
				Timer1.cancelled = true
				Timer1.callback()
			end
		end
		for i = #List, 1, -1 do
			if List[i].cancelled then
				table.remove(List, i)
			end
		end
	end
	
	local Connection = (p1 or RunService.Heartbeat):Connect(function()
		-- upvalues: Count (ref), fireDue (copy)
		Count += 0.016666666666666666
		fireDue()
	end)
	
	return {
		now = function()
			-- upvalues: Count (ref)
			return Count
		end,
		delay = function(p2, Callback)
			-- upvalues: Count (ref), List (copy)
			local config = { cancelled = false, at = Count + p2, callback = Callback }
			table.insert(List, config)
			
			return function()
				-- upvalues: config (copy)
				config.cancelled = true
			end
		end,
		wallTimeMillis = function(): number
			-- upvalues: UnixTimestampMillis (copy), Count (ref)
			return UnixTimestampMillis + Count * 1000
		end,
		advance = function(Amount)
			-- upvalues: Count (ref), fireDue (copy)
			Count += Amount
			fireDue()
		end,
		stop = function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end,
		pending = function(): number
			-- upvalues: List (copy)
			local Count = 0
			
			for _, value in List do
				if not value.cancelled then
					Count += 1
				end
			end
			return Count
		end
	}
end