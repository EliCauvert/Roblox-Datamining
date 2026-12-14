local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local SelectSnapshotSourcesModule = require(script.Parent.selectSnapshotSources)
local FFlagCapturesInExpScene3DSnapshotExperienceGuiModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotExperienceGui)
local FFlagCapturesInExpScene3DSnapshotAdornedGuisModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotAdornedGuis)
local FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboards)
local CaptureServiceModule = require(Parent.Services.CaptureService)

local function _(Vector): Vector3
	return (Vector3.new(math.floor(Vector.X / 4) * 4, math.floor(Vector.Y / 4) * 4, math.floor(Vector.Z / 4) * 4))
end

local _ = function(Object)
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

local _ = function(Object)
	if Object:IsA("BillboardGui") then
		Object:Destroy()
		
		return
	end
	if Object:IsA("Humanoid") then
		Object.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	end
end

local function collectScreenGuis(Object, List)
	-- upvalues: collectScreenGuis (copy)
	for _, child in Object:GetChildren() do
		if child:IsA("ScreenGui") then
			if child.Enabled then
				table.insert(List, child)
			end
		elseif child:IsA("Folder") then
			collectScreenGuis(child, List)
		end
	end
end

local function experienceScreenGuis(ExperienceGuiRoot)
	-- upvalues: collectScreenGuis (copy)
	local List = {}
	
	if ExperienceGuiRoot == nil then
		return List
	end
	collectScreenGuis(ExperienceGuiRoot, List)
	local t = {}
	
	for i, value in List do
		t[value] = i
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: t (copy)
		return if A.DisplayOrder == B.DisplayOrder then t[A] < t[B] else A.DisplayOrder < B.DisplayOrder
	end)
	
	return List
end

local _ = function(Parent, p1)
	local Parent1 = Parent
	local v1 = nil
	while Parent1 ~= nil do
		v1 = p1[Parent1]
		
		if v1 ~= nil then
			return v1, Parent1
		end
		Parent1 = Parent1.Parent
	end
	return nil, nil
end

local function pathFromSource(p2, Adornee)
	local List = {}
	local Adornee1 = Adornee
	while Adornee1 ~= p2 do
		local Parent = Adornee1.Parent
		local Ordinal = 0
		
		for _, child in Parent:GetChildren() do
			if child.Name == Adornee1.Name and child.ClassName == Adornee1.ClassName then
				Ordinal += 1
			end
			if child == Adornee1 then break end
		end
		table.insert(List, 1, {
			name = Adornee1.Name,
			className = Adornee1.ClassName,
			ordinal = Ordinal
		})
		Adornee1 = Parent
	end
	return List
end

local function resolvePath(p3, Path)
	local Object = p3
	local v2 = nil
	
	for _, value in Path do
		local Count = 0
		v2 = nil
		
		for _, child in Object:GetChildren() do
			if child.Name == value.name and child.ClassName == value.className then
				Count += 1
				
				if Count == value.ordinal then
					v2 = child
					break
				end
			end
		end
		if v2 == nil then
			return nil
		end
		Object = v2
	end
	return Object
end

local function collectPlayerGuiSurfaceGuis(ExperienceGuiRoot, List)
	-- upvalues: collectPlayerGuiSurfaceGuis (copy)
	for _, child in ExperienceGuiRoot:GetChildren() do
		if child:IsA("SurfaceGui") then
			table.insert(List, child)
		elseif child:IsA("Folder") then
			collectPlayerGuiSurfaceGuis(child, List)
		end
	end
end

local function collectAdornedGuis(SurfaceGuis, p4, List, List1)
	-- upvalues: pathFromSource (copy)
	for _, surfaceGui in SurfaceGuis do
		local Adornee = surfaceGui.Adornee
		
		if surfaceGui.Enabled and Adornee ~= nil then
			local Parent = surfaceGui
			local v3 = nil
			local v4 = nil
			while Parent ~= nil do
				v3 = p4[Parent]
				
				if v3 == nil then
					Parent = Parent.Parent
					continue
				end
				v4 = v3
				if v4 == nil and surfaceGui:FindFirstAncestorWhichIsA("LayerCollector") == nil then
					local Parent1 = Adornee
					local v5 = nil
					local v6 = nil
					local SourceIndex = nil
					while Parent1 ~= nil do
						v5 = p4[Parent1]
						
						if v5 == nil then
							Parent1 = Parent1.Parent
							continue
						end
						SourceIndex = v5
						v6 = Parent1
						if SourceIndex ~= nil and v6 ~= nil then
							table.insert(List, surfaceGui)
							table.insert(List1, {
								gui = surfaceGui,
								guiIndex = #List,
								sourceIndex = SourceIndex,
								path = pathFromSource(v6, Adornee)
							})
						end
					end
					SourceIndex = nil
					v6 = nil
				end
			end
			v4 = nil
		end
	end
