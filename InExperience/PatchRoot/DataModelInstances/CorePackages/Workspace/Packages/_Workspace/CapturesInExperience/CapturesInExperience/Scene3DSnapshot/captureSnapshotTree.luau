local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local FFlagCapturesInExpScene3DSnapshotEnvironmentModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotEnvironment)
local SelectSnapshotSourcesModule = require(script.Parent.selectSnapshotSources)
local FFlagCapturesInExpScene3DSnapshotTerrainModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotTerrain)
local FIntCapturesInExpScene3DSnapshotTerrainMaxCellsModule = require(Parent.Flags.FIntCapturesInExpScene3DSnapshotTerrainMaxCells)
local FFlagCapturesInExpScene3DSnapshotExperienceGuiModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotExperienceGui)
local FFlagCapturesInExpScene3DSnapshotAdornedGuisModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotAdornedGuis)
local FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboards)
local CaptureServiceModule = require(Parent.Services.CaptureService)

local function _(Vector): Vector3
	return (Vector3.new(math.floor(Vector.X / 4) * 4, math.floor(Vector.Y / 4) * 4, math.floor(Vector.Z / 4) * 4))
end

local _ = function(p1)
	local SizeRatio = p1.Size / 2
	local CeilResultDelta = ((p1.CFrame.Position + SizeRatio) / 4):Ceil() - ((p1.CFrame.Position - SizeRatio) / 4):Floor()
	
	return CeilResultDelta.X * CeilResultDelta.Y * CeilResultDelta.Z
end

local function frustumBox(p1, Tangent, Tangent1, ScaledSmallest): Region3
	local X = ScaledSmallest * Tangent
	local Y = ScaledSmallest * Tangent1
	local PositionDelta = p1.Position - vector.create(30, 30, 30)
	local NewPosition = p1.Position + vector.create(30, 30, 30)
	
	for _, value in {
		Vector3.new(X, Y, -ScaledSmallest),
		Vector3.new(-X, Y, -ScaledSmallest),
		Vector3.new(X, -Y, -ScaledSmallest),
		(Vector3.new(-X, -Y, -ScaledSmallest))
	} do
		local v1 = p1 * value
		PositionDelta = PositionDelta:Min(v1)
		NewPosition = NewPosition:Max(v1)
	end
	return Region3.new(PositionDelta, NewPosition)
end

local function terrainRegionFor(CameraCFrame, FieldOfView: number, XRatio, Degrees: number, MaxDepth)
	-- upvalues: frustumBox (copy), FIntCapturesInExpScene3DSnapshotTerrainMaxCellsModule (copy)
	local Radians = math.rad(Degrees)
	local Radians1 = math.rad(FieldOfView / 2)
	local Tangent = math.tan((math.min(math.atan(math.tan(Radians1) * XRatio) + Radians, 1.53588974175501)))
	local Tangent1 = math.tan((math.min(Radians1 + Radians, 1.53588974175501)))
	local FrustumBoxResult = frustumBox(CameraCFrame, Tangent, Tangent1, 0)
	local SizeRatio = FrustumBoxResult.Size / 2
	local CeilResultDelta = ((FrustumBoxResult.CFrame.Position + SizeRatio) / 4):Ceil() - ((FrustumBoxResult.CFrame.Position - SizeRatio) / 4):Floor()
	local Largest = math.max(FIntCapturesInExpScene3DSnapshotTerrainMaxCellsModule, CeilResultDelta.X * CeilResultDelta.Y * CeilResultDelta.Z)
	local ScaledSmallest = MaxDepth
	local FrustumBoxResult1 = frustumBox(CameraCFrame, Tangent, Tangent1, ScaledSmallest)
	local SizeRatio1 = FrustumBoxResult1.Size / 2
	local CeilResultDelta1 = ((FrustumBoxResult1.CFrame.Position + SizeRatio1) / 4):Ceil() - ((FrustumBoxResult1.CFrame.Position - SizeRatio1) / 4):Floor()
	local ScaledX = CeilResultDelta1.X * CeilResultDelta1.Y * CeilResultDelta1.Z
	while Largest < ScaledX do
		ScaledSmallest *= math.min((Largest / ScaledX) ^ 0.3333333333333333, 0.95)
		FrustumBoxResult1 = frustumBox(CameraCFrame, Tangent, Tangent1, ScaledSmallest)
		local SizeRatio2 = FrustumBoxResult1.Size / 2
		local CeilResultDelta2 = ((FrustumBoxResult1.CFrame.Position + SizeRatio2) / 4):Ceil() - ((FrustumBoxResult1.CFrame.Position - SizeRatio2) / 4):Floor()
		ScaledX = CeilResultDelta2.X * CeilResultDelta2.Y * CeilResultDelta2.Z
	end
	return FrustumBoxResult1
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

