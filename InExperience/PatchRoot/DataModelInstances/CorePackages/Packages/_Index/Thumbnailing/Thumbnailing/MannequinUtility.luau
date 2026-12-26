-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local InsertService = game:GetService("InsertService")
local Set = { R6 = true, R15 = true, R15ArtistIntent = true }
local Module = {
	CharacterPartNames = {
		R6 = {
			HumanoidRootPart = true,
			Head = true,
			Torso = true,
			["Left Arm"] = true,
			["Left Leg"] = true,
			["Right Arm"] = true,
			["Right Leg"] = true,
			CharacterMesh = true
		},
		R15 = {
			HumanoidRootPart = true,
			Head = true,
			UpperTorso = true,
			LowerTorso = true,
			LeftUpperLeg = true,
			LeftLowerLeg = true,
			LeftFoot = true,
			RightUpperLeg = true,
			RightLowerLeg = true,
			RightFoot = true,
			LeftUpperArm = true,
			LeftLowerArm = true,
			LeftHand = true,
			RightUpperArm = true,
			RightLowerArm = true,
			RightHand = true
		}
	},
	R15PartNameToEnum = {
		Head = Enum.BodyPartR15.Head,
		UpperTorso = Enum.BodyPartR15.UpperTorso,
		LowerTorso = Enum.BodyPartR15.LowerTorso,
		LeftUpperLeg = Enum.BodyPartR15.LeftUpperLeg,
		LeftLowerLeg = Enum.BodyPartR15.LeftLowerLeg,
		LeftFoot = Enum.BodyPartR15.LeftFoot,
		RightUpperLeg = Enum.BodyPartR15.RightUpperLeg,
		RightLowerLeg = Enum.BodyPartR15.RightLowerLeg,
		RightFoot = Enum.BodyPartR15.RightFoot,
		LeftUpperArm = Enum.BodyPartR15.LeftUpperArm,
		LeftLowerArm = Enum.BodyPartR15.LeftLowerArm,
		LeftHand = Enum.BodyPartR15.LeftHand,
		RightUpperArm = Enum.BodyPartR15.RightUpperArm,
		RightLowerArm = Enum.BodyPartR15.RightLowerArm,
		RightHand = Enum.BodyPartR15.RightHand
	}
}
Module.CharacterPartNames.All = {}

for i, _ in pairs(Module.CharacterPartNames.R6) do
	Module.CharacterPartNames.All[i] = true
end
for i1, _ in pairs(Module.CharacterPartNames.R15) do
	Module.CharacterPartNames.All[i1] = true
end
local function loadMannequin(AssetPath, Enabled: boolean)
	-- upvalues: InsertService (copy)
	if Enabled == nil then
		Enabled = true
	end
	local LocalAsset = InsertService:LoadLocalAsset(AssetPath)
	local Humanoid = LocalAsset:FindFirstChild("Humanoid")
	assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	
	if Enabled then
		LocalAsset.Parent = workspace
	end
	return LocalAsset
end

function Module.LoadR15Mannequin(p1)
	-- upvalues: InsertService (copy)
	local Flag: boolean = p1
	
	if Flag == nil then
		Flag = true
	end
	local R15Rbxm = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15.rbxm")
	local Humanoid = R15Rbxm:FindFirstChild("Humanoid")
	assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	
	if Flag then
		R15Rbxm.Parent = workspace
	end
	return R15Rbxm
end

function Module.LoadR6Mannequin(p1)
	-- upvalues: InsertService (copy)
	local Flag: boolean = p1
	
	if Flag == nil then
		Flag = true
	end
	local R6Rbxm = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R6.rbxm")
	local Humanoid = R6Rbxm:FindFirstChild("Humanoid")
	assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	
	if Flag then
		R6Rbxm.Parent = workspace
	end
	return R6Rbxm
end

function Module.LoadRthroMannequin(p1)
	-- upvalues: InsertService (copy)
	local Flag: boolean = p1
	
	if Flag == nil then
		Flag = true
	end
	local RthroRbxm = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/Rthro.rbxm")
	local Humanoid = RthroRbxm:FindFirstChild("Humanoid")
	assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	
	if Flag then
		RthroRbxm.Parent = workspace
	end
	return RthroRbxm
end

function Module.LoadR15PlusMannequin(p1)
	-- upvalues: InsertService (copy)
	if game:GetEngineFeature("R15PlusMannequinContent") then
		local Flag: boolean = p1
		
		if Flag == nil then
			Flag = true
		end
		local R15PlusRbxm = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15-plus.rbxm")
		local Humanoid = R15PlusRbxm:FindFirstChild("Humanoid")
		assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		
		if Flag then
			R15PlusRbxm.Parent = workspace
		end
		return R15PlusRbxm
	else
		local Flag1: boolean = p1
		
		if Flag1 == nil then
			Flag1 = true
		end
		local R15Rbxm = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15.rbxm")
		local Humanoid = R15Rbxm:FindFirstChild("Humanoid")
		assert(Humanoid, "Assert Humanoid is not nil to silence type checker")
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		
		if Flag1 then
			R15Rbxm.Parent = workspace
		end
		return R15Rbxm
	end
