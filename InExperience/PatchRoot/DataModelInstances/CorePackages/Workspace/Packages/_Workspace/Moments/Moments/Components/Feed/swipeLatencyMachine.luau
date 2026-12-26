-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local _ = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon)

return function(p1)
	local NowFunction = p1.now
	local Data = nil
	local Count = 0
	
	local function tryComplete()
		-- upvalues: Data (ref), p1 (copy)
		local Data1 = Data
		
		if Data1 == nil then return end
		local SettledAt: number = Data1.settledAt
		local FrameAt: number = Data1.frameAt
		
		if SettledAt ~= nil and FrameAt ~= nil then
			Data = nil
			p1.onMeasurement(math.round((math.max(0, FrameAt - SettledAt))), math.round(math.max(FrameAt, SettledAt) - Data1.committedAt), Data1.dimensions)
		end
	end
	
	local Schedule = p1.schedule or task.delay
	
	local function armCap(Count1) --[[ Line: 97 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy), Schedule (copy), Count (ref), Data (ref)
		if not (p1.capMs <= 0) then
			Schedule(p1.capMs / 1000, function()
				-- upvalues: Count1 (copy), Count (upval), Data (upval)
				if Count1 == Count then
					Data = nil
				end
			end)
		end
	end
	
	return {
		start = function(p2, p3, Dimensions)
			-- upvalues: Count (ref), NowFunction (copy), Data (ref), p1 (copy), Schedule (copy), armCap (copy)
			Count += 1
			local NowResult = NowFunction()
			Data = {
				committedAt = NowResult,
				settledAt = if p2 then NowResult else nil,
				frameAt = if p3 then NowResult else nil,
				dimensions = Dimensions
			}
			local Count1: number = Count
			armCap(Count1)
			local Data1 = Data
			
			if Data1 == nil then return end
			local SettledAt: number = Data1.settledAt
			local FrameAt: number = Data1.frameAt
			
			if SettledAt ~= nil then
				if FrameAt == nil then return end
				Data = nil
				p1.onMeasurement(math.round((math.max(0, FrameAt - SettledAt))), math.round(math.max(FrameAt, SettledAt) - Data1.committedAt), Data1.dimensions)
			end
		end,
		update = function(p2, p3)
			-- upvalues: Data (ref), NowFunction (copy), p1 (copy)
			local Data1 = Data
			
			if Data1 == nil then return end
			if Data1.settledAt == nil and p2 then
				Data1.settledAt = NowFunction()
			end
			if Data1.frameAt == nil and p3 then
				Data1.frameAt = NowFunction()
			end
			local Data2 = Data
			
			if Data2 == nil then return end
			local SettledAt: number = Data2.settledAt
			local FrameAt: number = Data2.frameAt
			
			if SettledAt ~= nil then
				if FrameAt == nil then return end
				Data = nil
				p1.onMeasurement(math.round((math.max(0, FrameAt - SettledAt))), math.round(math.max(FrameAt, SettledAt) - Data2.committedAt), Data2.dimensions)
			end
		end
	}
end