local _ = function(Parent, p2)
	local Parent1 = Parent
	local v2 = nil
	while Parent1 ~= nil do
		v2 = p2[Parent1]
		
		if v2 ~= nil then
			return v2, Parent1
		end
		Parent1 = Parent1.Parent
	end
	return nil, nil
end

local function pathFromSource(p3, Adornee)
	local List = {}
	local Adornee1 = Adornee
	while Adornee1 ~= p3 do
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

local function resolvePath(p4, Path)
	local Object = p4
	local v3 = nil
	
	for _, value in Path do
		local Count = 0
		v3 = nil
		
		for _, child in Object:GetChildren() do
			if child.Name == value.name and child.ClassName == value.className then
				Count += 1
				
				if Count == value.ordinal then
					v3 = child
					break
				end
			end
		end
		if v3 == nil then
			return nil
		end
		Object = v3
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

local function collectAdornedGuis(SurfaceGuis, p5, List, List1)
	-- upvalues: pathFromSource (copy)
	for _, surfaceGui in SurfaceGuis do
		local Adornee = surfaceGui.Adornee
		
		if surfaceGui.Enabled and Adornee ~= nil then
			local Parent = surfaceGui
			local v4 = nil
			local v5 = nil
			while Parent ~= nil do
				v4 = p5[Parent]
				
				if v4 == nil then
					Parent = Parent.Parent
					continue
				end
				v5 = v4
				if v5 == nil and surfaceGui:FindFirstAncestorWhichIsA("LayerCollector") == nil then
					local Parent1 = Adornee
					local v6 = nil
					local v7 = nil
					local SourceIndex = nil
					while Parent1 ~= nil do
						v6 = p5[Parent1]
						
						if v6 == nil then
							Parent1 = Parent1.Parent
							continue
						end
						SourceIndex = v6
						v7 = Parent1
						if SourceIndex ~= nil and v7 ~= nil then
							table.insert(List, surfaceGui)
							table.insert(List1, {
								gui = surfaceGui,
								guiIndex = #List,
								sourceIndex = SourceIndex,
								path = pathFromSource(v7, Adornee)
							})
						end
					end
					SourceIndex = nil
					v7 = nil
				end
			end
			v5 = nil
		end
	end
end

local _ = function(p6, p7): boolean
	return p6 ~= nil and (p6.ClassName == p7.ClassName and p6.Name == p7.Name)
end

local function mayBeRemoved(Parent, p6, p7): boolean
	local Object = Parent
	while Object ~= nil and Object ~= p6 do
		if Object:IsA("Sound") or Object:IsA("AudioPlayer") or Object:IsA("Explosion") or p7 and Object:IsA("BillboardGui") then
			return true
		end
		Object = Object.Parent
	end
	return false
end

local function pruneGuiClone(Object)
	for _, descendant in Object:GetDescendants() do
		if descendant:IsA("GuiObject") and not descendant.Visible or descendant:IsA("LayerCollector") then
			descendant:Destroy()
		end
	end
end

