local SelectionModule = require(script:FindFirstAncestor("AppFocus").Parent.AppFocus.Selection)

return function(p1, p2, Callback, Callback1)
	-- upvalues: SelectionModule (copy)
	local CoreGui = game:GetService("CoreGui")
	local Flag = #p2 == 0
	local DelayResult = nil
	
	local function attempt(p3)
		-- upvalues: DelayResult (ref), p1 (copy), Flag (ref), SelectionModule (upval), Callback (copy), p2 (copy), CoreGui (copy), Callback1 (copy), attempt (copy)
		DelayResult = p1.delay(0.1, function()
			-- upvalues: Flag (upval), SelectionModule (upval), Callback (upval), p2 (upval), p3 (copy), CoreGui (upval), Callback1 (upval), attempt (upval)
			if Flag then return end
			if SelectionModule.isLiveInsideAny(Callback(), p2) then
				Flag = true
				
				return
			end
			local Object = p2[p3]
			
			if Object and Object:IsDescendantOf(CoreGui) then
				Callback1(Object)
			end
			if not Flag then
				attempt(if #p2 < p3 then 1 else p3 % #p2 + 1)
			end
		end)
	end
	
	local v1 = 1
	DelayResult = p1.delay(0.1, function()
		-- upvalues: Flag (ref), SelectionModule (upval), Callback (copy), p2 (copy), v1 (copy), CoreGui (copy), Callback1 (copy), attempt (copy)
		if Flag then return end
		if SelectionModule.isLiveInsideAny(Callback(), p2) then
			Flag = true
			
			return
		end
		local Object = p2[v1]
		
		if Object and Object:IsDescendantOf(CoreGui) then
			Callback1(Object)
		end
		if not Flag then
			attempt(if #p2 < v1 then 1 else v1 % #p2 + 1)
		end
	end)
	
	return function()
		-- upvalues: Flag (ref), DelayResult (ref)
		Flag = true
		
		if DelayResult then
			DelayResult()
		end
	end
end