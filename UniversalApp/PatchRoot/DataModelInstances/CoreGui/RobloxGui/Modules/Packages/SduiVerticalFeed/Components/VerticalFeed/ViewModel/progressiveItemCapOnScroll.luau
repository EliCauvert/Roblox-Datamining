local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

local function _(List, p1: number)
	if p1 <= 0 then
		return 0
	end
	local Total = 0
	
	for i, value in List do
		Total += if value > 0 then value else 1
		
		if p1 <= Total then
			return i
		end
	end
	return #List
end

local _ = function(p2, p3): boolean
	if p2 == p3 then
		return true
	end
	if #p2 ~= #p3 then
		return false
	end
	for i = 1, #p2 do
		if p2[i] ~= p3[i] then
			return false
		end
	end
	return true
end

return function(p4)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy)
	local GetItemRowCountsFunction = p4.getItemRowCounts
	local PreloadDistance = p4.preloadDistance
	local UnderfillDebounceMs = p4.underfillDebounceMs
	local Largest = math.max(1, p4.loadRowCount)
	
	local function _(p5): number
		-- upvalues: GetItemRowCountsFunction (copy)
		local Total = 0
		
		for _, value in GetItemRowCountsFunction(p5) do
			Total += if value > 0 then value else 1
		end
		return Total
	end
	
	local Signal, Signal2 = SignalsModule.createSignal((math.max(0, p4.initialRowCount)))
	local config = { current = 0 }
	local config1 = { current = false }
	local config2 = { current = GetItemRowCountsFunction(false) }
	
	local function getVisibleCount(p6)
		-- upvalues: GetItemRowCountsFunction (copy), Signal (copy), config (copy)
		local ItemRowCounts = GetItemRowCountsFunction(p6)
		local Total = 0
		
		for _, value in GetItemRowCountsFunction(p6) do
			Total += if value > 0 then value else 1
		end
		local CountItemRowCounts = #ItemRowCounts
		local Smallest = math.min(Signal(p6), Total)
		local Current = nil
		
		if Smallest <= 0 then
			Current = 0
		else
			local Total1 = 0
			
			for i, itemRowCount in ItemRowCounts do
				Total1 += if itemRowCount > 0 then itemRowCount else 1
				
				if Smallest <= Total1 then
					Current = i
				else
					continue
				end
			end
			Current = #ItemRowCounts
		end
		if CountItemRowCounts > 0 then
			if CountItemRowCounts < config.current then
				config.current = CountItemRowCounts
			end
			if Current < config.current then
				Current = config.current
				
				return Current
			end
			config.current = Current
		end
		return Current
	end
	
	local function getIsFilling(p7): boolean
		-- upvalues: getVisibleCount (copy), GetItemRowCountsFunction (copy)
		return getVisibleCount(p7) < #GetItemRowCountsFunction(p7)
	end
	
	local config3 = { current = nil }
	local config4 = { current = nil }
	p4.whileAttached(function(p7)
		-- upvalues: p4 (copy), GetItemRowCountsFunction (copy), getVisibleCount (copy), config2 (copy), config3 (copy), config4 (copy), config (copy), Signal2 (copy), Largest (copy), config1 (copy), PreloadDistance (copy), GetRuntimeHostFunction (upval), UnderfillDebounceMs (copy)
		p7.effectOnChange(function(p8)
			-- upvalues: p4 (upval), GetItemRowCountsFunction (upval), getVisibleCount (upval)
			local Enabled = p4.getEnabled(p8)
			local Current = if Enabled then p4.getScrollingFrameRef(p8).current else nil
			local ListLayout = if Enabled then p4.getListLayout(p8) else nil
			local Mounted = p4.getMounted(p8)
			local ItemRowCounts = GetItemRowCountsFunction(p8)
			local IsVisibleCountBelow = getVisibleCount(p8) < #GetItemRowCountsFunction(p8)
			local Total = 0
			
			for _, value in GetItemRowCountsFunction(p8) do
				Total += if value > 0 then value else 1
			end
			return Mounted, ItemRowCounts, IsVisibleCountBelow, Total, Current, ListLayout
		end, function(p9, Current, p10, p11, ScrollFrame, Object)
			-- upvalues: config2 (upval), config3 (upval), config4 (upval), config (upval), Signal2 (upval), Largest (upval), config1 (upval), PreloadDistance (upval), GetRuntimeHostFunction (upval), UnderfillDebounceMs (upval)
			if not p9 then
				return nil
			end
			local Flag: boolean? = nil
			local Current1 = config2.current
			local Flag1 = nil
			
			if Current1 == Current then
				Flag1 = true
			elseif #Current1 == #Current then
				Flag1 = true
				
				for i = 1, #Current1 do
					if Current1[i] == Current[i] then
						continue
					end
					Flag1 = false
					break
				end
			else
				Flag1 = false
			end
			if not Flag1 then
				config2.current = Current
				
				if config3.current ~= nil then
					config3.current = nil
					config4.current = nil
					Flag = true
				end
			end
			if not p10 or ScrollFrame == nil then
				return nil
			end
			local Flag2 = false
			local Y = ScrollFrame.AbsoluteCanvasSize.Y
			local Y1 = ScrollFrame.AbsoluteWindowSize.Y
			local Y2 = if Object == nil then nil else Object.AbsoluteContentSize.Y
			
			local function _()
				-- upvalues: config4 (upval), Y2 (ref), Y (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
				config4.current = Y2 or Y
				local Current1 = config.current
				Signal2(function(p12: number): number
					-- upvalues: Current (upval), p11 (upval), Current1 (copy), Largest (upval)
					local Smallest = math.min(p12, p11)
					local Count = nil
					
					if Smallest <= 0 then
						Count = 0
					else
						local Total = 0
						
						for i1, value in Current do
							Total += if value > 0 then value else 1
							
							if Smallest <= Total then
								Count = i1
							else
								continue
							end
						end
						Count = #Current
					end
					local Smallest1 = math.min(#Current, (math.max(Count, Current1)))
					local v1 = if Count < Current1 then Largest else 1
					local Total1 = 0
					
					for i = 1, Smallest1 do
						local v2: number = Current[i]
						Total1 += if v2 > 0 then v2 else 1
					end
					return (math.max(p12 + Largest, Total1 + v1))
				end)
			end
			
			local function showNextBatchIfNearEnd()
				-- upvalues: Flag2 (ref), config1 (upval), ScrollFrame (copy), Y (ref), Y1 (ref), Y2 (ref), config4 (upval), PreloadDistance (upval), config3 (upval), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
				if Flag2 then return end
				config1.current = true
				local Y3 = ScrollFrame.CanvasPosition.Y
				local Y4 = Y
				local Y5 = Y1
				local Y2_1 = Y2 or Y4
				
				if Y2_1 <= 0 then return end
				local Current1 = config4.current
				
				if Current1 ~= nil and Y2_1 == Current1 then return end
				if math.max(0, PreloadDistance) < Y4 - Y5 - Y3 then return end
				local Current2 = config3.current
				
				if Current2 == nil or Y3 > Current2 then
					config1.current = false
					config3.current = Y3
					config4.current = Y2 or Y
					local Current3 = config.current
					Signal2(function(p13: number): number
						-- upvalues: Current (upval), p11 (upval), Current3 (copy), Largest (upval)
						local Smallest = math.min(p13, p11)
						local Count = nil
						
						if Smallest <= 0 then
							Count = 0
						else
							local Total = 0
							
							for i1, value in Current do
								Total += if value > 0 then value else 1
								
								if Smallest <= Total then
									Count = i1
								else
									continue
								end
							end
							Count = #Current
						end
						local Smallest1 = math.min(#Current, (math.max(Count, Current3)))
						local v3 = if Count < Current3 then Largest else 1
						local Total1 = 0
						
						for i = 1, Smallest1 do
							local v4: number = Current[i]
							Total1 += if v4 > 0 then v4 else 1
						end
						return (math.max(p13 + Largest, Total1 + v3))
					end)
					
					return
				end
			end
			
			local _ = function()
				-- upvalues: Flag2 (ref), Y2 (ref), Y1 (ref), config4 (upval), Y (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
				if Flag2 then return end
				local Current1: number = Y2
				
				if Current1 == nil or Current1 <= 0 then return end
				if Y1 <= Current1 then return end
				local Current2 = config4.current
				
				if Current2 == nil or Current1 ~= Current2 then
					config4.current = Current1
					config4.current = Y2 or Y
					local Current3 = config.current
					Signal2(function(p13: number): number
						-- upvalues: Current (upval), p11 (upval), Current3 (copy), Largest (upval)
						local Smallest = math.min(p13, p11)
						local Count = nil
						
						if Smallest <= 0 then
							Count = 0
						else
							local Total = 0
							
							for i1, value in Current do
								Total += if value > 0 then value else 1
								
								if Smallest <= Total then
									Count = i1
								else
									continue
								end
							end
							Count = #Current
						end
						local Smallest1 = math.min(#Current, (math.max(Count, Current3)))
						local v3 = if Count < Current3 then Largest else 1
						local Total1 = 0
						
						for i = 1, Smallest1 do
							local v4: number = Current[i]
							Total1 += if v4 > 0 then v4 else 1
						end
						return (math.max(p13 + Largest, Total1 + v3))
					end)
					
					return
				end
			end
			
			local Clock = GetRuntimeHostFunction().clock
			local DelayResult: () -> () = nil
			
			local _ = function()
				-- upvalues: DelayResult (ref), Clock (copy), UnderfillDebounceMs (upval), Flag2 (ref), Y2 (ref), Y1 (ref), config4 (upval), Y (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
				if DelayResult then
					DelayResult()
				end
				DelayResult = Clock.delay(UnderfillDebounceMs / 1000, function()
					-- upvalues: DelayResult (upval), Flag2 (upval), Y2 (upval), Y1 (upval), config4 (upval), Y (upval), config (upval), Signal2 (upval), Current (upval), p11 (upval), Largest (upval)
					DelayResult = nil
					
					if not Flag2 then
						if Flag2 then return end
						local Current: number = Y2
						
						if Current ~= nil then
							if Current <= 0 then return end
							if Y1 <= Current then return end
							local Current1 = config4.current
							
							if Current1 ~= nil and Current == Current1 then return end
							config4.current = Current
							config4.current = Y2 or Y
							local Current2 = config.current
							Signal2(function(p13: number): number
								-- upvalues: Current (upval), p11 (upval), Current2 (copy), Largest (upval)
								local Smallest = math.min(p13, p11)
								local Count = nil
								
								if Smallest <= 0 then
									Count = 0
								else
									local Total = 0
									
									for i1, value in Current do
										Total += if value > 0 then value else 1
										
										if Smallest <= Total then
											Count = i1
										else
											continue
										end
									end
									Count = #Current
								end
								local Smallest1 = math.min(#Current, (math.max(Count, Current2)))
								local v3 = if Count < Current2 then Largest else 1
								local Total1 = 0
								
								for i = 1, Smallest1 do
									local v4: number = Current[i]
									Total1 += if v4 > 0 then v4 else 1
								end
								return (math.max(p13 + Largest, Total1 + v3))
							end)
						end
					end
				end)
			end
			
			local List = {
				ScrollFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(showNextBatchIfNearEnd),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
					-- upvalues: Y (ref), ScrollFrame (copy), config1 (upval), showNextBatchIfNearEnd (copy), DelayResult (ref), Clock (copy), UnderfillDebounceMs (upval), Flag2 (ref), Y2 (ref), Y1 (ref), config4 (upval), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
					Y = ScrollFrame.AbsoluteCanvasSize.Y
					
					if config1.current then
						showNextBatchIfNearEnd()
					end
					if DelayResult then
						DelayResult()
					end
					DelayResult = Clock.delay(UnderfillDebounceMs / 1000, function()
						-- upvalues: DelayResult (upval), Flag2 (upval), Y2 (upval), Y1 (upval), config4 (upval), Y (upval), config (upval), Signal2 (upval), Current (upval), p11 (upval), Largest (upval)
						DelayResult = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current: number = Y2
							
							if Current ~= nil then
								if Current <= 0 then return end
								if Y1 <= Current then return end
								local Current1 = config4.current
								
								if Current1 ~= nil and Current == Current1 then return end
								config4.current = Current
								config4.current = Y2 or Y
								local Current2 = config.current
								Signal2(function(p13: number): number
									-- upvalues: Current (upval), p11 (upval), Current2 (copy), Largest (upval)
									local Smallest = math.min(p13, p11)
									local Count = nil
									
									if Smallest <= 0 then
										Count = 0
									else
										local Total = 0
										
										for i1, value in Current do
											Total += if value > 0 then value else 1
											
											if Smallest <= Total then
												Count = i1
											else
												continue
											end
										end
										Count = #Current
									end
									local Smallest1 = math.min(#Current, (math.max(Count, Current2)))
									local v3 = if Count < Current2 then Largest else 1
									local Total1 = 0
									
									for i = 1, Smallest1 do
										local v4: number = Current[i]
										Total1 += if v4 > 0 then v4 else 1
									end
									return (math.max(p13 + Largest, Total1 + v3))
								end)
							end
						end
					end)
				end),
				ScrollFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
					-- upvalues: Y1 (ref), ScrollFrame (copy), config3 (upval), Y (ref), config4 (upval), showNextBatchIfNearEnd (copy), DelayResult (ref), Clock (copy), UnderfillDebounceMs (upval), Flag2 (ref), Y2 (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
					Y1 = ScrollFrame.AbsoluteWindowSize.Y
					local Current1 = config3.current
					
					if Current1 ~= nil and Y - Y1 < Current1 then
						config3.current = nil
						config4.current = nil
						showNextBatchIfNearEnd()
					end
					if DelayResult then
						DelayResult()
					end
					DelayResult = Clock.delay(UnderfillDebounceMs / 1000, function()
						-- upvalues: DelayResult (upval), Flag2 (upval), Y2 (upval), Y1 (upval), config4 (upval), Y (upval), config (upval), Signal2 (upval), Current (upval), p11 (upval), Largest (upval)
						DelayResult = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current: number = Y2
							
							if Current ~= nil then
								if Current <= 0 then return end
								if Y1 <= Current then return end
								local Current1 = config4.current
								
								if Current1 ~= nil and Current == Current1 then return end
								config4.current = Current
								config4.current = Y2 or Y
								local Current2 = config.current
								Signal2(function(p13: number): number
									-- upvalues: Current (upval), p11 (upval), Current2 (copy), Largest (upval)
									local Smallest = math.min(p13, p11)
									local Count = nil
									
									if Smallest <= 0 then
										Count = 0
									else
										local Total = 0
										
										for i1, value in Current do
											Total += if value > 0 then value else 1
											
											if Smallest <= Total then
												Count = i1
											else
												continue
											end
										end
										Count = #Current
									end
									local Smallest1 = math.min(#Current, (math.max(Count, Current2)))
									local v3 = if Count < Current2 then Largest else 1
									local Total1 = 0
									
									for i = 1, Smallest1 do
										local v4: number = Current[i]
										Total1 += if v4 > 0 then v4 else 1
									end
									return (math.max(p13 + Largest, Total1 + v3))
								end)
							end
						end
					end)
				end)
			}
			
			if Object ~= nil then
				table.insert(List, Object:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					-- upvalues: Y2 (ref), Object (copy), config1 (upval), showNextBatchIfNearEnd (copy), DelayResult (ref), Clock (copy), UnderfillDebounceMs (upval), Flag2 (ref), Y1 (ref), config4 (upval), Y (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
					Y2 = Object.AbsoluteContentSize.Y
					
					if config1.current then
						showNextBatchIfNearEnd()
					end
					if DelayResult then
						DelayResult()
					end
					DelayResult = Clock.delay(UnderfillDebounceMs / 1000, function()
						-- upvalues: DelayResult (upval), Flag2 (upval), Y2 (upval), Y1 (upval), config4 (upval), Y (upval), config (upval), Signal2 (upval), Current (upval), p11 (upval), Largest (upval)
						DelayResult = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current: number = Y2
							
							if Current ~= nil then
								if Current <= 0 then return end
								if Y1 <= Current then return end
								local Current1 = config4.current
								
								if Current1 ~= nil and Current == Current1 then return end
								config4.current = Current
								config4.current = Y2 or Y
								local Current2 = config.current
								Signal2(function(p13: number): number
									-- upvalues: Current (upval), p11 (upval), Current2 (copy), Largest (upval)
									local Smallest = math.min(p13, p11)
									local Count = nil
									
									if Smallest <= 0 then
										Count = 0
									else
										local Total = 0
										
										for i1, value in Current do
											Total += if value > 0 then value else 1
											
											if Smallest <= Total then
												Count = i1
											else
												continue
											end
										end
										Count = #Current
									end
									local Smallest1 = math.min(#Current, (math.max(Count, Current2)))
									local v3 = if Count < Current2 then Largest else 1
									local Total1 = 0
									
									for i = 1, Smallest1 do
										local v4: number = Current[i]
										Total1 += if v4 > 0 then v4 else 1
									end
									return (math.max(p13 + Largest, Total1 + v3))
								end)
							end
						end
					end)
				end))
			end
			if DelayResult then
				DelayResult()
			end
			DelayResult = Clock.delay(UnderfillDebounceMs / 1000, function()
				-- upvalues: DelayResult (ref), Flag2 (ref), Y2 (ref), Y1 (ref), config4 (upval), Y (ref), config (upval), Signal2 (upval), Current (copy), p11 (copy), Largest (upval)
				DelayResult = nil
				
				if not Flag2 then
					if Flag2 then return end
					local Current: number = Y2
					
					if Current ~= nil then
						if Current <= 0 then return end
						if Y1 <= Current then return end
						local Current1 = config4.current
						
						if Current1 ~= nil and Current == Current1 then return end
						config4.current = Current
						config4.current = Y2 or Y
						local Current2 = config.current
						Signal2(function(p13: number): number
							-- upvalues: Current (upval), p11 (upval), Current2 (copy), Largest (upval)
							local Smallest = math.min(p13, p11)
							local Count = nil
							
							if Smallest <= 0 then
								Count = 0
							else
								local Total = 0
								
								for i1, value in Current do
									Total += if value > 0 then value else 1
									
									if Smallest <= Total then
										Count = i1
									else
										continue
									end
								end
								Count = #Current
							end
							local Smallest1 = math.min(#Current, (math.max(Count, Current2)))
							local v3 = if Count < Current2 then Largest else 1
							local Total1 = 0
							
							for i = 1, Smallest1 do
								local v4: number = Current[i]
								Total1 += if v4 > 0 then v4 else 1
							end
							return (math.max(p13 + Largest, Total1 + v3))
						end)
					end
				end
			end)
			
			if Flag or config1.current then
				showNextBatchIfNearEnd()
			end
			return function()
				-- upvalues: Flag2 (ref), DelayResult (ref), List (copy)
				Flag2 = true
				
				if DelayResult then
					DelayResult()
				end
				for _, Connection in List do
					Connection:Disconnect()
				end
			end
		end)
	end)
	
	return {
		getVisibleCount = getVisibleCount,
		getIsFilling = getIsFilling
	}
end