local DefaultBodyColorRangesModule = require(script:FindFirstAncestor("AvatarWorkshop").Constants.DefaultBodyColorRanges)
local v1 = nil

local function getDistanceAndScaleBetweenColors(p1, p2, p3)
	local _Vector3 = Vector3.new(p1.R, p1.G, p1.B)
	local _Vector3_1 = Vector3.new(p2.R, p2.G, p2.B)
	local _Vector3_2 = Vector3.new(p3.R, p3.G, p3.B)
	local VectorDelta: Vector3 = _Vector3_1 - _Vector3
	local VectorDelta1: Vector3 = _Vector3_2 - _Vector3
	
	if VectorDelta1:Dot(VectorDelta) <= 0 then
		return VectorDelta1.Magnitude, 0
	end
	local VectorDelta2: Vector3 = _Vector3_2 - _Vector3_1
	
	if VectorDelta2:Dot(VectorDelta) >= 0 then
		return VectorDelta2.Magnitude, 1
	else
		return VectorDelta:Cross(VectorDelta1).Magnitude / VectorDelta.Magnitude, VectorDelta.Unit:Dot(VectorDelta1) / VectorDelta.Magnitude
	end
end

local function getDistanceAndScaleForRange(Range, p1)
	-- upvalues: getDistanceAndScaleBetweenColors (copy)
	local v2 = 10
	local v3 = 0
	
	for i = 1, #Range - 1 do
		local DistanceAndScaleBetweenColors, DistanceAndScaleBetweenColors2 = getDistanceAndScaleBetweenColors(Range[i], Range[i + 1], p1)
		
		if DistanceAndScaleBetweenColors < v2 then
			v2 = DistanceAndScaleBetweenColors
			v3 = (i - 1 + DistanceAndScaleBetweenColors2) / (#Range - 1)
		end
	end
	return v2, v3
end

local SkinColorSliderUtils = {
	colorAt = function(RangeToColorSequenceResult, Value: number)
		local Keypoints = RangeToColorSequenceResult.Keypoints
		local ClampedValue = math.clamp(Value, 0, 1)
		
		if ClampedValue <= Keypoints[1].Time then
			return Keypoints[1].Value
		end
		if Keypoints[#Keypoints].Time <= ClampedValue then
			return Keypoints[#Keypoints].Value
		end
		local Keypoint = nil
		local Keypoint1 = nil
		for i = 1, #Keypoints - 1 do
			Keypoint = Keypoints[i]
			Keypoint1 = Keypoints[i + 1]
			
			if Keypoint.Time <= ClampedValue and ClampedValue <= Keypoint1.Time then
				local TimeDelta = Keypoint1.Time - Keypoint.Time
				
				return Keypoint.Value:Lerp(Keypoint1.Value, if TimeDelta > 0 then (ClampedValue - Keypoint.Time) / TimeDelta else 0)
			end
		end
		return Keypoints[#Keypoints].Value
	end,
	valueFromAbsoluteX = function(p2, Frame: Frame): number
		local X: number = Frame.AbsoluteSize.X
		
		return if X <= 0 then 0 else math.clamp((p2 - Frame.AbsolutePosition.X) / X, 0, 1)
	end,
	convertDefaultBodyColorRanges = function(DefaultBodyColorRangesModule)
		local Buffer = table.create(#DefaultBodyColorRangesModule)
		
		for _, Range in DefaultBodyColorRangesModule do
			table.insert(Buffer, { rangeId = Range[1]:ToHex(), range = Range })
		end
		return Buffer
	end
}

function SkinColorSliderUtils.getDefaultRangeStructs()
	-- upvalues: v1 (ref), SkinColorSliderUtils (copy), DefaultBodyColorRangesModule (copy)
	if v1 == nil then
		local ConvertDefaultBodyColorRangesResult = SkinColorSliderUtils.convertDefaultBodyColorRanges(DefaultBodyColorRangesModule)
		v1 = ConvertDefaultBodyColorRangesResult
		
		return ConvertDefaultBodyColorRangesResult
	else
		return v1
	end
end

function SkinColorSliderUtils.getRangeById(RangeId, List)
	for _, value in List do
		if value.rangeId == RangeId then
			return value.range
		end
	end
	return nil
end

function SkinColorSliderUtils.rangeToColorSequence(Entry): ColorSequence
	if #Entry == 1 then
		return ColorSequence.new(Entry[1])
	end
	local Buffer = table.create(#Entry)
	
	for i, value in Entry do
		Buffer[i] = ColorSequenceKeypoint.new((i - 1) / (#Entry - 1), value)
	end
	return ColorSequence.new(Buffer)
end

function SkinColorSliderUtils.getColorAtValueInRange(RangeById, p2)
	-- upvalues: SkinColorSliderUtils (copy)
	return SkinColorSliderUtils.colorAt(SkinColorSliderUtils.rangeToColorSequence(RangeById), p2)
end

function SkinColorSliderUtils.getSwatchDisplayColorForRangeId(p2, p3)
	-- upvalues: SkinColorSliderUtils (copy)
	local RangeById = SkinColorSliderUtils.getRangeById(p2, p3 or SkinColorSliderUtils.getDefaultRangeStructs())
	
	return if RangeById == nil then nil else SkinColorSliderUtils.getColorAtValueInRange(RangeById, 0.5)
end

function SkinColorSliderUtils.getFallbackSkinColorSelection(p2)
	-- upvalues: SkinColorSliderUtils (copy)
	local Entry = (p2 or SkinColorSliderUtils.getDefaultRangeStructs())[9]
	
	if Entry == nil then
		return nil, 0.5
	else
		return Entry.rangeId, 0.5
	end
end

function SkinColorSliderUtils.findRangeAndSliderValueForColor3(p2, List)
	-- upvalues: getDistanceAndScaleForRange (copy)
	local v4 = 10
	local v5 = 0
	local RangeId = nil
	
	for _, value in List do
		local DistanceAndScaleForRange, DistanceAndScaleForRange2 = getDistanceAndScaleForRange(value.range, p2)
		
		if DistanceAndScaleForRange < v4 then
			v4 = DistanceAndScaleForRange
			v5 = DistanceAndScaleForRange2
			RangeId = value.rangeId
		end
	end
	return RangeId, v5
end

return SkinColorSliderUtils