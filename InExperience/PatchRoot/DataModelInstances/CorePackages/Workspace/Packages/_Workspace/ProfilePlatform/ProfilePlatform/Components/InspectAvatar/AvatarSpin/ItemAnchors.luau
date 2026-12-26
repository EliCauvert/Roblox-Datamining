-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.0ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Parent.AvatarExperienceInspectAndBuy)
local _ = require(ProfilePlatform.Common.Types)

local function facing(Normal, FullDegrees, ZeroDegrees, p1)
	return {
		normal = Normal,
		fullDegrees = FullDegrees,
		zeroDegrees = ZeroDegrees,
		weight = p1 or 1
	}
end

local Config = {
	normal = Vector3.new(0, 0, -1),
	fullDegrees = 55,
	zeroDegrees = 86,
	weight = 1
}
local Config1 = {
	normal = Vector3.new(0, 0, 1),
	fullDegrees = 55,
	zeroDegrees = 86,
	weight = 1
}
local Config2 = {
	normal = nil,
	fullDegrees = 0,
	zeroDegrees = 180,
	weight = 1
}
local Data = {
	FaceFrontAttachment = { Config },
	FaceCenterAttachment = { Config },
	NeckAttachment = { Config },
	BodyFrontAttachment = { Config },
	WaistFrontAttachment = { Config },
	LeftCollarAttachment = { Config },
	RightCollarAttachment = { Config },
	BodyBackAttachment = {
		{
			normal = Vector3.new(0, 0, 1),
			fullDegrees = 65,
			zeroDegrees = 100,
			weight = 1
		}
	},
	WaistBackAttachment = {
		{
			normal = Vector3.new(0, 0, 1),
			fullDegrees = 65,
			zeroDegrees = 100,
			weight = 1
		}
	},
	LeftShoulderAttachment = {
		{
			normal = Vector3.new(-1, 0, 0),
			fullDegrees = 65,
			zeroDegrees = 100,
			weight = 1
		},
		{
			normal = Vector3.new(0, 0, -1),
			fullDegrees = 35,
			zeroDegrees = 75,
			weight = 0.85
		}
	},
	RightShoulderAttachment = {
		{
			normal = Vector3.new(1, 0, 0),
			fullDegrees = 65,
			zeroDegrees = 100,
			weight = 1
		},
		{
			normal = Vector3.new(0, 0, -1),
			fullDegrees = 35,
			zeroDegrees = 75,
			weight = 0.85
		}
	}
}
local Character = {
	TShirt = Enum.AvatarAssetType.TShirt.Value,
	Shirt = Enum.AvatarAssetType.Shirt.Value,
	Pants = Enum.AvatarAssetType.Pants.Value,
	Head = Enum.AvatarAssetType.Head.Value,
	Face = Enum.AvatarAssetType.Face.Value,
	DynamicHead = Enum.AvatarAssetType.DynamicHead.Value,
	Gear = Enum.AvatarAssetType.Gear.Value
}
local Map = {
	[Character.TShirt] = "GraphicTShirt",
	[Character.Shirt] = "Shirt",
	[Character.Pants] = "Pants",
	[Character.Head] = "Head",
	[Character.DynamicHead] = "Head",
	[Character.Face] = "Face"
}
local Config3 = {
	head = { "Head" },
	torso = { "UpperTorso", "Torso" },
	legs = { "LeftUpperLeg", "Left Leg" },
	leftFoot = { "LeftFoot", "Left Leg" },
	rightFoot = { "RightFoot", "Right Leg" }
}
local Config4 = {
	torso = {
		UpperTorso = true,
		LowerTorso = true,
		LeftUpperArm = true,
		LeftLowerArm = true,
		LeftHand = true,
		RightUpperArm = true,
		RightLowerArm = true,
		RightHand = true,
		Torso = true,
		["Left Arm"] = true,
		["Right Arm"] = true
	},
	legs = {
		LowerTorso = true,
		LeftUpperLeg = true,
		LeftLowerLeg = true,
		LeftFoot = true,
		RightUpperLeg = true,
		RightLowerLeg = true,
		RightFoot = true,
		["Left Leg"] = true,
		["Right Leg"] = true
	}
}
local Set = { UpperTorso = true, Torso = true }

