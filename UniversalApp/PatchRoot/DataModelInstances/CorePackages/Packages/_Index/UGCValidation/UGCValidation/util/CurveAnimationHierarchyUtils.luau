-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AssetCalculatorModule = require(script.Parent.Parent.util.AssetCalculator)
local BodyPartsToParents = nil
local Module = {
	getBodyPartToParentMap = function()
		-- upvalues: BodyPartsToParents (ref), AssetCalculatorModule (copy)
		if not BodyPartsToParents then
			BodyPartsToParents = AssetCalculatorModule.getBodyPartsToParents()
		end
		return BodyPartsToParents
	end,
	humanoidRootPartName = "HumanoidRootPart",
	FaceControlsName = "FaceControls",
	folderHasAnimationTracks = function(Object)
		local Position = Object:FindFirstChild("Position")
		local Rotation = Object:FindFirstChild("Rotation")
		
		return if Position == nil then Rotation ~= nil and (Rotation:IsA("EulerRotationCurve") or Rotation:IsA("RotationCurve")) else Position:IsA("Vector3Curve") or Rotation ~= nil and (Rotation:IsA("EulerRotationCurve") or Rotation:IsA("RotationCurve"))
	end
}

function Module.isBodyPartFolderNameValid(Name): boolean
	-- upvalues: Module (copy)
	return Module.getBodyPartToParentMap()[Name] ~= nil or Name == Module.humanoidRootPartName
end

function Module.getBodyPartFolderRoot(Object)
	-- upvalues: Module (copy)
	for _, Folder in Object:GetChildren() do
		if Folder:IsA("Folder") and Module.isBodyPartFolderNameValid(Folder.Name) then
			return Folder
		end
	end
	return nil
end

function Module.areChildrenAcceptable(Object, List): boolean
	if not Object then
		return true
	end
	local function findAndRemoveMatching(p1): boolean
		-- upvalues: List (copy)
		for i, Value in List do
			if Value.ClassName == p1.ClassName and Value.Name == p1.Name then
				table.remove(List, i)
				
				return true
			end
		end
		return false
	end
	
	for _, Child in Object:GetChildren() do
		if not findAndRemoveMatching(Child) then
			return false
		end
	end
	return true
end

function Module.calculateAcceptableChildBodyPartFolders(p2)
	-- upvalues: Module (copy)
	local List = {}
	
	for Name, Value in Module.getBodyPartToParentMap() do
		if Value == p2 then
			table.insert(List, { ClassName = "Folder", Name = Name })
		end
	end
	return List
end

function Module.calculateAcceptableCurveChildrenArray()
	return {
		{ ClassName = "FloatCurve", Name = "X" },
		{ ClassName = "FloatCurve", Name = "Y" },
		{ ClassName = "FloatCurve", Name = "Z" }
	}
end

function Module.containsGrandChildren(Object): boolean
	if Object then
		local Count = #Object:GetDescendants()
		
		return #Object:GetChildren() < Count
	else
		return false
	end
end

return Module