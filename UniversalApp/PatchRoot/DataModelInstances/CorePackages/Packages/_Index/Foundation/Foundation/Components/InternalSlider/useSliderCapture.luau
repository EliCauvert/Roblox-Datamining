local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ServicesModule = require(Foundation.Utility.Wrappers.Services)
local GuiService = ServicesModule.GuiService
local RunService = ServicesModule.RunService
local ControlStateModule = require(Foundation.Enums.ControlState)
local FlagsModule = require(Foundation.Utility.Flags)
local InputModeModule = require(Foundation.Utility.Input.InputMode)
local GetSelectionEntryDirectionModule = require(script.Parent.getSelectionEntryDirection)
local UseSliderCaptureKeysModule = require(script.Parent.useSliderCaptureKeys)
local UseSliderDirectionalInputModule = require(script.Parent.useSliderDirectionalInput)
local _ = require(script.Parent.useSliderThumbs)

local function _(SelectedObject): boolean
	-- upvalues: GuiService (copy)
	if SelectedObject == nil or GuiService.SelectedObject == SelectedObject then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: GuiService (upval)
			return GuiService.SelectedCoreObject
		end)
		
		return Success and Result == SelectedObject
	end
end

local _ = function(p1)
	-- upvalues: GuiService (copy)
	return if p1 then GuiService.SelectedCoreObject else GuiService.SelectedObject
end

local _ = function(p1, SelectedCoreObject)
	-- upvalues: GuiService (copy)
	if p1 then
		GuiService.SelectedCoreObject = SelectedCoreObject
		
		return
	else
		GuiService.SelectedObject = SelectedCoreObject
	end
end