local function attachAdornedGuis(List, p8, Roots, IsHideNameplatesAndBillboards)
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
						local v8 = p8[value.sourceIndex]
						
						if Root1 ~= nil and (Root1.ClassName == v8.ClassName and Root1.Name == v8.Name) then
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
	captureSnapshotTree = function(p9)
		-- upvalues: Workspace (copy), Players (copy), SelectSnapshotSourcesModule (copy), FFlagCapturesInExpScene3DSnapshotAdornedGuisModule (copy), FFlagCapturesInExpScene3DSnapshotExperienceGuiModule (copy), experienceScreenGuis (copy), collectPlayerGuiSurfaceGuis (copy), collectAdornedGuis (copy), FFlagCapturesInExpScene3DSnapshotEnvironmentModule (copy), FFlagCapturesInExpScene3DSnapshotTerrainModule (copy), terrainRegionFor (copy), CaptureServiceModule (copy), attachAdornedGuis (copy), FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule (copy), pruneGuiClone (copy), freeze (copy)
		local P36 = p9 or {}
		local Camera = P36.camera or Workspace.CurrentCamera
		
		if Camera == nil then
			return nil
		end
		local LocalPlayer = Players.LocalPlayer
		
		local function _()
			-- upvalues: P36 (copy), LocalPlayer (copy)
			local ExperienceGuiRoot = P36.experienceGuiRoot
			
			if not ExperienceGuiRoot then
				if LocalPlayer ~= nil then
					return (LocalPlayer:FindFirstChildOfClass("PlayerGui"))
				end
				ExperienceGuiRoot = nil
			end
			return ExperienceGuiRoot
		end
		
		local MaxDepth = P36.maxDepth or 800
		local FovMargin = P36.fovMargin or 25
		local CameraCFrame = Camera.CFrame
		local FieldOfView = Camera.FieldOfView
		local XRatio = Camera.ViewportSize.X / math.max(Camera.ViewportSize.Y, 1)
		local SelectSnapshotSourcesModuleResult = SelectSnapshotSourcesModule({
			nearRadius = 30,
			root = P36.sceneRoot or Workspace,
			cameraCFrame = CameraCFrame,
			fieldOfView = FieldOfView,
			aspect = XRatio,
			maxDepth = MaxDepth,
			fovMargin = FovMargin,
			localCharacter = P36.localCharacter or (if LocalPlayer == nil then nil else LocalPlayer.Character),
			collectSurfaceGuis = FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and P36.includeAdornedGuis == true
		})
		
		if #SelectSnapshotSourcesModuleResult.looseParts == 0 and #SelectSnapshotSourcesModuleResult.characters == 0 then
			return nil
		end
		local IsIncludeTerrain = P36.includeTerrain == true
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
		local ExperienceScreenGuisResult = if FFlagCapturesInExpScene3DSnapshotExperienceGuiModule and P36.includeExperienceGui then experienceScreenGuis(P36.experienceGuiRoot or (if LocalPlayer == nil then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui"))) else {}
		
		if #ExperienceScreenGuisResult > 0 then
			SnapshotHeader:SetAttribute("GuiViewportSize", Camera.ViewportSize)
			SnapshotHeader:SetAttribute("GuiInsetTopLeft", (game:GetService("GuiService"):GetGuiInset()))
		end
		local Copy = table.clone(SelectSnapshotSourcesModuleResult.looseParts)
		local v9 = #Copy + 1
		
		for _, character in SelectSnapshotSourcesModuleResult.characters do
			table.insert(Copy, character)
		end
		for _, value in ExperienceScreenGuisResult do
			table.insert(Copy, value)
		end
		local t = {}
		
		if FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and P36.includeAdornedGuis then
			local t1 = {}
			
			for i = 1, v9 + #SelectSnapshotSourcesModuleResult.characters - 1 do
				t1[Copy[i]] = i
			end
			local t2 = {}
			local ExperienceGuiRoot = P36.experienceGuiRoot or (if LocalPlayer == nil then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui"))
			
			if ExperienceGuiRoot ~= nil then
				collectPlayerGuiSurfaceGuis(ExperienceGuiRoot, t2)
			end
			collectAdornedGuis(t2, t1, Copy, t)
			collectAdornedGuis(SelectSnapshotSourcesModuleResult.surfaceGuis, t1, Copy, t)
		end
		table.insert(Copy, SnapshotHeader)
		local Success, Result = pcall(function()
			-- upvalues: FFlagCapturesInExpScene3DSnapshotEnvironmentModule (upval), P36 (copy), FFlagCapturesInExpScene3DSnapshotTerrainModule (upval), IsIncludeTerrain (copy), terrainRegionFor (upval), CameraCFrame (copy), FieldOfView (copy), XRatio (copy), FovMargin (copy), MaxDepth (copy), CaptureServiceModule (upval), Copy (copy)
			local IsIncludeEnvironment: boolean = FFlagCapturesInExpScene3DSnapshotEnvironmentModule and P36.includeEnvironment == true
			
			if FFlagCapturesInExpScene3DSnapshotTerrainModule and IsIncludeTerrain then
				local TerrainRegionForResult = terrainRegionFor(CameraCFrame, FieldOfView, XRatio, FovMargin, MaxDepth)
				debug.profilebegin("captureSnapshotTree CloneForSnapshot terrain")
				local Success, Result = pcall(function()
					-- upvalues: CaptureServiceModule (upval), Copy (upval), IsIncludeEnvironment (copy), TerrainRegionForResult (copy)
					return CaptureServiceModule:CloneForSnapshot(Copy, true, IsIncludeEnvironment, TerrainRegionForResult)
				end)
				debug.profileend()
				
				if not Success and IsIncludeEnvironment then
					warn("CloneForSnapshot with the environment and terrain failed, retrying without the environment:", Result)
					debug.profilebegin("captureSnapshotTree CloneForSnapshot terrain")
					Success, Result = pcall(function()
						-- upvalues: CaptureServiceModule (upval), Copy (upval), TerrainRegionForResult (copy)
						return CaptureServiceModule:CloneForSnapshot(Copy, true, false, TerrainRegionForResult)
					end)
					debug.profileend()
				end
				if Success then
					return Result
				end
				warn("CloneForSnapshot with terrain failed, retrying without it:", Result)
			end
			if IsIncludeEnvironment then
				local Success1, Result1 = pcall(function()
					-- upvalues: CaptureServiceModule (upval), Copy (upval)
					return CaptureServiceModule:CloneForSnapshot(Copy, true, true)
				end)
				
				if Success1 then
					return Result1
				end
				warn("CloneForSnapshot with the environment failed, retrying without it:", Result1)
			end
			return CaptureServiceModule:CloneForSnapshot(Copy, true)
		end)
		SnapshotHeader:Destroy()
		
		if not Success then
			warn("CloneForSnapshot failed with error:", Result)
			
			return nil
		end
		if Result == nil then
			return nil
		end
		local Roots = Result:GetRoots()
		
		if FFlagCapturesInExpScene3DSnapshotAdornedGuisModule and #t > 0 then
			attachAdornedGuis(t, Copy, Roots, FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule and P36.hideNameplatesAndBillboards == true)
		end
		if FFlagCapturesInExpScene3DSnapshotExperienceGuiModule then
			local v10 = v9 + #SelectSnapshotSourcesModuleResult.characters
			
			for i2, value1 in ExperienceScreenGuisResult do
				local Root = Roots[v10 + i2 - 1]
				
				if Root ~= nil and (Root ~= nil and (Root.ClassName == value1.ClassName and Root.Name == value1.Name)) then
					pruneGuiClone(Root)
				end
			end
		end
		for _, root in Roots do
			for _, descendant in root:GetDescendants() do
				freeze(descendant)
			end
			freeze(root)
		end
		if FFlagCapturesInExpScene3DSnapshotHideNameplatesAndBillboardsModule and P36.hideNameplatesAndBillboards then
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
		for i1, character1 in SelectSnapshotSourcesModuleResult.characters do
			local Root = Roots[v9 + i1 - 1]
			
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