-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local CurveAnimationHierarchyUtilsModule = require(script.Parent.Parent.util.CurveAnimationHierarchyUtils)

local function hasFloatCurveKeys(Position): boolean
	for _, FloatCurve in Position:GetChildren() do
		if FloatCurve:IsA("FloatCurve") and #FloatCurve:GetKeys() > 0 then
			return true
		end
	end
	return false
end

local function rotationCurveHasKeys(Object)
	-- upvalues: hasFloatCurveKeys (copy)
	return if Object:IsA("EulerRotationCurve") then hasFloatCurveKeys(Object) elseif Object:IsA("RotationCurve") then Object:GetNumberOfKeys() > 0 else false
end

local function folderHasTracks(Object)
	-- upvalues: hasFloatCurveKeys (copy)
	local Position = Object:FindFirstChild("Position")
	local Rotation = Object:FindFirstChild("Rotation")
	local HasFloatCurveKeys = if Position == nil or not Position:IsA("Vector3Curve") then nil else hasFloatCurveKeys(Position)
	
	if not HasFloatCurveKeys then
		HasFloatCurveKeys = false
		
		if Rotation ~= nil then
			if Rotation:IsA("EulerRotationCurve") then
				return (hasFloatCurveKeys(Rotation))
			end
			if Rotation:IsA("RotationCurve") then
				return Rotation:GetNumberOfKeys() > 0
			end
			HasFloatCurveKeys = false
		end
	end
	return HasFloatCurveKeys
end

local function subtreeHasTracks(Folder): boolean
	-- upvalues: folderHasTracks (copy)
	if folderHasTracks(Folder) then
		return true
	end
	for _, Folder1 in Folder:GetDescendants() do
		if Folder1:IsA("Folder") and folderHasTracks(Folder1) then
			return true
		end
	end
	return false
end

local function getFolderRoot(Object)
	for _, Folder in Object:GetChildren() do
		if Folder:IsA("Folder") then
			return Folder
		end
	end
	return nil
end

local function getAnimLength(Object)
	local Time = 0
	
	for _, Descendant in Object:GetDescendants() do
		if not Descendant:IsA("FloatCurve") then
			if Descendant:IsA("RotationCurve") then
				local NumberOfKeys: number = Descendant:GetNumberOfKeys()
				
				if NumberOfKeys > 0 then
					local KeyAtIndex = Descendant:GetKeyAtIndex(NumberOfKeys)
					
					if Time < KeyAtIndex.Time then
						Time = KeyAtIndex.Time
					end
					continue
				end
				continue
			end
			continue
		end
		for _, Key in Descendant:GetKeys() do
			if Time < Key.Time then
				Time = Key.Time
			end
		end
	end
	return Time
end

local function samplePosition(Object, Time)
	local Position = Object:FindFirstChild("Position")
	
	if Position and Position:IsA("Vector3Curve") then
		local X = Position:FindFirstChild("X")
		local Y = Position:FindFirstChild("Y")
		local Z = Position:FindFirstChild("Z")
		
		return (Vector3.new(if X and X:IsA("FloatCurve") then X:GetValueAtTime(Time) else 0, if Y and Y:IsA("FloatCurve") then Y:GetValueAtTime(Time) else 0, if Z and Z:IsA("FloatCurve") then Z:GetValueAtTime(Time) else 0))
	else
		return Vector3.new(0, 0, 0)
	end
end

local function sampleRotation(Object, p1)
	local Rotation = Object:FindFirstChild("Rotation")
	
	if not Rotation then
		return CFrame.new()
	elseif Rotation:IsA("EulerRotationCurve") then
		return Rotation:GetRotationAtTime(p1)
	elseif Rotation:IsA("RotationCurve") then
		return Rotation:GetRotationAtTime(p1)
	else
		return CFrame.new()
	end
end

local function buildPoseAtTime(Folder, Smallest, p1)
	-- upvalues: samplePosition (copy), sampleRotation (copy), CurveAnimationHierarchyUtilsModule (copy), subtreeHasTracks (copy), buildPoseAtTime (copy)
	local Pose = Instance.new("Pose")
	Pose.Name = Folder.Name
	Pose.Weight = 1
	local SamplePositionResult = samplePosition(Folder, Smallest)
	Pose.CFrame = sampleRotation(Folder, Smallest) + SamplePositionResult
	local T = {}
	
	for _, Folder1 in Folder:GetChildren() do
		if Folder1:IsA("Folder") and not p1[Folder1.Name] and (CurveAnimationHierarchyUtilsModule.isBodyPartFolderNameValid(Folder1.Name) or Folder1.Name == CurveAnimationHierarchyUtilsModule.humanoidRootPartName or subtreeHasTracks(Folder1)) then
			p1[Folder1.Name] = true
			buildPoseAtTime(Folder1, Smallest, p1).Parent = Pose
			T[Folder1.Name] = true
		end
	end
	for _, Value in CurveAnimationHierarchyUtilsModule.calculateAcceptableChildBodyPartFolders(Folder.Name) do
		local Name = Value.Name
		
		if Name and not T[Name] and not p1[Name] then
			p1[Name] = true
			local Pose1 = Instance.new("Pose")
			Pose1.Name = Name
			Pose1.CFrame = CFrame.new()
			Pose1.Weight = 1
			Pose1.Parent = Pose
			T[Name] = true
		end
	end
	return Pose
end

return function(Object, p2)
	-- upvalues: getAnimLength (copy), buildPoseAtTime (copy)
	local p3 = p2 or 1 / 24
	local v1 = nil
	
	for _, Folder in Object:GetChildren() do
		if Folder:IsA("Folder") then
			v1 = Folder
			break
		end
	end
	if not v1 then
		warn("[buildEmoteKeyframeSequenceFromCurveAnim]: no folder root found in CurveAnimation")
		
		return Instance.new("KeyframeSequence")
	end
	local AnimLength: number = getAnimLength(v1)
	
	if AnimLength <= 0 then
		warn("[buildEmoteKeyframeSequenceFromCurveAnim]: animation has no keyframes")
		
		return Instance.new("KeyframeSequence")
	end
	local EmoteAnimation = Instance.new("KeyframeSequence")
	EmoteAnimation.Name = "EmoteAnimation"
	local Total = 0
	while Total <= AnimLength + p3 * 0.5 do
		local Smallest = math.min(Total, AnimLength)
		local Keyframe = Instance.new("Keyframe")
		Keyframe.Time = Smallest
		buildPoseAtTime(v1, Smallest, { [v1.Name] = true }).Parent = Keyframe
		Keyframe.Parent = EmoteAnimation
		Total += p3
	end
	return EmoteAnimation
end