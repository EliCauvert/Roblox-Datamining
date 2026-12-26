-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local CalculateSliderStepValueModule = require(script.Parent.calculateSliderStepValue)
local CalculateSliderValueFractionModule = require(script.Parent.calculateSliderValueFraction)
local GetThumbOffsetModule = require(script.Parent.ThumbLayout.getThumbOffset)
local ToThumbFractionModule = require(script.Parent.ThumbLayout.toThumbFraction)
local ToThumbTrackFractionModule = require(script.Parent.ThumbLayout.toThumbTrackFraction)

local function getKnobFraction(KnobScale, IsVertical) --[[ Line: 56 | Recovered 5 calls inlined by the compiler ]]
	return if IsVertical then KnobScale.Y else KnobScale.X
end

return function(p1)
	-- upvalues: ReactModule (copy), CalculateSliderValueFractionModule (copy), CalculateSliderStepValueModule (copy), ToThumbTrackFractionModule (copy), ToThumbFractionModule (copy), GetThumbOffsetModule (copy), getKnobFraction (copy)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: CalculateSliderValueFractionModule (upval), p1 (copy)
		return CalculateSliderValueFractionModule(p2, p1.range)
	end, { p1.range })
	local UseResult1 = ReactModule.useCallback(function(Alpha)
		-- upvalues: p1 (copy), CalculateSliderStepValueModule (upval)
		local NewMin = p1.range.Min + Alpha * (p1.range.Max - p1.range.Min)
		
		return if p1.step then CalculateSliderStepValueModule(NewMin, p1.step, p1.range) else NewMin
	end, { p1.range, p1.step })
	local UseResult2 = ReactModule.useCallback(function(p2, p3: number)
		-- upvalues: p1 (copy)
		if not p1.step or p1.step <= 0 then
			return p2
		else
			local MinRatio = (p2 - p1.range.Min) / p1.step
			local ScaledLargest = math.max(1, (math.abs(MinRatio))) * 0.000001
			
			return p1.range.Min + (if p3 > 0 then math.ceil(MinRatio - ScaledLargest) else math.floor(MinRatio + ScaledLargest)) * p1.step
		end
	end, { p1.range.Min, p1.step })
	local UseResult3 = ReactModule.useCallback(function(A: number, Largest): number
		-- upvalues: p1 (copy), UseResult2 (copy)
		local Step = if p1.step and p1.step > 0 then p1.step else 0.01 * (p1.range.Max - p1.range.Min)
		local Value: number = p1.thumbs[A].value:getValue()
		local Largest1: number = Largest
		
		if A > 1 then
			local Value1: number = p1.thumbs[A - 1].value:getValue()
			Largest1 = math.max(Largest1, Value1, (math.min(UseResult2(Value1 + Step, 1), Value)))
		end
		if A < #p1.thumbs then
			local Value2: number = p1.thumbs[A + 1].value:getValue()
			Largest1 = math.min(Largest1, Value2, (math.max(UseResult2(Value2 - Step, -1), Value)))
		end
		return Largest1
	end, {
		p1.thumbs,
		p1.range.Min,
		p1.range.Max,
		p1.step,
		UseResult2
	})
	local UseResult4 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy)
		if p3 ~= p1.thumbs[p2].value:getValue() then
			p1.onValueChanged(p2, p3)
		end
	end, { p1.thumbs, p1.onValueChanged })
	local UseResult5 = ReactModule.useCallback(function(p2, Value: number)
		-- upvalues: UseResult4 (copy), UseResult3 (copy), UseResult1 (copy)
		UseResult4(p2, UseResult3(p2, UseResult1((math.clamp(Value, 0, 1)))))
	end, { UseResult4, UseResult3, UseResult1 })
	local Fractions = {}
	
	for i = 1, #p1.thumbs do
		Fractions[i] = p1.thumbs[i].value:map(UseResult)
	end
	local CountThumbs = #p1.thumbs
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: ToThumbTrackFractionModule (upval), UseResult (copy), p1 (copy), CountThumbs (copy), getKnobFraction (upval)
		local UseResultResult = UseResult(p1.thumbs[p2].value:getValue())
		local KnobScale = p1.getKnobScale()
		
		return ToThumbTrackFractionModule(UseResultResult, p2, CountThumbs, getKnobFraction(KnobScale, p1.isVertical))
	end, {
		p1.thumbs,
		UseResult,
		CountThumbs,
		p1.getKnobScale,
		p1.isVertical
	})
	local UseResult7 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), UseResult5 (copy), ToThumbFractionModule (upval), CountThumbs (copy), getKnobFraction (upval)
		local KnobScale = p1.getKnobScale()
		UseResult5(p2, ToThumbFractionModule(p3, p2, CountThumbs, getKnobFraction(KnobScale, p1.isVertical)))
	end, { UseResult5, CountThumbs, p1.getKnobScale, p1.isVertical })
	local TrackFractions = {}
	
	for i = 1, CountThumbs do
		TrackFractions[i] = ReactModule.joinBindings({ fraction = Fractions[i], knobScale = p1.knobScale }):map(function(p2)
			-- upvalues: ToThumbTrackFractionModule (upval), i (copy), CountThumbs (copy), p1 (copy), getKnobFraction (upval)
			local KnobScale = p2.knobScale
			
			return ToThumbTrackFractionModule(p2.fraction, i, CountThumbs, getKnobFraction(KnobScale, p1.isVertical))
		end)
	end
	local Positions = {}
	
	for i1 = 1, CountThumbs do
		Positions[i1] = ReactModule.joinBindings({ fraction = Fractions[i1], knobScale = p1.knobScale }):map(function(p2): UDim2
			-- upvalues: GetThumbOffsetModule (upval), i1 (copy), CountThumbs (copy), p1 (copy), getKnobFraction (upval)
			local KnobScale = p2.knobScale
			local NewFraction = p2.fraction + GetThumbOffsetModule(p2.fraction, i1, CountThumbs, getKnobFraction(KnobScale, p1.isVertical), p1.isContained)
			
			return if p1.isVertical then UDim2.fromScale(0.5, 1 - NewFraction) else UDim2.fromScale(NewFraction, 0.5)
		end)
	end
	return {
		fractions = Fractions,
		trackFractions = TrackFractions,
		positions = Positions,
		span = ReactModule.joinBindings({
			first = Fractions[1],
			last = Fractions[CountThumbs],
			knobScale = p1.knobScale
		}):map(function(p2)
			-- upvalues: p1 (copy), GetThumbOffsetModule (upval), CountThumbs (copy), getKnobFraction (upval)
			local KnobScale = p2.knobScale
			local KnobFraction = getKnobFraction(KnobScale, p1.isVertical)
			local NewFirst = p2.first + GetThumbOffsetModule(p2.first, 1, CountThumbs, KnobFraction, p1.isContained)
			local NewLast = p2.last + GetThumbOffsetModule(p2.last, CountThumbs, CountThumbs, KnobFraction, p1.isContained)
			local YScale = NewLast - NewFirst
			
			return if p1.isVertical then {
				Position = UDim2.fromScale(0, 1 - NewLast),
				Size = UDim2.fromScale(1, YScale)
			} else {
				Position = UDim2.fromScale(NewFirst, 0),
				Size = UDim2.fromScale(YScale, 1)
			}
		end),
		getThumbTrackFraction = UseResult6,
		seekThumbToTrackFraction = UseResult7,
		toFraction = UseResult,
		valueFromFraction = UseResult1,
		clampToNeighbors = UseResult3,
		updateThumbValue = UseResult4,
		seekThumb = UseResult5
	}
end