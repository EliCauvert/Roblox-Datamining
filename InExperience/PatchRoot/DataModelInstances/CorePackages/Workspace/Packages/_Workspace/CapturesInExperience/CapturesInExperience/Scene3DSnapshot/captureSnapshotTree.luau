-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local SelectSnapshotSourcesModule = require(script.Parent.selectSnapshotSources)
local CaptureServiceModule = require(script.Parent.Parent.Services.CaptureService)

local function snapToVoxelGrid(Position): Vector3 --[[ Line: 64 | Recovered 1 call inlined by the compiler ]]
	return (Vector3.new(math.floor(Position.X / 4) * 4, math.floor(Position.Y / 4) * 4, math.floor(Position.Z / 4) * 4))
end

local function getAppliedDescription(Object) --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if Humanoid == nil then
		return nil
	else
		local Success, Result = pcall(function()
			-- upvalues: Humanoid (copy)
			return Humanoid:GetAppliedDescription()
		end)
		
		return if Success then Result else nil
	end
end

local function freeze(Object)
	if Object:IsA("Sound") or Object:IsA("AudioPlayer") or Object:IsA("Explosion") then
		Object:Destroy()
		
		return
	end
	if Object:IsA("BasePart") then
		Object.Anchored = true
		
		return
	end
	if Object:IsA("VideoFrame") then
		Object.Playing = false
	end
end

return {
	HEADER_NAME = "SnapshotHeader",
	AVATAR_DESCRIPTION_NAME = "Scene3DInspectDescription",
	captureSnapshotTree = function(p1)
		-- upvalues: Workspace (copy), Players (copy), SelectSnapshotSourcesModule (copy), CaptureServiceModule (copy), freeze (copy), getAppliedDescription (copy), snapToVoxelGrid (copy)
		local p2 = p1 or {}
		local Camera = p2.camera or Workspace.CurrentCamera
		
		if Camera == nil then
			return nil
		end
		local LocalPlayer = Players.LocalPlayer
		local LocalCharacter = p2.localCharacter or (if LocalPlayer == nil then nil else LocalPlayer.Character)
		local MaxDepth = p2.maxDepth or 800
		local FovMargin = p2.fovMargin or 25
		local CameraCFrame = Camera.CFrame
		local FieldOfView = Camera.FieldOfView
		local XRatio = Camera.ViewportSize.X / math.max(Camera.ViewportSize.Y, 1)
		local SelectSnapshotSourcesModuleResult = SelectSnapshotSourcesModule({
			nearRadius = 30,
			root = p2.sceneRoot or Workspace,
			cameraCFrame = CameraCFrame,
			fieldOfView = FieldOfView,
			aspect = XRatio,
			maxDepth = MaxDepth,
			fovMargin = FovMargin,
			localCharacter = LocalCharacter
		})
		
		if #SelectSnapshotSourcesModuleResult.looseParts == 0 and #SelectSnapshotSourcesModuleResult.characters == 0 then
			return nil
		end
		local SnapshotHeader = Instance.new("Configuration")
		SnapshotHeader.Name = "SnapshotHeader"
		local Position = CameraCFrame.Position
		SnapshotHeader:SetAttribute("PresentationOrigin", snapToVoxelGrid(Position))
		SnapshotHeader:SetAttribute("SelectionCameraCFrame", CameraCFrame)
		SnapshotHeader:SetAttribute("SelectionFovDeg", FieldOfView)
		SnapshotHeader:SetAttribute("SelectionAspect", XRatio)
		SnapshotHeader:SetAttribute("SelectionFovMarginDeg", FovMargin)
		SnapshotHeader:SetAttribute("SelectionMaxDepth", MaxDepth)
		SnapshotHeader:SetAttribute("SelectionNearRadius", 30)
		local Copy = table.clone(SelectSnapshotSourcesModuleResult.looseParts)
		local A = #Copy + 1
		
		for _, Character1 in SelectSnapshotSourcesModuleResult.characters do
			table.insert(Copy, Character1)
		end
		table.insert(Copy, SnapshotHeader)
		local Success, Result = pcall(function()
			-- upvalues: CaptureServiceModule (upval), Copy (copy)
			return CaptureServiceModule:CloneForSnapshot(Copy, true)
		end)
		SnapshotHeader:Destroy()
		
		if not Success then
			warn("CloneForSnapshot failed with error:", Result)
			
			return nil
		end
		local Roots = Result:GetRoots()
		
		for _, Root in Roots do
			for _, Descendant in Root:GetDescendants() do
				freeze(Descendant)
			end
			freeze(Root)
		end
		for i, Character in SelectSnapshotSourcesModuleResult.characters do
			local Root = Roots[A + i - 1]
			
			if Root ~= nil and Root.ClassName == Character.ClassName and Root.Name == Character.Name then
				local Scene3DInspectDescription = getAppliedDescription(Character)
				if Scene3DInspectDescription ~= nil then
					Scene3DInspectDescription.Name = "Scene3DInspectDescription"
					Scene3DInspectDescription.Parent = Root
				end
			end
		end
		return Result
	end
}