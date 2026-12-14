local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local InputModeModule = require(Foundation.Utility.Input.InputMode)
local GetInputModeModule = require(Foundation.Utility.Input.getInputMode)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService
local CalculateSliderFractionModule = require(script.Parent.calculateSliderFraction)
local GetGuiInputPositionModule = require(script.Parent.getGuiInputPosition)
local _ = require(script.Parent.useSliderThumbs)

local function getNearestThumbIndex(p1, Entry): number
	local v1 = 1
	local Magnitude = math.abs(Entry[1] - p1)
	
	for i = 2, #Entry do
		local Magnitude1 = math.abs(Entry[i] - p1)
		
		if Magnitude1 < Magnitude - 0.000000001 then
			v1 = i
			Magnitude = Magnitude1
		end
	end
	return v1
end

return function(p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), CalculateSliderFractionModule (copy), GetGuiInputPositionModule (copy), GetInputModeModule (copy), UserInputService (copy), InputModeModule (copy), getNearestThumbIndex (copy)
	local Callback = nil
	local UseRefResult = nil
	local Callback2 = nil
	local Callback1 = nil
	local UseResult2 = nil
	local CResult = ReactCompilerRuntimeModule.c(7)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	Callback = UseStateResult2
	UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: Callback (ref), p2 (copy)
		Callback(p3)
		p2.setActiveIndex(p3)
		
		if p2.onDragStarted then
			p2.onDragStarted()
		end
	end, { p2.setActiveIndex, p2.onDragStarted })
	Callback2 = UseResult
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Callback (ref), p2 (copy)
		Callback(nil)
		
		if p2.onDragEnded then
			p2.onDragEnded()
		end
	end, { p2.onDragEnded })
	Callback1 = UseResult1
	UseResult2 = ReactModule.useCallback(function(p3)
		-- upvalues: p2 (copy), CalculateSliderFractionModule (upval), GetGuiInputPositionModule (upval)
		local Current = p2.rootRef.current
		
		return if Current then CalculateSliderFractionModule(GetGuiInputPositionModule(p3, Current), Current, p2.isVertical) else nil
	end, { p2.isVertical, p2.rootRef })
	local UseResult3 = ReactModule.useCallback(function(_, p3)
		-- upvalues: UseResult2 (ref), GetInputModeModule (upval), UserInputService (upval), InputModeModule (upval), p2 (copy), getNearestThumbIndex (upval), UseRefResult (ref), Callback2 (ref)
		local UseResultResult = UseResult2(p3)
		
		if GetInputModeModule(UserInputService:GetLastInputType()) == InputModeModule.Directional or UseResultResult == nil then return end
		local ThumbTrackFractions = {}
		
		for thumb in p2.thumbs do
			ThumbTrackFractions[thumb] = p2.getThumbTrackFraction(thumb)
		end
		local NearestThumbIndex = getNearestThumbIndex(UseResultResult, ThumbTrackFractions)
		UseRefResult.current = NearestThumbIndex
		Callback2(NearestThumbIndex)
		p2.seekThumbToTrackFraction(NearestThumbIndex, UseResultResult)
	end, {
		UseResult2,
		p2.thumbs,
		p2.getThumbTrackFraction,
		Callback2,
		p2.seekThumbToTrackFraction
	})
	local UseResult4 = ReactModule.useCallback(function(_, p4)
		-- upvalues: UseRefResult (ref), UseResult2 (ref), p2 (copy)
		local Current = UseRefResult.current
		local UseResultResult = UseResult2(p4)
		
		if Current ~= nil and UseResultResult ~= nil then
			p2.seekThumbToTrackFraction(Current, UseResultResult)
			
			return
		end
	end, { UseResult2, p2.seekThumbToTrackFraction })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref), Callback1 (ref)
		if UseRefResult.current ~= nil then
			UseRefResult.current = nil
			Callback1()
			
			return
		end
	end, { Callback1 })
	local CResultEntry = CResult[7]
	
	if CResult[1] ~= UseStateResult or CResult[2] ~= UseResult or CResult[3] ~= UseResult1 or CResult[4] ~= UseResult3 or CResult[5] ~= UseResult4 or CResult[6] ~= UseResult5 then
		CResultEntry = {
			draggedIndex = UseStateResult,
			onThumbDragStarted = Callback2,
			onThumbDragEnded = Callback1,
			onTrackDragStarted = UseResult3,
			onTrackDrag = UseResult4,
			onTrackDragEnded = UseResult5
		}
		CResult[1] = UseStateResult
		CResult[2] = UseResult
		CResult[3] = UseResult1
		CResult[4] = UseResult3
		CResult[5] = UseResult4
		CResult[6] = UseResult5
		CResult[7] = CResultEntry
	end
	return CResultEntry
end