local function markFrontOnly(List) --[[ Line: 139 | Recovered 3 calls inlined by the compiler ]]
	for _, Value in List do
		Value.frontOnly = true
	end
	return List
end

local function findBodyPart(Object, p1)
	-- upvalues: Config3 (copy)
	local Child = nil
	for _, ChildName in Config3[p1] do
		Child = Object:FindFirstChild(ChildName)
		
		if Child and Child:IsA("BasePart") then
			return Child
		end
	end
	return nil
end

local function surfaceAnchors(Part, List, Head, Head1)
	local List1 = {}
	
	for _, Value in List do
		local Normal = Value.normal
		table.insert(List1, {
			part = Part,
			offset = Vector3.new(0, 0, Normal.Z * (Part.Size.Z / 2 + 0.05)),
			normal = Normal,
			fullDegrees = Value.fullDegrees,
			zeroDegrees = Value.zeroDegrees,
			weight = Value.weight,
			target = Head,
			covers = Head1
		})
	end
	return List1
end

local function regionAnchors(p2, p3, p4, Accessory, p5) --[[ Line: 180 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: findBodyPart (copy), surfaceAnchors (copy), Config4 (copy)
	local BodyPart = findBodyPart(p2, p3)
	
	return if BodyPart then surfaceAnchors(BodyPart, p4, Accessory or BodyPart, p5 or Config4[p3]) else {}
end

local Map1 = {
	[Enum.AccessoryType.Jacket] = "torso",
	[Enum.AccessoryType.Sweater] = "torso",
	[Enum.AccessoryType.TShirt] = "torso",
	[Enum.AccessoryType.Shirt] = "torso",
	[Enum.AccessoryType.Pants] = "legs",
	[Enum.AccessoryType.Shorts] = "legs",
	[Enum.AccessoryType.DressSkirt] = "legs",
	[Enum.AccessoryType.LeftShoe] = "leftFoot",
	[Enum.AccessoryType.RightShoe] = "rightFoot",
	[Enum.AccessoryType.Eyebrow] = "head",
	[Enum.AccessoryType.Eyelash] = "head"
}
local Map2 = {
	[Enum.AccessoryType.TShirt] = {
		UpperTorso = true,
		LowerTorso = true,
		LeftUpperArm = true,
		RightUpperArm = true
	}
}

local function accessoryAnchors(p2, Accessory: Accessory)
	-- upvalues: Map1 (copy), Config (copy), findBodyPart (copy), surfaceAnchors (copy), Config4 (copy), Map2 (copy), Config1 (copy), Data (copy), Config2 (copy), markFrontOnly (copy), regionAnchors (copy)
	local Handle = Accessory:FindFirstChild("Handle")
	
	if not Handle or not Handle:IsA("BasePart") then
		return {}
	end
	if Handle:FindFirstChildWhichIsA("WrapLayer") and Accessory:IsA("Accessory") then
		local Entry = Map1[Accessory.AccessoryType]
		
		if Entry then
			if Entry ~= "head" then
				local Entry1 = Map2[Accessory.AccessoryType]
				local List2 = { Config, Config1 }
				
				return regionAnchors(p2, Entry, List2, Accessory, Entry1)
			end
			local List1 = { Config }
			local BodyPart = findBodyPart(p2, Entry)
			local SurfaceAnchorsResult = if BodyPart then surfaceAnchors(BodyPart, List1, Accessory or BodyPart, Config4[Entry]) else {}
			return markFrontOnly(SurfaceAnchorsResult)
		end
	end
	local Attachment = Handle:FindFirstChildWhichIsA("Attachment")
	local Entry = (if Attachment then Data[Attachment.Name] else nil) or { Config2 }
	local SpecialMesh = Handle:FindFirstChildWhichIsA("SpecialMesh")
	local Offset = if SpecialMesh then SpecialMesh.Offset else Vector3.new(0, 0, 0)
	local List = {}
	
	for _, Value in Entry do
		table.insert(List, {
			part = Handle,
			offset = Offset,
			normal = Value.normal,
			fullDegrees = Value.fullDegrees,
			zeroDegrees = Value.zeroDegrees,
			weight = Value.weight,
			target = Accessory
		})
	end
	return List
end

local Module = {
	findAppliedAccessory = function(Object, AssetId)
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription")
		
		if not HumanoidDescription then
			return nil
		end
		local Result = nil
		for _, AccessoryDescription in HumanoidDescription:GetChildren() do
			if AccessoryDescription:IsA("AccessoryDescription") and AccessoryDescription.AssetId == AssetId then
				local Success
				Success, Result = pcall(function()
					-- upvalues: AccessoryDescription (copy)
					return AccessoryDescription:GetAppliedInstance()
				end)
				
				if Success and Result then
					return Result
				end
			end
		end
		return nil
	end
}

local function anchorsForAsset(Object, Number, Number1, Callback)
	-- upvalues: accessoryAnchors (copy), Character (copy), Config (copy), Config1 (copy), findBodyPart (copy), surfaceAnchors (copy), Config4 (copy), Set (copy), Config2 (copy), markFrontOnly (copy)
	local CallbackResult = Callback(Number)
	
	if CallbackResult then
		return (accessoryAnchors(Object, CallbackResult))
	end
	if Number1 == Character.Shirt then
		local List = { Config, Config1 }
		local Torso = findBodyPart(Object, "torso")
		
		return if Torso then surfaceAnchors(Torso, List, Torso, Config4.torso) else {}
	end
	if Number1 == Character.TShirt then
		local List = { Config }
		local Torso = findBodyPart(Object, "torso")
		local SurfaceAnchorsResult = if Torso then surfaceAnchors(Torso, List, Torso, Set or Config4.torso) else {}
		return markFrontOnly(SurfaceAnchorsResult)
	else
		if Number1 == Character.Pants then
			local List = { Config, Config1 }
			local Legs = findBodyPart(Object, "legs")
			
			return if Legs then surfaceAnchors(Legs, List, Legs, Config4.legs) else {}
		end
		if Number1 == Character.Face then
			local List = { Config }
			local Head = findBodyPart(Object, "head")
			local SurfaceAnchorsResult = if Head then surfaceAnchors(Head, List, Head, Config4.head) else {}
			return markFrontOnly(SurfaceAnchorsResult)
		else
			if Number1 == Character.Head or Number1 == Character.DynamicHead then
				local List = { Config }
				local Head = findBodyPart(Object, "head")
				
				return if Head then surfaceAnchors(Head, List, Head, Config4.head) else {}
			end
			if Number1 == Character.Gear then
				local Tool = Object:FindFirstChildOfClass("Tool")
				local Handle = Tool and Tool:FindFirstChild("Handle")
				
				if Tool and Handle and Handle:IsA("BasePart") then
					return {
						{
							offset = Vector3.new(0, 0, 0),
							normal = nil,
							weight = 1,
							part = Handle,
							fullDegrees = Config2.fullDegrees,
							zeroDegrees = Config2.zeroDegrees,
							target = Tool
						}
					}
				end
			end
			return {}
		end
	end
end

local function isBundlePartWorn(Object, Number, Number1): boolean --[[ Line: 317 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy)
	local Entry = if Number1 then Map[Number1] else nil
	
	if Entry then
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription")
		
		return HumanoidDescription ~= nil and HumanoidDescription[Entry] == Number
	else
		return true
	end
end

function Module.resolve(p3, List, p4)
	-- upvalues: Module (copy), Map (copy), anchorsForAsset (copy), isBundlePartWorn (copy)
	local p5 = p4 or function(p6)
		-- upvalues: Module (upval), p3 (copy)
		return Module.findAppliedAccessory(p3, p6)
	end
	local List1 = {}
	
	for _, Value in List do
		local Id = Value.id
		local Number: number? = tonumber(Id)
		
		if Id and Number then
			local Anchors = {}
			
			if Value.itemType == "Bundle" then
				for _, Value1 in Value.assetsInBundle or {} do
					local Number1: number? = tonumber(Value1.id)
					local Number11: number? = tonumber(Value1.assetType)
					
					if Number1 then
						local IsBundlePartWorn: boolean = isBundlePartWorn(p3, Number1, Number11)
						if IsBundlePartWorn then
							for _, Value11 in anchorsForAsset(p3, Number1, Number11, p5) do
								table.insert(Anchors, Value11)
							end
						end
					end
				end
			else
				Anchors = anchorsForAsset(p3, Number, tonumber(Value.itemSubType), p5)
			end
			if #Anchors > 0 then
				table.insert(List1, { itemId = Id, anchors = Anchors })
			end
		end
	end
	return List1
end

return Module