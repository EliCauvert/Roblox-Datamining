-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local function fitKeypoints(Keypoints)
	local Keypoints1 = {}
	
	for _, Keypoint1 in Keypoints do
		local ClampedTime = math.clamp(Keypoint1.Time, 0, 1)
		local Value = Keypoint1.Value
		local Keypoint = Keypoints1[#Keypoints1]
		
		if Keypoint == nil then
			table.insert(Keypoints1, NumberSequenceKeypoint.new(0, Value))
		elseif Keypoint.Time < ClampedTime then
			table.insert(Keypoints1, NumberSequenceKeypoint.new(ClampedTime, Value))
		end
	end
	local Keypoint = Keypoints1[#Keypoints1]
	
	if Keypoint == nil then
		return {
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 1)
		}
	end
	if Keypoint.Time < 1 then
		table.insert(Keypoints1, NumberSequenceKeypoint.new(1, Keypoint.Value))
	end
	return Keypoints1
end

return {
	fittedGradientTransparency = function(Entry, p1, p2: number): NumberSequence?
		-- upvalues: fitKeypoints (copy)
		local A = 1 - p2
		local ClampedValue = math.clamp(A * Entry[1], 0, 1)
		local ClampedValue1 = math.clamp(A * Entry[2], 0, 1)
		local Entry1: number = Entry[3]
		
		if Entry1 < 1 then
			return nil
		end
		local v1 = if Entry1 < p1 then 1 else p1 / Entry1
		local B = (if ClampedValue > 0 then v1 * (ClampedValue + 1) else 0) + (if ClampedValue1 > 0 then v1 * (ClampedValue1 + 1) else 0)
		
		if B > 1 then
			v1 /= B
		end
		local Keypoints = {}
		
		if ClampedValue > 0 then
			table.insert(Keypoints, NumberSequenceKeypoint.new(0, 1 - ClampedValue))
			table.insert(Keypoints, NumberSequenceKeypoint.new(v1, 1 - ClampedValue))
			table.insert(Keypoints, NumberSequenceKeypoint.new(v1 + v1 * ClampedValue, 1))
		else
			table.insert(Keypoints, NumberSequenceKeypoint.new(0, 1))
		end
		if ClampedValue1 > 0 then
			table.insert(Keypoints, NumberSequenceKeypoint.new(1 - v1 * ClampedValue1 - v1, 1))
			table.insert(Keypoints, NumberSequenceKeypoint.new(1 - v1, 1 - ClampedValue1))
			table.insert(Keypoints, NumberSequenceKeypoint.new(1, 1 - ClampedValue1))
		else
			table.insert(Keypoints, NumberSequenceKeypoint.new(1, 1))
		end
		return NumberSequence.new((fitKeypoints(Keypoints)))
	end
}