return function(p1)
	-- upvalues: FlagsModule (copy), ReactModule (copy), ControlStateModule (copy), UseSliderCaptureKeysModule (copy), GuiService (copy), InputModeModule (copy), RunService (copy), UseSliderDirectionalInputModule (copy), GetSelectionEntryDirectionModule (copy)
	local ThumbCount = if FlagsModule.FoundationSliderSharedCapture then p1.thumbCount else #p1.thumbs
	local UseStateResult, UseStateResult2 = ReactModule.useState(ControlStateModule.Initialize)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(1)
	local Smallest = math.min(UseStateResult3, ThumbCount)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(false)
	local UseRefResult4 = if FlagsModule.FoundationSliderSharedCapture then ReactModule.useRef(false) else nil
	local UseRefResult5 = ReactModule.useRef(p1.lastInputMode)
	local UseStateResult1_1 = UseStateResult1 or (UseStateResult == ControlStateModule.Selected or UseStateResult == ControlStateModule.SelectedPressed)
	UseSliderCaptureKeysModule(p1.isListeningForCaptureKeys ~= false and (UseStateResult1_1 and not p1.isDisabled), (ReactModule.useCallback(function()
		-- upvalues: UseStateResult1 (copy), UseStateResult2_1 (copy), ThumbCount (copy), UseStateResult2_2 (copy), Smallest (copy)
		if not UseStateResult1 then
			UseStateResult2_1(true)
			
			return
		end
		if ThumbCount > 1 then
			UseStateResult2_2(Smallest % ThumbCount + 1)
		end
	end, { UseStateResult1, ThumbCount, Smallest })))
	local UseResult = if FlagsModule.FoundationSliderSharedCapture then ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(true)
	end, {}) else nil
	local UseResult1 = if FlagsModule.FoundationSliderSharedCapture then ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(false)
	end, {}) else nil
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseStateResult2_1 (copy), FlagsModule (upval), UseRefResult4 (copy), UseRefResult (copy), GuiService (upval)
		if p1.onExit then
			p1.onExit()
		end
		UseStateResult2_1(false)
		
		if not FlagsModule.FoundationSliderSharedCapture then
			GuiService.SelectedObject = UseRefResult.current
			
			return
		end
		local Current = UseRefResult.current
		
		if UseRefResult4.current then
			GuiService.SelectedCoreObject = Current
			
			return
		else
			GuiService.SelectedObject = Current
		end
	end, { p1.onExit })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2_1 (copy)
		if p1.isDisabled then
			UseStateResult2_1(false)
		end
	end, { p1.isDisabled })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult5 (copy), UseStateResult1 (copy), InputModeModule (upval), UseStateResult2_1 (copy)
		local IsNotLastInputModeMatch = p1.lastInputMode ~= UseRefResult5.current
		UseRefResult5.current = p1.lastInputMode
		
		if UseStateResult1 and IsNotLastInputModeMatch and p1.lastInputMode ~= nil and p1.lastInputMode ~= InputModeModule.Directional then
			UseStateResult2_1(false)
		end
	end, { UseStateResult1, p1.lastInputMode })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), UseRefResult3 (copy), p1 (copy)
		if UseStateResult1 == UseRefResult3.current then return end
		UseRefResult3.current = UseStateResult1
		
		if UseStateResult1 then
			if p1.onCaptureStarted then
				p1.onCaptureStarted()
				
				return
			end
		elseif p1.onCaptureEnded then
			p1.onCaptureEnded()
		end
	end, { UseStateResult1, p1.onCaptureStarted, p1.onCaptureEnded })
	local UseRefResult6 = ReactModule.useRef(p1.onCaptureEnded)
	UseRefResult6.current = p1.onCaptureEnded
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult6 (copy)
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult6 (upval)
			if UseRefResult3.current and UseRefResult6.current then
				UseRefResult6.current()
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), GuiService (upval), UseRefResult (copy), UseRefResult1 (copy)
		if p1.rootRef == nil then return end
		local function redirectDragSelection()
			-- upvalues: GuiService (upval), p1 (upval), UseRefResult (upval), UseRefResult1 (upval)
			local SelectedObject = GuiService.SelectedObject
			
			if SelectedObject == p1.rootRef.current or SelectedObject ~= nil and (p1.rootRef.current ~= nil and (SelectedObject:IsDescendantOf(p1.rootRef.current) and (SelectedObject ~= UseRefResult.current and SelectedObject ~= UseRefResult1.current))) then
				GuiService.SelectedObject = UseRefResult.current
			end
		end
		
		local SelectedObject = GuiService.SelectedObject
		
		if SelectedObject == p1.rootRef.current or SelectedObject ~= nil and (p1.rootRef.current ~= nil and (SelectedObject:IsDescendantOf(p1.rootRef.current) and (SelectedObject ~= UseRefResult.current and SelectedObject ~= UseRefResult1.current))) then
			GuiService.SelectedObject = UseRefResult.current
		end
		local Connection = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(redirectDragSelection)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, { p1.rootRef })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), FlagsModule (upval), UseRefResult (copy), GuiService (upval), UseRefResult4 (copy), UseRefResult1 (copy), RunService (upval), UseStateResult2_1 (copy)
		if not UseStateResult1 then return end
		local Current1 = nil
		if FlagsModule.FoundationSliderSharedCapture then
			local Current = UseRefResult.current
			
			if Current == nil or GuiService.SelectedObject == Current then
				Current1 = false
			else
				local Result
				Current1, Result = pcall(function()
					-- upvalues: GuiService (upval)
					return GuiService.SelectedCoreObject
				end)
				
				if Current1 then
					Current1 = Result == Current
				end
			end
		else
			Current1 = nil
		end
		if FlagsModule.FoundationSliderSharedCapture then
			UseRefResult4.current = Current1
		end
		local Current = if FlagsModule.FoundationSliderSharedCapture then UseRefResult1.current or UseRefResult.current else UseRefResult1.current
		
		if FlagsModule.FoundationSliderSharedCapture then
			if Current1 then
				GuiService.SelectedCoreObject = Current
			else
				GuiService.SelectedObject = Current
			end
		else
			GuiService.SelectedObject = Current
		end
		local Connection = nil
		
		if if FlagsModule.FoundationSliderSharedCapture then (if Current1 then GuiService.SelectedCoreObject else GuiService.SelectedObject) ~= Current else GuiService.SelectedObject ~= Current then
			local Count = 0
			Connection = RunService.Heartbeat:Connect(function()
				-- upvalues: Count (ref), FlagsModule (upval), Current1 (copy), Current (copy), GuiService (upval), Connection (ref)
				Count += 1
				local IsSelectedObjectMatch = nil
				
				if FlagsModule.FoundationSliderSharedCapture then
					if Current1 then
						GuiService.SelectedCoreObject = Current
					else
						GuiService.SelectedObject = Current
					end
					IsSelectedObjectMatch = (if Current1 then GuiService.SelectedCoreObject else GuiService.SelectedObject) == Current
				else
					GuiService.SelectedObject = Current
					IsSelectedObjectMatch = GuiService.SelectedObject == Current
				end
				if (IsSelectedObjectMatch or Count >= 10) and Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end)
		end
		local Connection1 = GuiService:GetPropertyChangedSignal(if FlagsModule.FoundationSliderSharedCapture and Current1 then "SelectedCoreObject" else "SelectedObject"):Connect(function()
			-- upvalues: FlagsModule (upval), Current1 (copy), GuiService (upval), Current (copy), UseRefResult1 (upval), Connection (ref), UseStateResult2_1 (upval)
			if (if FlagsModule.FoundationSliderSharedCapture then (if Current1 then GuiService.SelectedCoreObject else GuiService.SelectedObject) ~= Current else GuiService.SelectedObject ~= UseRefResult1.current) and Connection == nil then
				UseStateResult2_1(false)
			end
		end)
		
		return function()
			-- upvalues: Connection1 (copy), Connection (ref), FlagsModule (upval), Current (copy), Current1 (copy), GuiService (upval), UseRefResult (upval)
			Connection1:Disconnect()
			
			if Connection then
				Connection:Disconnect()
			end
			if FlagsModule.FoundationSliderSharedCapture then
				if Current ~= nil and (if Current1 then GuiService.SelectedCoreObject else GuiService.SelectedObject) == Current then
					local Current2 = UseRefResult.current
					
					if Current1 then
						GuiService.SelectedCoreObject = Current2
						
						return
					else
						GuiService.SelectedObject = Current2
						
						return
					end
				end
			elseif Current ~= nil and GuiService.SelectedObject == Current then
				GuiService.SelectedObject = UseRefResult.current
			end
		end
	end, { UseStateResult1 })
	UseSliderDirectionalInputModule(UseStateResult1 and not p1.isDisabled, p1.step, p1.range, p1.isVertical, if FlagsModule.FoundationSliderSharedCapture then ReactModule.useMemo(function()
		-- upvalues: p1 (copy), Smallest (copy), UseResult2 (copy)
		return {
			getValue = function()
				-- upvalues: p1 (upval), Smallest (upval)
				return p1.getValue(Smallest)
			end,
			onStep = function(p2)
				-- upvalues: p1 (upval), Smallest (upval)
				p1.onStep(Smallest, p2)
			end,
			onExit = UseResult2
		}
	end, { p1.getValue, p1.onStep, Smallest, UseResult2 }) else ReactModule.useMemo(function()
		-- upvalues: p1 (copy), Smallest (copy), UseResult2 (copy)
		return {
			getValue = function()
				-- upvalues: p1 (upval), Smallest (upval)
				return p1.thumbs[Smallest].value:getValue()
			end,
			onStep = function(p2)
				-- upvalues: p1 (upval), Smallest (upval)
				p1.updateThumbValue(Smallest, p1.clampToNeighbors(Smallest, p2))
			end,
			onExit = UseResult2
		}
	end, {
		p1.thumbs,
		Smallest,
		p1.updateThumbValue,
		p1.clampToNeighbors,
		UseResult2
	}))
	
	return {
		controlState = UseStateResult,
		isCaptured = UseStateResult1,
		isSelected = UseStateResult1_1,
		activeThumbIndex = Smallest,
		setActiveIndex = UseStateResult2_2,
		onStateChanged = ReactModule.useCallback(function(SelectedPressed)
			-- upvalues: UseStateResult2 (copy), ControlStateModule (upval), ThumbCount (copy), UseRefResult2 (copy), UseStateResult2_2 (copy), GetSelectionEntryDirectionModule (upval), p1 (copy)
			UseStateResult2(SelectedPressed)
			local IsSelectedPressedMatch: boolean = SelectedPressed == ControlStateModule.Selected or SelectedPressed == ControlStateModule.SelectedPressed
			
			if ThumbCount > 1 and IsSelectedPressedMatch and not UseRefResult2.current then
				UseStateResult2_2(if GetSelectionEntryDirectionModule(p1.isVertical) < 0 then ThumbCount else 1)
			end
			UseRefResult2.current = IsSelectedPressedMatch
		end, { ThumbCount, p1.isVertical }),
		startCapture = UseResult,
		endCapture = UseResult1,
		focusTargetRef = UseRefResult,
		captureTargetRef = UseRefResult1
	}
end