end

function Module.LoadMannequinForScaleType(p1, p2)
	-- upvalues: Module (copy)
	if p1 == "Classic" then
		return Module.LoadR15Mannequin(p2)
	else
		return Module.LoadRthroMannequin(p2)
	end
end

function Module.AssertObjectsFormat(Folders)
	-- upvalues: Set (copy), Module (copy)
	local Flag = false
	
	for _, Folder in Folders do
		assert(Folder:IsA("Folder"), "object should always be a Folder")
		
		if Set[Folder.Name] then
			Flag = true
			
			for _, Child in Folder:GetChildren() do
				assert(Module.CharacterPartNames.All[Child.Name], string.format("Name of %s of Folder %s does not exist in CharacterParts", Child.Name, Folder.Name))
			end
		end
	end
	assert(Flag, "objects does not have at least one of R15ArtistIntent, R15, and R6 folders")
end

function Module.CreateBodyPartMannequin(List, p1)
	-- upvalues: Module (copy)
	local Flag = false
	local Flag1 = false
	local v1 = "Classic"
	Module.AssertObjectsFormat(List)
	
	for _, Value in List do
		if Value.Name == "R15" or Value.Name == "R15ArtistIntent" then
			Flag = true
			local AvatarPartScaleType = Value:FindFirstChild("AvatarPartScaleType", true)
			
			if not AvatarPartScaleType then break end
			v1 = AvatarPartScaleType.Value
			break
		end
	end
	for _, Value in List do
		if Value.Name == "R15ArtistIntent" then
			Flag1 = true
			break
		end
	end
	local MannequinForScaleType = if Flag then Module.LoadMannequinForScaleType(v1, p1) else Module.LoadR6Mannequin(p1)
	local Humanoid = MannequinForScaleType:FindFirstChildOfClass("Humanoid")
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	local BodyTypeScale = Humanoid:FindFirstChild("BodyTypeScale")
	
	if BodyTypeScale == nil then
		BodyTypeScale = Instance.new("NumberValue")
		BodyTypeScale.Name = "BodyTypeScale"
		BodyTypeScale.Value = 0
		BodyTypeScale.Parent = Humanoid
	end
	local BodyProportionScale = Humanoid:FindFirstChild("BodyProportionScale")
	
	if BodyProportionScale == nil then
		BodyProportionScale = Instance.new("NumberValue")
		BodyProportionScale.Name = "BodyProportionScale"
		BodyProportionScale.Value = 0
		BodyProportionScale.Parent = Humanoid
	end
	if v1 == "ProportionsNormal" then
		BodyTypeScale.Value = 1
		BodyProportionScale.Value = 0
	elseif v1 == "ProportionsSlender" then
		BodyTypeScale.Value = 1
		BodyProportionScale.Value = 1
	end
	return Flag, Flag1, MannequinForScaleType
end

function Module.SetupBodyPartMannequin(p2, p3, Parent, List, Url)
	-- upvalues: Module (copy)
	Module.AssertObjectsFormat(List)
	local Flag = false
	
	if Url then
		game:GetObjects(Url)[1].Parent = Parent
	end
	local function addFolderChildren(Object, List, List1)
		-- upvalues: Flag (ref), Parent (copy), Module (upval)
		for _, Part in pairs(Object:GetChildren()) do
			assert(Part:IsA("BasePart"), "Only BaseParts should be in Folders")
			
			if string.find(Part.Name, "Right") then
				Flag = true
			end
			Parent:FindFirstChild("Humanoid"):ReplaceBodyPartR15(Module.R15PartNameToEnum[Part.Name], Part)
			table.insert(List, Part.Name)
			table.insert(List1, Part)
		end
	end
	
	local R15ArtistIntent: string = if p2 and p3 then "R15ArtistIntent" else "R15"
	local T = {}
	local T1 = {}
	
	for _, Value in pairs(List) do
		if p2 and Value.Name == R15ArtistIntent or not p2 and Value.Name == "R6" then
			addFolderChildren(Value, T1, T)
		elseif not string.find(Value.Name, "R15") then
			Value.Parent = Parent
		end
	end
	if p2 then
		local HumanoidRootPart = Parent:FindFirstChild("HumanoidRootPart")
		Parent.PrimaryPart = HumanoidRootPart
		HumanoidRootPart.CFrame = CFrame.new(Vector3.new(0, 5, 0)) * CFrame.Angles(0, math.pi, 0)
		HumanoidRootPart.Anchored = true
		Parent:FindFirstChildOfClass("Humanoid"):BuildRigFromAttachments()
	end
	return Flag, T1
end

function Module.CreateHeadModel(p4)
	local Model = Instance.new("Model")
	p4.Name = "Head"
	p4.Parent = Model
	local Humanoid = Instance.new("Humanoid")
	Humanoid.RigType = Enum.HumanoidRigType.R15
	Humanoid.Parent = Model
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	
	return Model
end

return Module