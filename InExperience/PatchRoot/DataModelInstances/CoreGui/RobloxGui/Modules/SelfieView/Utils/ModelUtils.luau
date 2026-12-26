-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local CollectionService = game:GetService("CollectionService")
local Config = {
	Accessory = "Accessory",
	CharacterMesh = "CharacterMesh",
	Decal = "Decal",
	MeshPart = "MeshPart",
	Pants = "Pants",
	Part = "Part",
	Shirt = "Shirt",
	ShirtGraphic = "ShirtGraphic",
	SpecialMesh = "SpecialMesh",
	SurfaceAppearance = "SurfaceAppearance"
}

local function findObjectOfNameAndTypeName(Name, ClassName, Object)
	if Object == nil then
		return nil
	end
	for _, Descendant in Object:GetDescendants() do
		if Descendant:IsA(ClassName) and Descendant.Name == Name then
			return Descendant
		end
	end
	return nil
end

local function getHead(Object)
	-- upvalues: findObjectOfNameAndTypeName (copy)
	if not Object then
		return nil
	end
	local Head = nil
	local FaceControls = if Object == nil then nil else Object:FindFirstChildWhichIsA("FaceControls", true)
	
	if FaceControls ~= nil and FaceControls.Parent and (FaceControls.Parent.ClassName == "MeshPart" or FaceControls.Parent.ClassName == "Part") then
		Head = FaceControls.Parent
	end
	if not Head then
		Head = findObjectOfNameAndTypeName("Head", "MeshPart", Object)
	end
	if not Head then
		Head = findObjectOfNameAndTypeName("Head", "Part", Object)
	end
	return Head
end

local function getAnimator(Object, Timeout: number)
	local Animator = nil
	local Humanoid1 = nil
	
	if Timeout > 0 then
		local Humanoid = Object:WaitForChild("Humanoid", Timeout)
		Humanoid1 = if Humanoid and Humanoid:IsA("Humanoid") then Humanoid else Object:FindFirstChildWhichIsA("Humanoid")
	else
		Humanoid1 = Object:FindFirstChildWhichIsA("Humanoid")
	end
	if Humanoid1 ~= nil then
		Animator = if Timeout > 0 then Humanoid1:WaitForChild("Animator", Timeout) else Humanoid1:FindFirstChild("Animator")
	end
	if Animator == nil then
		Animator = Object:FindFirstChildWhichIsA("Animator", true)
	end
	return Animator
end

local List = {
	"Head", "UpperTorso", "LowerTorso", "Torso", "LeftFoot", "LeftLowerLeg",
	"LeftUpperLeg", "RightFoot", "RightLowerLeg", "RightUpperLeg", "LeftHand",
	"LeftLowerArm", "LeftUpperArm", "RightHand", "RightLowerArm", "RightUpperArm"
}

local function removeChild(Object, ChildName) --[[ Line: 213 | Recovered 2 calls inlined by the compiler ]]
	local ChildName1 = Object:FindFirstChild(ChildName)
	
	if ChildName1 then
		ChildName1:Destroy()
	end
end

local Config1 = {
	Accessory = "Accessory",
	Animator = "Animator",
	Attachment = "Attachment",
	AnimationConstraint = "AnimationConstraint",
	BallSocketConstraint = "BallSocketConstraint",
	BodyColors = "BodyColors",
	Bone = "Bone",
	CharacterMesh = "CharacterMesh",
	Decal = "Decal",
	DigitsRigDescription = "DigitsRigDescription",
	FaceControls = "FaceControls",
	Humanoid = "Humanoid",
	HumanoidDescription = "HumanoidDescription",
	HumanoidRigDescription = "HumanoidRigDescription",
	MeshPart = "MeshPart",
	Motor6D = "Motor6D",
	NumberValue = "NumberValue",
	Pants = "Pants",
	Part = "Part",
	Shirt = "Shirt",
	ShirtGraphic = "ShirtGraphic",
	SpecialMesh = "SpecialMesh",
	StringValue = "StringValue",
	SurfaceAppearance = "SurfaceAppearance",
	Vector3Value = "Vector3Value",
	WrapTarget = "WrapTarget",
	Weld = "Weld",
	WrapLayer = "WrapLayer",
	WeldConstraint = "WeldConstraint",
	AccessoryWeld = "AccessoryWeld",
	PackageLink = "PackageLink",
	Folder = "Folder",
	RigidConstraint = "RigidConstraint",
	WrapTextureTransfer = "WrapTextureTransfer"
}

local function disableScripts(ScriptObject)
	-- upvalues: disableScripts (copy)
	for _, ScriptObject1 in ScriptObject:GetChildren() do
		if ScriptObject1:IsA("Script") then
			ScriptObject1.Disabled = true
			ScriptObject1.Parent = nil
		end
		disableScripts(ScriptObject1)
	end
