local LuaAppSduiGameDwellSendSettleMs = game:DefineFastInt("LuaAppSduiGameDwellSendSettleMs", 250)

return function()
	-- upvalues: LuaAppSduiGameDwellSendSettleMs (copy)
	local t = {}
	local Count = 1
	local Count1 = 0
	local DelayedThread = nil
	local ClockTime = nil
	local LargestRatio = math.max(0, LuaAppSduiGameDwellSendSettleMs) / 1000
	
	local function _(): boolean
		-- upvalues: Count (ref), Count1 (ref)
		return Count <= Count1
	end
	
	local _ = function()
		-- upvalues: t (copy), Count (ref), Count1 (ref)
		local Entry = t[Count]
		t[Count] = nil
		Count += 1
		
		if Count > Count1 then
			Count = 1
			Count1 = 0
		end
		return Entry
	end
	
	local _ = function(): number
		-- upvalues: ClockTime (ref), LargestRatio (copy)
		return if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))
	end
	
	local v1 = nil
	
	local _ = function()
		-- upvalues: DelayedThread (ref), Count (ref), Count1 (ref), ClockTime (ref), LargestRatio (copy), v1 (ref)
		if DelayedThread == nil and Count <= Count1 then
			DelayedThread = task.delay(math.max(0.016666666666666666, if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))), v1)
			
			return
		end
	end
	
	v1 = function()
		-- upvalues: DelayedThread (ref), Count (ref), Count1 (ref), ClockTime (ref), LargestRatio (copy), v1 (ref), t (copy)
		DelayedThread = nil
		
		if Count > Count1 then return end
		local Largest: number = if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))
		
		if Largest > 0 then
			DelayedThread = task.delay(Largest, v1)
			
			return
		end
		local Entry: () -> () = t[Count]
		t[Count] = nil
		Count += 1
		
		if Count > Count1 then
			Count = 1
			Count1 = 0
		end
		Entry()
		
		if DelayedThread == nil then
			if Count > Count1 then return end
			DelayedThread = task.delay(math.max(0.016666666666666666, if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))), v1)
		end
	end
	
	return {
		enqueue = function(p1)
			-- upvalues: Count1 (ref), t (copy), DelayedThread (ref), Count (ref), ClockTime (ref), LargestRatio (copy), v1 (ref)
			Count1 += 1
			t[Count1] = p1
			
			if DelayedThread == nil then
				if Count > Count1 then return end
				DelayedThread = task.delay(math.max(0.016666666666666666, if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))), v1)
			end
		end,
		recordScrollActivity = function()
			-- upvalues: ClockTime (ref)
			ClockTime = os.clock()
		end,
		flushAll = function()
			-- upvalues: DelayedThread (ref), Count (ref), Count1 (ref), t (copy)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
			while Count <= Count1 do
				local Entry: () -> () = t[Count]
				t[Count] = nil
				Count += 1
				
				if Count > Count1 then
					Count = 1
					Count1 = 0
				end
				Entry()
			end
		end
	}
end