end

local _ = function(p5, p6): boolean
	return p5 ~= nil and (p5.ClassName == p6.ClassName and p5.Name == p6.Name)
end

local function mayBeRemoved(Parent, p5, p6): boolean
	local Object = Parent
	while Object ~= nil and Object ~= p5 do
		if Object:IsA("Sound") or Object:IsA("AudioPlayer") or Object:IsA("Explosion") or p6 and Object:IsA("BillboardGui") then
			return true
		end
		Object = Object.Parent
	end
	return false
end

local function pruneGuiClone(GetPlayerGui)
	for _, descendant in GetPlayerGui:GetDescendants() do
		if descendant:IsA("GuiObject") and not descendant.Visible or descendant:IsA("LayerCollector") then
			descendant:Destroy()
		end
	end
end

local function attachAdornedGuis(List, p7, Roots, IsHideNameplatesAndBillboards)
	-- upvalues: resolvePath (copy), mayBeRemoved (copy), pruneGuiClone (copy)
	local Root1 = nil
	for _, value in List do
		local Root = Roots[value.guiIndex]
		
		if Root ~= nil then
			local Gui = value.gui
			
			if Root ~= nil and (Root.ClassName == Gui.ClassName and Root.Name == Gui.Name) then
				Root1 = Roots[value.sourceIndex]
				local Parent = nil
				repeat
					if Root1 ~= nil then
						local v7 = p7[value.sourceIndex]
						
						if Root1 ~= nil and (Root1.ClassName == v7.ClassName and Root1.Name == v7.Name) then
							Parent = resolvePath(Root1, value.path)
							break
						end
					end
					Parent = nil
				until true
				if Root1 == nil or Parent == nil or mayBeRemoved(Parent, Root1, IsHideNameplatesAndBillboards) then
					Root.Enabled = false
					Root:ClearAllChildren()
				else
					pruneGuiClone(Root)
					Root.Adornee = nil
					Root.Parent = Parent
				end
			end
		end
	end
end