end

local function removeUI(Object)
	-- upvalues: removeUI (copy)
	for _, Child in Object:GetChildren() do
		if Child:IsA("GuiObject") or Child:IsA("ScreenGui") or Child:IsA("BillboardGui") or Child:IsA("AdGui") or Child:IsA("SurfaceGui") then
			Child.Parent = nil
		end
		removeUI(Child)
	end
end

local function removeInstancesStrict(Object)
	-- upvalues: Config1 (copy), removeInstancesStrict (copy)
	for _, Child in Object:GetChildren() do
		if not Config1[Child.ClassName] then
			Child.Parent = nil
		end
		removeInstancesStrict(Child)
	end
end

return {
	getFaceControls = function(Object)
		if Object == nil then return end
		return (Object:FindFirstChildWhichIsA("FaceControls", true))
	end,
	getNeck = function(Object, Parent)
		if Object == nil or Parent == nil then
			return nil
		end
		local Descendants = Object:GetDescendants()
		
		for _, Motor in Descendants do
			if Motor:IsA("Motor6D") and (Motor.Part1 == Parent or Motor.Name == "Neck") then
				return Motor
			end
		end
		for _, AnimationConstraint in Descendants do
			if AnimationConstraint:IsA("AnimationConstraint") and AnimationConstraint.Parent == Parent and (AnimationConstraint.Attachment0 ~= nil and AnimationConstraint.Attachment0.Name == "NeckRigAttachment" or AnimationConstraint.Name == "Neck") then
				return AnimationConstraint
			end
		end
		return nil
	end,
	getHead = getHead,
	getAnimator = getAnimator,
	updateTransparency = function(Object, List1)
		-- upvalues: List (copy), CollectionService (copy)
		for _, Descendant in ipairs(Object:GetDescendants()) do
			if Descendant:IsA("Decal") then
				Descendant.Transparency = 0
			elseif not Descendant:IsA("MeshPart") then
				if Descendant:IsA("Part") then
					if Descendant.Parent and Descendant.Parent:IsA("Accessory") or table.find(List, Descendant.Name) then
						Descendant.Transparency = 0
					end
					if CollectionService:HasTag(Descendant, "__RBX__LOCKED_TRANSPARENT") then
						Descendant.Transparency = 1
					end
				end
			elseif Descendant.Parent and Descendant.Parent:IsA("Accessory") or table.find(List, Descendant.Name) then
				if table.find(List1, Descendant.MeshId) then
					Descendant.Transparency = List1[Descendant.MeshId]
				else
					List1[Descendant.MeshId] = Descendant.Transparency
				end
			end
		end
	end,
	shouldMarkCloneDirtyForDescendant = function(Object): boolean
		-- upvalues: Config (copy)
		if Object:IsA("MeshPart") or Object:IsA("Part") or Object:IsA("Decal") then
			if Object.Transparency < 1 then
				return true
			end
		elseif Config[Object.ClassName] then
			return true
		end
		return false
	end,
	resetPartOrientation = function(Object)
		for _, Motor in ipairs(Object:GetDescendants()) do
			if Motor:IsA("Motor6D") then
				Motor.C0 = CFrame.new(Motor.C0.Position)
				Motor.C1 = CFrame.new(Motor.C1.Position)
			end
		end
	end,
	removeScripts = function(Object)
		-- upvalues: removeChild (copy)
		removeChild(Object, "Animate")
		removeChild(Object, "Health")
		for _, ScriptObject in pairs(Object:GetDescendants()) do
			if ScriptObject:IsA("BaseScript") then
				ScriptObject:Destroy()
			end
		end
	end,
	removeTags = function(Object)
		-- upvalues: CollectionService (copy)
		for _, Tag in ipairs((CollectionService:GetTags(Object))) do
			if Tag ~= "NoFace" then
				CollectionService:RemoveTag(Object, Tag)
			end
		end
		for _, Descendant in ipairs(Object:GetDescendants()) do
			for _, Tag in ipairs((CollectionService:GetTags(Descendant))) do
				if Tag ~= "NoFace" then
					CollectionService:RemoveTag(Descendant, Tag)
				end
			end
		end
		local _ = CollectionService:GetTags(Object)
	end,
	sanitizeCharacter = function(p1)
		-- upvalues: removeInstancesStrict (copy)
		if p1 then
			removeInstancesStrict(p1)
		end
	end,
	isValidAvatar = function(p1): boolean
		-- upvalues: getAnimator (copy), getHead (copy)
		return if getAnimator(p1, 10) and getHead(p1) then true else false
	end,
	hasDynamicHead = function(Object): boolean
		return (if Object == nil then nil else Object:FindFirstChildWhichIsA("FaceControls", true)) ~= nil
	end
}