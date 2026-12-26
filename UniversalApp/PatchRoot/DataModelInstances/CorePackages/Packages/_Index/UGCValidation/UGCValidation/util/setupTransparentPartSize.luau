-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local AssetTraversalUtilsModule = require(Parent.util.AssetTraversalUtils)
local ConstantsInterfaceModule = require(Parent.ConstantsInterface)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local GetAttachmentCFrameInPartSpaceModule = require(Parent.util.getAttachmentCFrameInPartSpace)

return function(p1, Object, p2, AssetType, p3): boolean
	-- upvalues: AssetTraversalUtilsModule (copy), ConstantsInterfaceModule (copy), R15plusUtilsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy)
	local T = {}
	
	if Enum.AssetType.DynamicHead == AssetType then
		AssetTraversalUtilsModule.calculateBounds(AssetType, p2, CFrame.new(), T, p3)
		p1.CFrame = CFrame.new()
		Object.CFrame = CFrame.new()
		p1.Size = Object.Size
	else
		local AssetHierarchyEntry = AssetTraversalUtilsModule.assetHierarchy[AssetType]
		AssetTraversalUtilsModule.traverseHierarchy(nil, p2, AssetType, nil, CFrame.new(), AssetHierarchyEntry.root, AssetHierarchyEntry, T, p3)
		
		local function moveParts(Object, ChildName, ScaledInverted, ChildName1, p4)
			-- upvalues: ConstantsInterfaceModule (upval), AssetType (copy), R15plusUtilsModule (upval), GetAttachmentCFrameInPartSpaceModule (upval), moveParts (copy)
			local ChildName2 = Object:FindFirstChild(ChildName1)
			local ScaledInverted1 = ScaledInverted
			
			if ChildName then
				local ChildName3 = Object:FindFirstChild(ChildName)
				local RigAttachmentToParent = ConstantsInterfaceModule.getRigAttachmentToParent(AssetType, ChildName1)
				local RigAttachmentToParent1 = ChildName3:FindFirstChild(RigAttachmentToParent, R15plusUtilsModule.checkFlagEnabledForAllowHrd())
				local RigAttachmentToParent2 = ChildName2:FindFirstChild(RigAttachmentToParent, R15plusUtilsModule.checkFlagEnabledForAllowHrd())
				ScaledInverted1 = ScaledInverted1 * GetAttachmentCFrameInPartSpaceModule(RigAttachmentToParent1) * GetAttachmentCFrameInPartSpaceModule(RigAttachmentToParent2):Inverse()
			end
			ChildName2.CFrame = ScaledInverted1
			
			if p4.children then
				for i, Child in p4.children do
					moveParts(Object, ChildName1, ScaledInverted1, i, Child)
				end
			end
		end
		
		local Root = AssetHierarchyEntry.root
		local _CFrame = CFrame.new()
		Object:FindFirstChild(Root).CFrame = _CFrame
		
		if AssetHierarchyEntry.children then
			for i, Child in AssetHierarchyEntry.children do
				moveParts(Object, Root, _CFrame, i, Child)
			end
		end
		local _ = Vector3.new()
		local _ = Vector3.new()
		local MaxOverall = if T.maxOverall then T.maxOverall else Vector3.new()
		local MinOverall = if T.minOverall then T.minOverall else Vector3.new()
		
		if T.minOverall == nil or T.maxOverall == nil then
			return false
		end
		p1.Size = Vector3.new(MaxOverall.X - MinOverall.X, MaxOverall.Y - MinOverall.Y, MaxOverall.Z - MinOverall.Z)
		p1.Position = Vector3.new(MinOverall.X + p1.Size.X / 2, MinOverall.Y + p1.Size.Y / 2, MinOverall.Z + p1.Size.Z / 2)
	end
	return true
end