return {
	HEADER_NAME = "SnapshotHeader",
	AVATAR_DESCRIPTION_NAME = "Scene3DInspectDescription",
	captureSnapshotTree = function(p8)
		-- upvalues: Workspace (copy), Players (copy), SelectSnapshotSourcesModule (copy), FFlagCapturesInExpScene3DSnapshotAdornedGuisModule (copy), FFlagCapturesInExpScene3DSnapshotExperienceGuiModule (copy), experienceScreenGuis (copy), collectPlayerGuiSurfaceGuis (copy), collectAdornedGuis (copy), CaptureServiceModule (copy), attachAdornedGuis (copy), FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule (copy), pruneGuiClone (copy), freeze (copy)
		local P27 = p8 or {}
		local Camera = P27.camera or Workspace.CurrentCamera
		
		if Camera == nil then
			return nil
		end
		local LocalPlayer = Players.LocalPlayer
		
		local function getPlayerGui()
			-- upvalues: P27 (copy), LocalPlayer (copy)
			local ExperienceGuiRoot = P27.experienceGuiRoot
			
			if not ExperienceGuiRoot then
				if LocalPlayer ~= nil then
					return (LocalPlayer:FindFirstChildOfClass("PlayerGui"))
				end
				ExperienceGuiRoot = nil
			end
			return ExperienceGuiRoot
		end
		
		local MaxDepth = P27.maxDepth or 800
		local FovMargin = P27.fovMargin or 25
		local CameraCFrame = Camera.CFrame
		local FieldOfView = Camera.FieldOfView
		local XRatio = Camera.ViewportSize.X / math.max(Camera.ViewportSize.Y, 1)
		local SelectSnapshotSourcesModuleResult = SelectSnapshotSourcesModule({
			nearRadius = 30,
			root = P27.sceneRoot or Workspace,
			cameraCFrame = CameraCFrame,
			fieldOfView = FieldOfView,
			aspect = XRatio,
			maxDepth = MaxDepth,
			fovMargin = FovMargin,
			localCharacter = P27.localCharacter or (if LocalPlayer == nil then nil else LocalPlayer.Character),
			collectSurfaceGuis = FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and P27.includeAdornedGuis == true
		})
		
		if #SelectSnapshotSourcesModuleResult.looseParts == 0 and #SelectSnapshotSourcesModuleResult.characters == 0 then
			return nil
		end
		local SnapshotHeader = Instance.new("Configuration")
		SnapshotHeader.Name = "SnapshotHeader"
		local Position = CameraCFrame.Position
		SnapshotHeader:SetAttribute("PresentationOrigin", (Vector3.new(math.floor(Position.X / 4) * 4, math.floor(Position.Y / 4) * 4, math.floor(Position.Z / 4) * 4)))
		SnapshotHeader:SetAttribute("SelectionCameraCFrame", CameraCFrame)
		SnapshotHeader:SetAttribute("SelectionFovDeg", FieldOfView)
		SnapshotHeader:SetAttribute("SelectionAspect", XRatio)
		SnapshotHeader:SetAttribute("SelectionFovMarginDeg", FovMargin)
		SnapshotHeader:SetAttribute("SelectionMaxDepth", MaxDepth)
		SnapshotHeader:SetAttribute("SelectionNearRadius", 30)
		local ExperienceScreenGuisResult = if FFlagCapturesInExpScene3DSnapshotExperienceGuiModule and P27.includeExperienceGui then experienceScreenGuis(P27.experienceGuiRoot or (if LocalPlayer == nil then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui"))) else {}
		
		if #ExperienceScreenGuisResult > 0 then
			SnapshotHeader:SetAttribute("GuiViewportSize", Camera.ViewportSize)
			SnapshotHeader:SetAttribute("GuiInsetTopLeft", (game:GetService("GuiService"):GetGuiInset()))
		end
		local Copy = table.clone(SelectSnapshotSourcesModuleResult.looseParts)
		local v8 = #Copy + 1
		
		for _, character in SelectSnapshotSourcesModuleResult.characters do
			table.insert(Copy, character)
		end
		for _, value in ExperienceScreenGuisResult do
			table.insert(Copy, value)
		end
		local t = {}
		
		if FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and P27.includeAdornedGuis then
			local t1 = {}
			
			for i = 1, v8 + #SelectSnapshotSourcesModuleResult.characters - 1 do
				t1[Copy[i]] = i
			end
			local t2 = {}
			local ExperienceGuiRoot = P27.experienceGuiRoot or (if LocalPlayer == nil then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui"))
			
			if ExperienceGuiRoot ~= nil then
				collectPlayerGuiSurfaceGuis(ExperienceGuiRoot, t2)
			end
			collectAdornedGuis(t2, t1, Copy, t)
			collectAdornedGuis(SelectSnapshotSourcesModuleResult.surfaceGuis, t1, Copy, t)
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
		
		if FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and #t > 0 then
			attachAdornedGuis(t, Copy, Roots, FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule and P27.hideNameplatesAndBillboards == true)
		end
		if FFlagCapturesInExpScene3DSnapshotExperienceGuiModule then
			local v9 = v8 + #SelectSnapshotSourcesModuleResult.characters
			
			for i1, value1 in ExperienceScreenGuisResult do
				getPlayerGui = Roots[v9 + i1 - 1]
				
				if getPlayerGui ~= nil and (getPlayerGui ~= nil and (getPlayerGui.ClassName == value1.ClassName and getPlayerGui.Name == value1.Name)) then
					pruneGuiClone(getPlayerGui)
				end
			end
		end
		for _, root in Roots do
			for _, descendant in root:GetDescendants() do
				freeze(descendant)
			end
			freeze(root)
		end
		if FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule and P27.hideNameplatesAndBillboards then
			for _, root1 in Roots do
				for _, descendant1 in root1:GetDescendants() do
					if descendant1:IsA("BillboardGui") then
						descendant1:Destroy()
					elseif descendant1:IsA("Humanoid") then
						descendant1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
					end
				end
				if root1:IsA("BillboardGui") then
					root1:Destroy()
				elseif root1:IsA("Humanoid") then
					root1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				end
			end
		end
		for i2, character1 in SelectSnapshotSourcesModuleResult.characters do
			local Root = Roots[v8 + i2 - 1]
			
			if Root ~= nil and Root.ClassName == character1.ClassName and Root.Name == character1.Name then
				local Humanoid = character1:FindFirstChildOfClass("Humanoid")
				local Scene3DInspectDescription = nil
				
				if Humanoid == nil then
					Scene3DInspectDescription = nil
				else
					local Success1, Result1 = pcall(function()
						-- upvalues: Humanoid (copy)
						return Humanoid:GetAppliedDescription()
					end)
					Scene3DInspectDescription = if Success1 then Result1 else nil
				end
				if Scene3DInspectDescription ~= nil then
					Scene3DInspectDescription.Name = "Scene3DInspectDescription"
					Scene3DInspectDescription.Parent = Root
				end
			end
		end
		return Result
	end
}