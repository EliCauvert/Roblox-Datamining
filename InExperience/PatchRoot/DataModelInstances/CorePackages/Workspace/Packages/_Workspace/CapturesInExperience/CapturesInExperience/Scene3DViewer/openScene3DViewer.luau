local Workspace = game:GetService("Workspace")
local Parent = script.Parent.Parent
local GuiServiceModule = require(Parent.Services.GuiService)
local RunServiceModule = require(Parent.Services.RunService)
local FindInspectDescriptionModule = require(Parent.Scene3DSnapshot.findInspectDescription)
local FreezeIdentityModule = require(script.Parent.freezeIdentity)
local HoleFramingModule = require(script.Parent.holeFraming)
local SceneExtensionsModule = require(script.Parent.sceneExtensions)
local _ = require(script.Parent.Types)
local FFlagCapturesInExpScene3DSnapshotTerrainModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotTerrain)
local Count = 0

local function _(Camera)
	return if Camera.FieldOfViewMode == Enum.FieldOfViewMode.Diagonal then Camera.DiagonalFieldOfView elseif Camera.FieldOfViewMode == Enum.FieldOfViewMode.MaxAxis then Camera.MaxAxisFieldOfView else Camera.FieldOfView
end

local _ = function(Camera, DiagonalFieldOfView)
	if Camera.FieldOfViewMode == Enum.FieldOfViewMode.Diagonal then
		Camera.DiagonalFieldOfView = DiagonalFieldOfView
		
		return
	end
	if Camera.FieldOfViewMode == Enum.FieldOfViewMode.MaxAxis then
		Camera.MaxAxisFieldOfView = DiagonalFieldOfView
		
		return
	else
		Camera.FieldOfView = DiagonalFieldOfView
	end
end

local _ = function(p1, p2): boolean
	local Vector = p1 - p2.position
	
	return Vector.X >= 0 and (Vector.Y >= 0 and Vector.X <= p2.size.X) and Vector.Y <= p2.size.Y
end

