-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local function isNaN(p1): boolean
	return p1 ~= p1
end

return {
	estimateVelocity = function(Entry)
		local CountEntry = #Entry
		
		if CountEntry < 2 then
			return 0
		end
		local Entry1 = Entry[1]
		local Entry2 = Entry[CountEntry]
		local TimeDelta = Entry2.time - Entry1.time
		
		if TimeDelta <= 0 or TimeDelta ~= TimeDelta then
			return 0
		else
			local PositionRatio = (Entry2.position - Entry1.position) / TimeDelta
			
			return if PositionRatio ~= PositionRatio then 0 else PositionRatio
		end
	end,
	planTargets = function(p1, p2, p3, p4)
		local Granularity: number = p4.granularity
		
		if p1 ~= p1 or Granularity <= 0 or #p4.bands == 0 or p4.maxSamples <= 0 then
			return {}
		end
		local Enabled = p2 ~= p2
		local v1 = if Enabled then 0 else p2
		local ScaledMaxLeadFraction = p4.maxLeadFraction * (p3.max - p3.min)
		local RoundedGranularity = math.round((p1 + math.clamp(v1 * p4.predictionLead, -ScaledMaxLeadFraction, ScaledMaxLeadFraction)) / Granularity)
		
		local function strideForDistance(p5)
			-- upvalues: p4 (copy)
			for _, Band in p4.bands do
				if p5 <= Band.radius + 0.000000001 then
					return Band.stride
				end
			end
			return nil
		end
		
		local FlooredRadius = math.floor(p4.bands[#p4.bands].radius / Granularity + 0.000000001)
		local List = {}
		local T = {}
		
		local function consider(Value: number)
			-- upvalues: List (copy), p4 (copy), Granularity (copy), RoundedGranularity (copy), p3 (copy), T (copy)
			if p4.maxSamples <= #List then return end
			local ScaledMagnitude = math.abs(Value) * Granularity
			local Stride = nil
			
			for _, Band in p4.bands do
				if ScaledMagnitude <= Band.radius + 0.000000001 then
					Stride = Band.stride
					break
				end
			end
			if Stride == nil or Value % Stride ~= 0 then return end
			local ScaledRoundedGranularity = (RoundedGranularity + Value) * Granularity
			
			if not (ScaledRoundedGranularity < p3.min or p3.max < ScaledRoundedGranularity or T[ScaledRoundedGranularity]) then
				T[ScaledRoundedGranularity] = true
				table.insert(List, ScaledRoundedGranularity)
			end
		end
		
		if p4.maxSamples > #List then
			local ScaledGranularity = Granularity * 0
			local Stride = nil
			
			for _, Band in p4.bands do
				if ScaledGranularity <= Band.radius + 0.000000001 then
					Stride = Band.stride
					break
				end
			end
			if Stride ~= nil and 0 % Stride == 0 then
				local ScaledRoundedGranularity = (RoundedGranularity + 0) * Granularity
				
				if not (ScaledRoundedGranularity < p3.min or p3.max < ScaledRoundedGranularity or T[ScaledRoundedGranularity]) then
					T[ScaledRoundedGranularity] = true
					table.insert(List, ScaledRoundedGranularity)
				end
			end
		end
		for i = 1, FlooredRadius do
			if p4.maxSamples <= #List then break end
			consider(i)
			consider(-i)
		end
		table.sort(List)
		
		return List
	end,
	diff = function(List, List1)
		local T = {}
		local Fetch = {}
		
		for _, Value in List do
			T[Value] = true
			
			if not List1[Value] then
				table.insert(Fetch, Value)
			end
		end
		local Evict = {}
		
		for i in List1 do
			if not T[i] then
				table.insert(Evict, i)
			end
		end
		table.sort(Evict)
		
		return { fetch = Fetch, evict = Evict }
	end,
	selectFrameTime = function(p6, List)
		local BestValue = nil
		local Bestmagnitude = math.huge
		
		for _, Value in List do
			local Magnitude = math.abs(Value - p6)
			
			if Magnitude < Bestmagnitude then
				Bestmagnitude = Magnitude
				BestValue = Value
			end
		end
		return BestValue
	end,
	defaultConfig = {
		granularity = 0.2,
		predictionLead = 0.4,
		maxLeadFraction = 0.2,
		maxSamples = 40,
		bands = {
			{ radius = 1, stride = 1 },
			{ radius = 3, stride = 3 },
			{ radius = 8, stride = 8 }
		}
	}
}