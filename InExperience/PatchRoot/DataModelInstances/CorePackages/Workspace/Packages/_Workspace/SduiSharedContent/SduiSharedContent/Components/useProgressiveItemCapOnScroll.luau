-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.5ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local ReactModule = require(SduiSharedContent.Parent.React)
local FFlagSduiProgressiveScrollMathFixModule = require(SduiSharedContent.Flags.FFlagSduiProgressiveScrollMathFix)

local function itemCountForRowCap(List, A: number)
	if A <= 0 then
		return 0
	end
	local Total = 0
	
	for i, Value in List do
		Total += if Value > 0 then Value else 1
		
		if A <= Total then
			return i
		end
	end
	return #List
end

local function rowCountsEqual(p1, p2): boolean
	if p1 == p2 then
		return true
	end
	if #p1 ~= #p2 then
		return false
	end
	for i = 1, #p1 do
		if p1[i] ~= p2[i] then
			return false
		end
	end
	return true
end

return function(Current, p3: number, p4: number, p5, p6, p7, p8)
	-- upvalues: ReactModule (copy), FFlagSduiProgressiveScrollMathFixModule (copy)
	local Largest = math.max(0, p3)
	local Largest1 = math.max(1, p4)
	local Total = 0
	
	for _, Value in Current do
		Total += if Value > 0 then Value else 1
	end
	local CountCurrent = #Current
	local UseStateResult, UseStateResult2 = ReactModule.useState(Largest)
	local UseRefResult = if FFlagSduiProgressiveScrollMathFixModule then ReactModule.useRef(0) else nil
	local UseRefResult1 = if FFlagSduiProgressiveScrollMathFixModule then ReactModule.useRef(false) else nil
	local UseRefResult2 = if FFlagSduiProgressiveScrollMathFixModule then ReactModule.useRef(Current) else nil
	local Smallest = math.min(UseStateResult, Total)
	local UseRefResult3 = nil
	local Current1 = nil
	local IsCurrentBelow = nil
	local UseRefResult4 = nil
	
	if Smallest <= 0 then
		Current1 = 0
	else
		local Total1 = 0
		
		for i, Value1 in Current do
			Total1 += if Value1 > 0 then Value1 else 1
			
			if Smallest <= Total1 then
				Current1 = i
				if FFlagSduiProgressiveScrollMathFixModule and CountCurrent > 0 then
					if CountCurrent < UseRefResult.current then
						UseRefResult.current = CountCurrent
					end
					if Current1 < UseRefResult.current then
						Current1 = UseRefResult.current
					else
						UseRefResult.current = Current1
					end
				end
				IsCurrentBelow = Current1 < CountCurrent
				UseRefResult3 = ReactModule.useRef(nil)
				UseRefResult4 = ReactModule.useRef(nil)
				ReactModule.useEffect(function()
					-- upvalues: FFlagSduiProgressiveScrollMathFixModule (upval), UseRefResult2 (copy), Current (copy), UseRefResult3 (copy), UseRefResult4 (copy), p5 (copy), IsCurrentBelow (copy), p6 (copy), UseRefResult (copy), UseStateResult2 (copy), Total (ref), Largest1 (copy), UseRefResult1 (copy), p7 (copy), p8 (copy)
					local Flag: boolean? = nil
					
					if FFlagSduiProgressiveScrollMathFixModule then
						local Current1 = UseRefResult2.current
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
							UseRefResult2.current = Current
							
							if UseRefResult3.current ~= nil then
								UseRefResult3.current = nil
								UseRefResult4.current = nil
								Flag = true
							end
						end
					end
					local Current2 = if p5 then p5.current else nil
					
					if not IsCurrentBelow or Current2 == nil then
						return nil
					end
					local Flag2 = false
					
					local function readContentHeight() --[[ Line: 128 | Recovered 8 calls inlined by the compiler ]]
						-- upvalues: p6 (upval)
						local Current = if p6 then p6.current else nil
						
						return if Current == nil then nil else Current.AbsoluteContentSize.Y
					end
					
					local Y = nil
					local Y1 = nil
					local Y2 = nil
					
					if FFlagSduiProgressiveScrollMathFixModule then
						Y = Current2.AbsoluteCanvasSize.Y
						Y1 = Current2.AbsoluteWindowSize.Y
						Y2 = readContentHeight()
					end
					local function showNextBatch() --[[ Line: 150 | Recovered 3 calls inlined by the compiler ]]
						-- upvalues: UseRefResult4 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), Y (ref), p6 (upval), Current2 (copy), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy)
						local Y2_1 = nil
						if FFlagSduiProgressiveScrollMathFixModule then
							Y2_1 = Y2 or Y
						else
							Y2_1 = readContentHeight() or Current2.AbsoluteCanvasSize.Y
						end
						UseRefResult4.current = Y2_1
						local Current1 = if FFlagSduiProgressiveScrollMathFixModule then UseRefResult.current else nil
						UseStateResult2(function(A: number): number
							-- upvalues: FFlagSduiProgressiveScrollMathFixModule (upval), Current (upval), Total (upval), Current1 (copy), Largest1 (upval)
							if FFlagSduiProgressiveScrollMathFixModule then
								local Smallest = math.min(A, Total)
								local Count = nil
								
								if Smallest <= 0 then
									Count = 0
								else
									local Total1 = 0
									local Flag = false
									
									for i1, Value in Current do
										Total1 += if Value > 0 then Value else 1
										
										if Smallest <= Total1 then
											Count = i1
											Flag = true
											break
										end
									end
									if not Flag then
										Count = #Current
									end
								end
								local Smallest2 = math.min(#Current, (math.max(Count, Current1)))
								local Largest = if Count < Current1 then Largest1 else 1
								local Total2 = 0
								
								for i = 1, Smallest2 do
									local CurrentEntry: number = Current[i]
									Total2 += if CurrentEntry > 0 then CurrentEntry else 1
								end
								return (math.max(A + Largest1, Total2 + Largest))
							else
								local Smallest1 = math.min(A, Total)
								local Count = nil
								
								if Smallest1 <= 0 then
									Count = 0
								else
									local Total3 = 0
									local Flag1 = false
									
									for i2, Value1 in Current do
										Total3 += if Value1 > 0 then Value1 else 1
										
										if Smallest1 <= Total3 then
											Count = i2
											Flag1 = true
											break
										end
									end
									if not Flag1 then
										Count = #Current
									end
								end
								local Total4 = 0
								
								for i = 1, Count do
									local CurrentEntry: number = Current[i]
									Total4 += if CurrentEntry > 0 then CurrentEntry else 1
								end
								return (math.max(A + Largest1, Total4 + 1))
							end
						end)
					end
					
					local function showNextBatchIfNearEnd()
						-- upvalues: Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), UseRefResult1 (upval), Current2 (copy), Y (ref), Y1 (ref), Y2 (ref), p6 (upval), UseRefResult4 (upval), p7 (upval), UseRefResult3 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
						if Flag2 then return end
						if FFlagSduiProgressiveScrollMathFixModule then
							UseRefResult1.current = true
						end
						local Y3 = Current2.CanvasPosition.Y
						local Y4 = nil
						local Y5 = nil
						local Y2_1 = nil
						
						if FFlagSduiProgressiveScrollMathFixModule then
							Y4 = Y
							Y5 = Y1
							Y2_1 = Y2 or Y4
							
							if Y2_1 <= 0 then return end
						else
							Y4 = Current2.AbsoluteCanvasSize.Y
							Y5 = Current2.AbsoluteWindowSize.Y
							Y2_1 = readContentHeight() or Y4
						end
						local Current1 = UseRefResult4.current
						
						if Current1 ~= nil and Y2_1 == Current1 then return end
						if math.max(0, p7) < Y4 - Y5 - Y3 then return end
						local Current3 = UseRefResult3.current
						
						if Current3 ~= nil and Y3 <= Current3 then return end
						if FFlagSduiProgressiveScrollMathFixModule then
							UseRefResult1.current = false
						end
						UseRefResult3.current = Y3
						showNextBatch()
					end
					
					local function decideUnderfill()
						-- upvalues: Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
						if Flag2 then return end
						local Current1 = nil
						if FFlagSduiProgressiveScrollMathFixModule then
							Current1 = Y2
						else
							Current1 = readContentHeight()
						end
						if Current1 == nil or Current1 <= 0 then return end
						if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
						local Current3 = UseRefResult4.current
						
						if Current3 ~= nil and Current1 == Current3 then return end
						UseRefResult4.current = Current1
						showNextBatch()
					end
					
					local DelayedThread = nil
					
					local function scheduleUnderfillDecision() --[[ Line: 265 | Recovered 1 call inlined by the compiler ]]
						-- upvalues: DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
						if DelayedThread then
							task.cancel(DelayedThread)
						end
						DelayedThread = task.delay(p8 / 1000, function()
							-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (upval), showNextBatch (upval)
							DelayedThread = nil
							
							if not Flag2 then
								if Flag2 then return end
								local Current1 = nil
								if FFlagSduiProgressiveScrollMathFixModule then
									Current1 = Y2
								else
									Current1 = readContentHeight()
								end
								if Current1 ~= nil then
									if Current1 <= 0 then return end
									if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
									local Current11 = UseRefResult4.current
									
									if Current11 ~= nil and Current1 == Current11 then return end
									UseRefResult4.current = Current1
									showNextBatch()
								end
							end
						end)
					end
					
					local List = nil
					
					if FFlagSduiProgressiveScrollMathFixModule then
						List = {
							Current2:GetPropertyChangedSignal("CanvasPosition"):Connect(showNextBatchIfNearEnd),
							Current2:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
								-- upvalues: Y (ref), Current2 (copy), UseRefResult1 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), UseRefResult4 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
								Y = Current2.AbsoluteCanvasSize.Y
								
								if UseRefResult1.current then
									showNextBatchIfNearEnd()
								end
								if DelayedThread then
									task.cancel(DelayedThread)
								end
								DelayedThread = task.delay(p8 / 1000, function()
									-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
									DelayedThread = nil
									
									if not Flag2 then
										if Flag2 then return end
										local Current1 = nil
										if FFlagSduiProgressiveScrollMathFixModule then
											Current1 = Y2
										else
											Current1 = readContentHeight()
										end
										if Current1 ~= nil then
											if Current1 <= 0 then return end
											if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
											local Current11 = UseRefResult4.current
											
											if Current11 ~= nil and Current1 == Current11 then return end
											UseRefResult4.current = Current1
											showNextBatch()
										end
									end
								end)
							end),
							Current2:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
								-- upvalues: Y1 (ref), Current2 (copy), UseRefResult3 (upval), Y (ref), UseRefResult4 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
								Y1 = Current2.AbsoluteWindowSize.Y
								local Current1 = UseRefResult3.current
								
								if Current1 ~= nil and Y - Y1 < Current1 then
									UseRefResult3.current = nil
									UseRefResult4.current = nil
									showNextBatchIfNearEnd()
								end
								if DelayedThread then
									task.cancel(DelayedThread)
								end
								DelayedThread = task.delay(p8 / 1000, function()
									-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
									DelayedThread = nil
									
									if not Flag2 then
										if Flag2 then return end
										local Current1 = nil
										if FFlagSduiProgressiveScrollMathFixModule then
											Current1 = Y2
										else
											Current1 = readContentHeight()
										end
										if Current1 ~= nil then
											if Current1 <= 0 then return end
											if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
											local Current11 = UseRefResult4.current
											
											if Current11 ~= nil and Current1 == Current11 then return end
											UseRefResult4.current = Current1
											showNextBatch()
										end
									end
								end)
							end)
						}
						local Current3 = p6 and p6.current
						
						if Current3 ~= nil then
							table.insert(List, Current3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
								-- upvalues: Y2 (ref), Current3 (copy), UseRefResult1 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
								Y2 = Current3.AbsoluteContentSize.Y
								
								if UseRefResult1.current then
									showNextBatchIfNearEnd()
								end
								if DelayedThread then
									task.cancel(DelayedThread)
								end
								DelayedThread = task.delay(p8 / 1000, function()
									-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
									DelayedThread = nil
									
									if not Flag2 then
										if Flag2 then return end
										local Current1 = nil
										if FFlagSduiProgressiveScrollMathFixModule then
											Current1 = Y2
										else
											Current1 = readContentHeight()
										end
										if Current1 ~= nil then
											if Current1 <= 0 then return end
											if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
											local Current11 = UseRefResult4.current
											
											if Current11 ~= nil and Current1 == Current11 then return end
											UseRefResult4.current = Current1
											showNextBatch()
										end
									end
								end)
							end))
						end
					else
						List = {
							Current2:GetPropertyChangedSignal("CanvasPosition"):Connect(showNextBatchIfNearEnd),
							Current2:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(scheduleUnderfillDecision)
						}
						
						if p6 ~= nil and p6.current ~= nil then
							table.insert(List, p6.current:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(scheduleUnderfillDecision))
						end
					end
					scheduleUnderfillDecision()
					if FFlagSduiProgressiveScrollMathFixModule and (Flag or UseRefResult1.current) then
						showNextBatchIfNearEnd()
					end
					return function()
						-- upvalues: Flag2 (ref), DelayedThread (ref), List (ref)
						Flag2 = true
						
						if DelayedThread then
							task.cancel(DelayedThread)
						end
						for _, Connection in List do
							Connection:Disconnect()
						end
					end
				end, {
					IsCurrentBelow, Largest1, Total, p5, p6, p7, Current, p8
				})
				
				return Current1, IsCurrentBelow
			end
		end
		Current1 = #Current
	end
	if FFlagSduiProgressiveScrollMathFixModule and CountCurrent > 0 then
		if CountCurrent < UseRefResult.current then
			UseRefResult.current = CountCurrent
		end
		if Current1 < UseRefResult.current then
			Current1 = UseRefResult.current
		else
			UseRefResult.current = Current1
		end
	end
	IsCurrentBelow = Current1 < CountCurrent
	UseRefResult3 = ReactModule.useRef(nil)
	UseRefResult4 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: FFlagSduiProgressiveScrollMathFixModule (upval), UseRefResult2 (copy), Current (copy), UseRefResult3 (copy), UseRefResult4 (copy), p5 (copy), IsCurrentBelow (copy), p6 (copy), UseRefResult (copy), UseStateResult2 (copy), Total (ref), Largest1 (copy), UseRefResult1 (copy), p7 (copy), p8 (copy)
		local Flag: boolean? = nil
		
		if FFlagSduiProgressiveScrollMathFixModule then
			local Current1 = UseRefResult2.current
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
				UseRefResult2.current = Current
				
				if UseRefResult3.current ~= nil then
					UseRefResult3.current = nil
					UseRefResult4.current = nil
					Flag = true
				end
			end
		end
		local Current2 = if p5 then p5.current else nil
		
		if not IsCurrentBelow or Current2 == nil then
			return nil
		end
		local Flag2 = false
		
		local function readContentHeight() --[[ Line: 128 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: p6 (upval)
			local Current = if p6 then p6.current else nil
			
			return if Current == nil then nil else Current.AbsoluteContentSize.Y
		end
		
		local Y = nil
		local Y1 = nil
		local Y2 = nil
		
		if FFlagSduiProgressiveScrollMathFixModule then
			Y = Current2.AbsoluteCanvasSize.Y
			Y1 = Current2.AbsoluteWindowSize.Y
			Y2 = readContentHeight()
		end
		local function showNextBatch() --[[ Line: 150 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: UseRefResult4 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), Y (ref), p6 (upval), Current2 (copy), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy)
			local Y2_1 = nil
			if FFlagSduiProgressiveScrollMathFixModule then
				Y2_1 = Y2 or Y
			else
				Y2_1 = readContentHeight() or Current2.AbsoluteCanvasSize.Y
			end
			UseRefResult4.current = Y2_1
			local Current1 = if FFlagSduiProgressiveScrollMathFixModule then UseRefResult.current else nil
			UseStateResult2(function(A: number): number
				-- upvalues: FFlagSduiProgressiveScrollMathFixModule (upval), Current (upval), Total (upval), Current1 (copy), Largest1 (upval)
				if FFlagSduiProgressiveScrollMathFixModule then
					local Smallest = math.min(A, Total)
					local Count = nil
					
					if Smallest <= 0 then
						Count = 0
					else
						local Total1 = 0
						local Flag = false
						
						for i1, Value in Current do
							Total1 += if Value > 0 then Value else 1
							
							if Smallest <= Total1 then
								Count = i1
								Flag = true
								break
							end
						end
						if not Flag then
							Count = #Current
						end
					end
					local Smallest2 = math.min(#Current, (math.max(Count, Current1)))
					local Largest = if Count < Current1 then Largest1 else 1
					local Total2 = 0
					
					for i = 1, Smallest2 do
						local CurrentEntry: number = Current[i]
						Total2 += if CurrentEntry > 0 then CurrentEntry else 1
					end
					return (math.max(A + Largest1, Total2 + Largest))
				else
					local Smallest1 = math.min(A, Total)
					local Count = nil
					
					if Smallest1 <= 0 then
						Count = 0
					else
						local Total3 = 0
						local Flag1 = false
						
						for i2, Value1 in Current do
							Total3 += if Value1 > 0 then Value1 else 1
							
							if Smallest1 <= Total3 then
								Count = i2
								Flag1 = true
								break
							end
						end
						if not Flag1 then
							Count = #Current
						end
					end
					local Total4 = 0
					
					for i = 1, Count do
						local CurrentEntry: number = Current[i]
						Total4 += if CurrentEntry > 0 then CurrentEntry else 1
					end
					return (math.max(A + Largest1, Total4 + 1))
				end
			end)
		end
		
		local function showNextBatchIfNearEnd()
			-- upvalues: Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), UseRefResult1 (upval), Current2 (copy), Y (ref), Y1 (ref), Y2 (ref), p6 (upval), UseRefResult4 (upval), p7 (upval), UseRefResult3 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
			if Flag2 then return end
			if FFlagSduiProgressiveScrollMathFixModule then
				UseRefResult1.current = true
			end
			local Y3 = Current2.CanvasPosition.Y
			local Y4 = nil
			local Y5 = nil
			local Y2_1 = nil
			
			if FFlagSduiProgressiveScrollMathFixModule then
				Y4 = Y
				Y5 = Y1
				Y2_1 = Y2 or Y4
				
				if Y2_1 <= 0 then return end
			else
				Y4 = Current2.AbsoluteCanvasSize.Y
				Y5 = Current2.AbsoluteWindowSize.Y
				Y2_1 = readContentHeight() or Y4
			end
			local Current1 = UseRefResult4.current
			
			if Current1 ~= nil and Y2_1 == Current1 then return end
			if math.max(0, p7) < Y4 - Y5 - Y3 then return end
			local Current3 = UseRefResult3.current
			
			if Current3 ~= nil and Y3 <= Current3 then return end
			if FFlagSduiProgressiveScrollMathFixModule then
				UseRefResult1.current = false
			end
			UseRefResult3.current = Y3
			showNextBatch()
		end
		
		local function decideUnderfill()
			-- upvalues: Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
			if Flag2 then return end
			local Current1 = nil
			if FFlagSduiProgressiveScrollMathFixModule then
				Current1 = Y2
			else
				Current1 = readContentHeight()
			end
			if Current1 == nil or Current1 <= 0 then return end
			if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
			local Current3 = UseRefResult4.current
			
			if Current3 ~= nil and Current1 == Current3 then return end
			UseRefResult4.current = Current1
			showNextBatch()
		end
		
		local DelayedThread = nil
		
		local function scheduleUnderfillDecision() --[[ Line: 265 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (copy), showNextBatch (copy)
			if DelayedThread then
				task.cancel(DelayedThread)
			end
			DelayedThread = task.delay(p8 / 1000, function()
				-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval), readContentHeight (upval), showNextBatch (upval)
				DelayedThread = nil
				
				if not Flag2 then
					if Flag2 then return end
					local Current1 = nil
					if FFlagSduiProgressiveScrollMathFixModule then
						Current1 = Y2
					else
						Current1 = readContentHeight()
					end
					if Current1 ~= nil then
						if Current1 <= 0 then return end
						if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
						local Current11 = UseRefResult4.current
						
						if Current11 ~= nil and Current1 == Current11 then return end
						UseRefResult4.current = Current1
						showNextBatch()
					end
				end
			end)
		end
		
		local List = nil
		
		if FFlagSduiProgressiveScrollMathFixModule then
			List = {
				Current2:GetPropertyChangedSignal("CanvasPosition"):Connect(showNextBatchIfNearEnd),
				Current2:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
					-- upvalues: Y (ref), Current2 (copy), UseRefResult1 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), Y1 (ref), UseRefResult4 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
					Y = Current2.AbsoluteCanvasSize.Y
					
					if UseRefResult1.current then
						showNextBatchIfNearEnd()
					end
					if DelayedThread then
						task.cancel(DelayedThread)
					end
					DelayedThread = task.delay(p8 / 1000, function()
						-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
						DelayedThread = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current1 = nil
							if FFlagSduiProgressiveScrollMathFixModule then
								Current1 = Y2
							else
								Current1 = readContentHeight()
							end
							if Current1 ~= nil then
								if Current1 <= 0 then return end
								if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
								local Current11 = UseRefResult4.current
								
								if Current11 ~= nil and Current1 == Current11 then return end
								UseRefResult4.current = Current1
								showNextBatch()
							end
						end
					end)
				end),
				Current2:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
					-- upvalues: Y1 (ref), Current2 (copy), UseRefResult3 (upval), Y (ref), UseRefResult4 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (ref), p6 (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
					Y1 = Current2.AbsoluteWindowSize.Y
					local Current1 = UseRefResult3.current
					
					if Current1 ~= nil and Y - Y1 < Current1 then
						UseRefResult3.current = nil
						UseRefResult4.current = nil
						showNextBatchIfNearEnd()
					end
					if DelayedThread then
						task.cancel(DelayedThread)
					end
					DelayedThread = task.delay(p8 / 1000, function()
						-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
						DelayedThread = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current1 = nil
							if FFlagSduiProgressiveScrollMathFixModule then
								Current1 = Y2
							else
								Current1 = readContentHeight()
							end
							if Current1 ~= nil then
								if Current1 <= 0 then return end
								if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
								local Current11 = UseRefResult4.current
								
								if Current11 ~= nil and Current1 == Current11 then return end
								UseRefResult4.current = Current1
								showNextBatch()
							end
						end
					end)
				end)
			}
			local Current3 = p6 and p6.current
			
			if Current3 ~= nil then
				table.insert(List, Current3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					-- upvalues: Y2 (ref), Current3 (copy), UseRefResult1 (upval), showNextBatchIfNearEnd (copy), DelayedThread (ref), p8 (upval), Flag2 (ref), FFlagSduiProgressiveScrollMathFixModule (upval), p6 (upval), Y1 (ref), Current2 (copy), UseRefResult4 (upval), Y (ref), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
					Y2 = Current3.AbsoluteContentSize.Y
					
					if UseRefResult1.current then
						showNextBatchIfNearEnd()
					end
					if DelayedThread then
						task.cancel(DelayedThread)
					end
					DelayedThread = task.delay(p8 / 1000, function()
						-- upvalues: DelayedThread (upval), Flag2 (upval), FFlagSduiProgressiveScrollMathFixModule (upval), Y2 (upval), p6 (upval), Y1 (upval), Current2 (upval), UseRefResult4 (upval), Y (upval), UseRefResult (upval), UseStateResult2 (upval), Current (upval), Total (upval), Largest1 (upval)
						DelayedThread = nil
						
						if not Flag2 then
							if Flag2 then return end
							local Current1 = nil
							if FFlagSduiProgressiveScrollMathFixModule then
								Current1 = Y2
							else
								Current1 = readContentHeight()
							end
							if Current1 ~= nil then
								if Current1 <= 0 then return end
								if (if FFlagSduiProgressiveScrollMathFixModule then Y1 else Current2.AbsoluteWindowSize.Y) <= Current1 then return end
								local Current11 = UseRefResult4.current
								
								if Current11 ~= nil and Current1 == Current11 then return end
								UseRefResult4.current = Current1
								showNextBatch()
							end
						end
					end)
				end))
			end
		else
			List = {
				Current2:GetPropertyChangedSignal("CanvasPosition"):Connect(showNextBatchIfNearEnd),
				Current2:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(scheduleUnderfillDecision)
			}
			
			if p6 ~= nil and p6.current ~= nil then
				table.insert(List, p6.current:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(scheduleUnderfillDecision))
			end
		end
		scheduleUnderfillDecision()
		if FFlagSduiProgressiveScrollMathFixModule and (Flag or UseRefResult1.current) then
			showNextBatchIfNearEnd()
		end
		return function()
			-- upvalues: Flag2 (ref), DelayedThread (ref), List (ref)
			Flag2 = true
			
			if DelayedThread then
				task.cancel(DelayedThread)
			end
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	end, {
		IsCurrentBelow, Largest1, Total, p5, p6, p7, Current, p8
	})
	
	return Current1, IsCurrentBelow
end