return function(Scene, Hole, p1)
	-- upvalues: Workspace (copy), FreezeIdentityModule (copy), SceneExtensionsModule (copy), HoleFramingModule (copy), Count (ref), GuiServiceModule (copy), FFlagCapturesInExpScene3DSnapshotTerrainModule (copy), FindInspectDescriptionModule (copy), RunServiceModule (copy)
	local CurrentCamera = Workspace.CurrentCamera
	
	if CurrentCamera == nil then
		Scene.dispose()
		
		return nil
	end
	local config = {
		cameraType = CurrentCamera.CameraType,
		cframe = CurrentCamera.CFrame,
		focus = CurrentCamera.Focus,
		fieldOfView = if CurrentCamera.FieldOfViewMode == Enum.FieldOfViewMode.Diagonal then CurrentCamera.DiagonalFieldOfView elseif CurrentCamera.FieldOfViewMode == Enum.FieldOfViewMode.MaxAxis then CurrentCamera.MaxAxisFieldOfView else CurrentCamera.FieldOfView,
		fieldOfViewMode = CurrentCamera.FieldOfViewMode
	}
	Scene.root:PivotTo(Scene.root:GetPivot() + vector.create(0, 10000, 0))
	FreezeIdentityModule.strip(Scene.root)
	Scene.root.Parent = Workspace
	local List = {}
	local config1 = {
		hubPosition = vector.create(0, 10000, 0),
		scene = Scene,
		hole = Hole
	}
	local P7 = p1 or SceneExtensionsModule
	for _, value in P7 do
		local Success, Result = pcall(value, config1)
		
		if not Success then
			warn("Scene3D viewer extension failed:", Result)
		elseif Result ~= nil then
			table.insert(List, Result)
		end
	end
	CurrentCamera.CameraType = Enum.CameraType.Scriptable
	CurrentCamera.FieldOfViewMode = Enum.FieldOfViewMode.Vertical
	local _CFrame = CFrame.new(vector.create(0, 10000, 0))
	
	local function followHole()
		-- upvalues: HoleFramingModule (upval), Hole (copy), Scene (copy), CurrentCamera (copy), _CFrame (copy)
		local HoleRectResult = HoleFramingModule.holeRect(Hole)
		local AimForHoleResult, AimForHoleResult2 = HoleFramingModule.aimForHole(Scene.camera.FieldOfView, HoleRectResult.position, HoleRectResult.size, CurrentCamera.ViewportSize)
		CurrentCamera.CFrame = _CFrame * Scene.camera.CFrame * AimForHoleResult
		CurrentCamera.Focus = _CFrame * Scene.camera.Focus
		CurrentCamera.FieldOfView = AimForHoleResult2
	end
	
	Count += 1
	local Scene3DViewerFollowHoleName: string = `Scene3DViewerFollowHole{Count}`
	local Flag = false
	local Flag1 = false
	
	local function inspectAt(p2): boolean
		-- upvalues: Flag1 (ref), GuiServiceModule (upval), HoleFramingModule (upval), Hole (copy), CurrentCamera (copy), Scene (copy), FFlagCapturesInExpScene3DSnapshotTerrainModule (upval), config1 (copy), Workspace (upval), FindInspectDescriptionModule (upval)
		if Flag1 or not GuiServiceModule:GetInspectMenuEnabled() then
			return false
		end
		local NewGuiInset = p2 + GuiServiceModule:GetGuiInset()
		local HoleRectResult = HoleFramingModule.holeRect(Hole)
		local NewGuiInsetDelta = NewGuiInset - HoleRectResult.position
		
		if NewGuiInsetDelta.X < 0 or (NewGuiInsetDelta.Y < 0 or (NewGuiInsetDelta.X > HoleRectResult.size.X or NewGuiInsetDelta.Y > HoleRectResult.size.Y)) then
			return false
		end
		local v1 = CurrentCamera:ViewportPointToRay(NewGuiInset.X, NewGuiInset.Y)
		local RaycastParams1 = RaycastParams.new()
		RaycastParams1.FilterType = Enum.RaycastFilterType.Include
		RaycastParams1.FilterDescendantsInstances = { Scene.root }
		
		if FFlagCapturesInExpScene3DSnapshotTerrainModule and config1.hasPastedTerrain then
			RaycastParams1.FilterDescendantsInstances = { Scene.root, Workspace.Terrain }
			RaycastParams1.IgnoreWater = true
		end
		local HumanoidDescription = nil
		local v2 = nil
		local Origin = v1.Origin
		local Total = 10000
		local RaycastResult = nil
		
		for _ = 1, 8 do
			RaycastResult = Workspace:Raycast(Origin, v1.Direction * Total, RaycastParams1)
			
			if RaycastResult == nil then break end
			if RaycastResult.Instance.Transparency < 1 then
				HumanoidDescription, v40 = FindInspectDescriptionModule(RaycastResult.Instance)
				break
			else
				Total -= RaycastResult.Distance + 0.01
				Origin = RaycastResult.Position + v1.Direction * 0.01
				continue
			end
		end
		if HumanoidDescription == nil then
			return false
		else
			GuiServiceModule:InspectPlayerFromHumanoidDescription(HumanoidDescription, v2 or "")
			
			return true
		end
	end
	
	local function close()
		-- upvalues: Flag1 (ref), Flag (ref), RunServiceModule (upval), Scene3DViewerFollowHoleName (copy), List (copy), Scene (copy), CurrentCamera (copy), config (copy)
		if Flag1 then return end
		Flag1 = true
		
		if Flag then
			RunServiceModule:UnbindFromRenderStep(Scene3DViewerFollowHoleName)
		end
		for i = #List, 1, -1 do
			xpcall(List[i], function(Err)
				warn("Scene3D viewer extension failed to undo:", Err)
			end)
		end
		xpcall(Scene.dispose, function(Err)
			warn("Scene3D viewer failed to dispose the scene:", Err)
		end)
		
		if Scene.root.Parent ~= nil then
			Scene.root:Destroy()
		end
		CurrentCamera.CameraType = config.cameraType
		CurrentCamera.FieldOfViewMode = config.fieldOfViewMode
		CurrentCamera.CFrame = config.cframe
		CurrentCamera.Focus = config.focus
		local FieldOfView = config.fieldOfView
		
		if CurrentCamera.FieldOfViewMode == Enum.FieldOfViewMode.Diagonal then
			CurrentCamera.DiagonalFieldOfView = FieldOfView
			
			return
		end
		if CurrentCamera.FieldOfViewMode == Enum.FieldOfViewMode.MaxAxis then
			CurrentCamera.MaxAxisFieldOfView = FieldOfView
			
			return
		else
			CurrentCamera.FieldOfView = FieldOfView
		end
	end
	
	local Success1, Result1 = pcall(function()
		-- upvalues: HoleFramingModule (upval), Hole (copy), Scene (copy), CurrentCamera (copy), _CFrame (copy), RunServiceModule (upval), Scene3DViewerFollowHoleName (copy), followHole (copy), Flag (ref)
		local HoleRectResult = HoleFramingModule.holeRect(Hole)
		local AimForHoleResult, AimForHoleResult2 = HoleFramingModule.aimForHole(Scene.camera.FieldOfView, HoleRectResult.position, HoleRectResult.size, CurrentCamera.ViewportSize)
		CurrentCamera.CFrame = _CFrame * Scene.camera.CFrame * AimForHoleResult
		CurrentCamera.Focus = _CFrame * Scene.camera.Focus
		CurrentCamera.FieldOfView = AimForHoleResult2
		RunServiceModule:BindToRenderStep(Scene3DViewerFollowHoleName, Enum.RenderPriority.Last.Value, followHole)
		Flag = true
		Scene.playhead.play()
	end)
	
	if Success1 then
		return { close = close, inspectAt = inspectAt }
	else
		warn("Scene3D viewer failed to show the scene:", Result1)
		close()
		
		return nil
	end
end