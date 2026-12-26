-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.1ms ]]

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ObserveGuiOnScreenModule = require(script.Parent.observeGuiOnScreen)
local _CFrame = CFrame.new(0, 2000, 0)

local function saveCamera(Camera: Camera)
	return {
		instance = Camera,
		cframe = Camera.CFrame,
		focus = Camera.Focus,
		fieldOfView = Camera.FieldOfView,
		fieldOfViewMode = Camera.FieldOfViewMode,
		cameraType = Camera.CameraType
	}
end

local function guiToViewportY(Y) --[[ Line: 127 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	return Y + GuiService:GetGuiInset().Y
end

local function getStudsPerPixel(Camera, A) --[[ Line: 132 | Recovered 2 calls inlined by the compiler ]]
	return 2 * (Camera.Focus.Position - Camera.CFrame.Position).Magnitude * math.tan(math.rad(Camera.FieldOfView) / 2) / A
end

local function getCoverage(Owner): number --[[ Line: 137 | Recovered 1 call inlined by the compiler ]]
	local Y: number = Owner.pager.AbsolutePosition.Y
	local Y1: number = Owner.pager.AbsoluteSize.Y
	
	if Y1 <= 0 then
		return 0
	else
		local Y2: number = Owner.page.AbsolutePosition.Y
		
		return (math.clamp((math.min(Y2 + Owner.page.AbsoluteSize.Y, Y + Y1) - math.max(Y2, Y)) / Y1, 0, 1))
	end
end

return function()
	-- upvalues: Workspace (copy), _CFrame (copy), GuiService (copy), RunService (copy), ObserveGuiOnScreenModule (copy), getStudsPerPixel (copy), guiToViewportY (copy), getCoverage (copy)
	local List = {}
	local T = {}
	local T1 = {}
	local Count = 0
	local Owner = nil
	local v1 = nil
	local v2 = nil
	local Data = nil
	local _CFrame1 = nil
	local Flag = false
	local RenderSteppedConnection = nil
	local Connections = {}
	
	local function acquireCamera() --[[ Line: 162 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Workspace (upval), v2 (ref), v1 (ref), Data (ref), _CFrame1 (ref)
		local CurrentCamera = Workspace.CurrentCamera
		
		if CurrentCamera == nil then
			local AvatarMomentCamera = Instance.new("Camera")
			AvatarMomentCamera.Name = "AvatarMomentCamera"
			AvatarMomentCamera.Parent = Workspace
			Workspace.CurrentCamera = AvatarMomentCamera
			v2 = AvatarMomentCamera
			CurrentCamera = AvatarMomentCamera
		end
		v1 = CurrentCamera
		Data = {
			instance = CurrentCamera,
			cframe = CurrentCamera.CFrame,
			focus = CurrentCamera.Focus,
			fieldOfView = CurrentCamera.FieldOfView,
			fieldOfViewMode = CurrentCamera.FieldOfViewMode,
			cameraType = CurrentCamera.CameraType
		}
		_CFrame1 = nil
	end
	
	local function releaseCamera()
		-- upvalues: Data (ref), v1 (ref), Workspace (upval), _CFrame1 (ref), v2 (ref)
		local Data1 = Data
		local Camera = v1
		Data = nil
		v1 = nil
		
		if Data1 ~= nil and Camera ~= nil and Data1.instance.Parent ~= nil and Workspace.CurrentCamera == Data1.instance and (_CFrame1 == nil or Camera.CFrame == _CFrame1) then
			Camera.CFrame = Data1.cframe
			Camera.Focus = Data1.focus
			Camera.FieldOfView = Data1.fieldOfView
			Camera.FieldOfViewMode = Data1.fieldOfViewMode
			Camera.CameraType = Data1.cameraType
		end
		_CFrame1 = nil
		local CurrentCamera = v2
		v2 = nil
		
		if CurrentCamera ~= nil then
			if Workspace.CurrentCamera == CurrentCamera then
				Workspace.CurrentCamera = nil
			end
			CurrentCamera:Destroy()
		end
	end
	
	local function moveToViewportFrame(p1)
		if p1.worldModel.Parent ~= nil then
			local Root = p1.scene.root
			Root:PivotTo(CFrame.identity)
			Root.Parent = p1.worldModel
		end
	end
	
	local function moveToWorkspace(p1) --[[ Line: 222 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Workspace (upval), _CFrame (upval)
		local Root = p1.scene.root
		Root.Parent = Workspace
		Root:PivotTo(_CFrame)
	end
	
	local function setOwner(Value) --[[ Line: 228 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Owner (ref), releaseCamera (copy), Workspace (upval), v2 (ref), v1 (ref), Data (ref), _CFrame1 (ref), _CFrame (upval), acquireCamera (copy), moveToWorkspace (copy)
		if Value == Owner then return end
		local Owner1 = Owner
		Owner = Value
		
		if Value == nil then
			releaseCamera()
		end
		if Owner1 ~= nil and Owner1.worldModel.Parent ~= nil then
			local Root = Owner1.scene.root
			Root:PivotTo(CFrame.identity)
			Root.Parent = Owner1.worldModel
		end
		if Value ~= nil then
			if Owner1 == nil then
				acquireCamera()
			end
			moveToWorkspace(Value)
		end
	end
	
	local function updateWorkspaceCamera(Owner, Y: number)
		-- upvalues: v1 (ref), Workspace (upval), _CFrame (upval), _CFrame1 (ref), getStudsPerPixel (upval)
		local Camera = v1
		
		if Camera ~= nil and Workspace.CurrentCamera == Camera then
			local Camera1 = Owner.scene.camera
			local ScaledY = if Y > 0 then (Owner.page.AbsolutePosition.Y - Owner.pager.AbsolutePosition.Y) * getStudsPerPixel(Camera1, Y) else 0
			Camera.CameraType = Enum.CameraType.Scriptable
			Camera.FieldOfViewMode = Enum.FieldOfViewMode.Vertical
			Camera.FieldOfView = Camera1.FieldOfView
			Camera.CFrame = _CFrame * Camera1.CFrame * CFrame.new(0, ScaledY, 0)
			Camera.Focus = _CFrame * Camera1.Focus
			_CFrame1 = Camera.CFrame
		end
	end
	
	local function updateViewportCamera(Owner, Y: number)
		-- upvalues: GuiService (upval), guiToViewportY (upval), getStudsPerPixel (upval)
		local Camera = Owner.scene.camera
		local ViewportCamera = Owner.viewportCamera
		local Y1: number = Owner.viewportFrame.AbsoluteSize.Y
		ViewportCamera.FieldOfViewMode = Enum.FieldOfViewMode.Vertical
		
		if Y <= 0 or Y1 <= 0 then
			ViewportCamera.FieldOfView = Camera.FieldOfView
			ViewportCamera.CFrame = Camera.CFrame
		else
			ViewportCamera.FieldOfView = math.deg(math.atan(math.tan(math.rad(Camera.FieldOfView) / 2) * Y1 / Y) * 2)
			ViewportCamera.CFrame = Camera.CFrame * CFrame.new(0, -(guiToViewportY(Owner.pager.AbsolutePosition.Y) + (Owner.viewportFrame.AbsolutePosition.Y - Owner.page.AbsolutePosition.Y) + Y1 / 2 - Y / 2) * getStudsPerPixel(Camera, Y), 0)
		end
	end
	
	local function setViewportFrameVisible(Owner, ViewportFrameVisible) --[[ Line: 291 | Recovered 1 call inlined by the compiler ]]
		if Owner.viewportFrameVisible ~= ViewportFrameVisible then
			Owner.viewportFrameVisible = ViewportFrameVisible
			Owner.viewportFrame.Visible = ViewportFrameVisible
		end
	end
	
	local function isCameraTakenOver(): boolean --[[ Line: 298 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v1 (ref), _CFrame1 (ref), Workspace (upval)
		local CurrentCamera = v1
		
		return CurrentCamera ~= nil and (_CFrame1 ~= nil and (Workspace.CurrentCamera ~= CurrentCamera or CurrentCamera.CFrame ~= _CFrame1))
	end
	
	local function step(): boolean
		-- upvalues: v1 (ref), _CFrame1 (ref), Workspace (upval), Flag (ref), Data (ref), T (copy), T1 (copy), List (copy), Owner (ref), releaseCamera (copy), v2 (ref), _CFrame (upval), updateViewportCamera (copy), updateWorkspaceCamera (copy), acquireCamera (copy), setViewportFrameVisible (copy), isCameraTakenOver (copy), moveToWorkspace (copy), setOwner (copy), getCoverage (upval)
		if isCameraTakenOver() then
			Flag = true
			Data = nil
		end
		local Pager = nil
		local A = -1
		
		for _, Value in T do
			local Entry = if Value.isOnScreen then T1[Value.pager] else nil
			
			if Entry ~= nil and A < Entry then
				Pager = Value.pager
				A = Entry
			end
		end
		local BestValue = nil
		local Coverage = 0
		local Coverage1 = 0
		
		for _, Value in List do
			local Coverage2 = nil
			if Value.presence.isOnScreen and Value.pager == Pager then
				Coverage2 = getCoverage(Value)
			else
				Coverage2 = 0
			end
			Value.coverage = Coverage2
			
			if Value == Owner then
				Coverage1 = Value.coverage
			end
			if Coverage < Value.coverage then
				BestValue = Value
				Coverage = Value.coverage
			end
		end
		local Owner1 = Owner
		
		if Owner1 == nil or Coverage1 <= 0 or Coverage1 + 0.1 < Coverage then
			Owner1 = BestValue
		end
		if Flag then
			Owner1 = nil
		end
		setOwner(Owner1)
		if Coverage <= 0 then
			Flag = false
		end
		local CurrentCamera = Workspace.CurrentCamera
		local Y = if CurrentCamera == nil then 0 else CurrentCamera.ViewportSize.Y
		
		for _, Value in List do
			local IsCoverageAbove = Value.coverage > 0
			setViewportFrameVisible(Value, IsCoverageAbove)
			if Value ~= Owner and Value.coverage > 0 then
				updateViewportCamera(Value, Y)
			end
		end
		if Owner ~= nil then
			updateWorkspaceCamera(Owner, Y)
		end
		return Coverage > 0
	end
	
	local function stopRendering() --[[ Line: 366 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: RenderSteppedConnection (ref)
		if RenderSteppedConnection ~= nil then
			RenderSteppedConnection:Disconnect()
			RenderSteppedConnection = nil
		end
	end
	
	local function stopWatchingForMovement() --[[ Line: 373 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Connections (copy)
		for _, Connection in Connections do
			Connection:Disconnect()
		end
		table.clear(Connections)
	end
	
	local Callback = nil
	
	local function watchForMovement()
		-- upvalues: RenderSteppedConnection (ref), Connections (copy), List (copy), Callback (ref), stopRendering (copy), stopWatchingForMovement (copy)
		stopRendering()
		stopWatchingForMovement()
		for _, Value in List do
			if Value.presence.isOnScreen then
				table.insert(Connections, Value.page:GetPropertyChangedSignal("AbsolutePosition"):Connect(Callback))
				table.insert(Connections, Value.page:GetPropertyChangedSignal("AbsoluteSize"):Connect(Callback))
				table.insert(Connections, Value.pager:GetPropertyChangedSignal("AbsoluteSize"):Connect(Callback))
			end
		end
	end
	
	local function onRenderStepped()
		-- upvalues: step (copy), watchForMovement (copy)
		if not step() then
			watchForMovement()
		end
	end
	
	Callback = function()
		-- upvalues: List (copy), step (copy), Connections (copy), RenderSteppedConnection (ref), RunService (upval), onRenderStepped (copy), watchForMovement (copy), Flag (ref), Owner (ref), releaseCamera (copy), stopRendering (copy), stopWatchingForMovement (copy)
		local Flag1 = false
		
		for _, Value in List do
			if Value.presence.isOnScreen then
				Flag1 = true
				break
			end
		end
		if Flag1 then
			if not step() then
				watchForMovement()
				
				return
			end
			stopWatchingForMovement()
			if RenderSteppedConnection == nil then
				RenderSteppedConnection = RunService.RenderStepped:Connect(onRenderStepped)
			end
		else
			stopRendering()
			stopWatchingForMovement()
			Flag = false
			
			if Owner ~= nil then
				local Owner1 = Owner
				Owner = nil
				releaseCamera()
				
				if Owner1 ~= nil and Owner1.worldModel.Parent ~= nil then
					local Root = Owner1.scene.root
					Root:PivotTo(CFrame.identity)
					Root.Parent = Owner1.worldModel
				end
			end
			for _, Value1 in List do
				if Value1.viewportFrameVisible ~= false then
					Value1.viewportFrameVisible = false
					Value1.viewportFrame.Visible = false
				end
			end
		end
	end
	
	local function updatePagerOrder(Pager)
		-- upvalues: T (copy), T1 (copy), Count (ref)
		local Count1 = 0
		
		for _, Value in T do
			if Value.pager == Pager and Value.isOnScreen then
				Count1 += 1
			end
		end
		if Count1 == 0 then
			T1[Pager] = nil
			
			return
		end
		if T1[Pager] == nil then
			Count += 1
			T1[Pager] = Count
		end
	end
	
	local function retainPage(Page)
		-- upvalues: T (copy), ObserveGuiOnScreenModule (upval), updatePagerOrder (copy), Callback (ref)
		local Entry = T[Page]
		
		if Entry == nil then
			local ScrollingFrame = Page:FindFirstAncestorWhichIsA("ScrollingFrame")
			local Data = {
				isOnScreen = false,
				refCount = 1,
				page = Page,
				pager = if ScrollingFrame == nil then Page else ScrollingFrame,
				disconnectOnScreen = function() end
			}
			T[Page] = Data
			Data.disconnectOnScreen = ObserveGuiOnScreenModule(Page, function(IsOnScreen)
				-- upvalues: Data (copy), updatePagerOrder (upval), Callback (upval)
				Data.isOnScreen = IsOnScreen
				updatePagerOrder(Data.pager)
				Callback()
			end)
			
			return Data
		else
			Entry.refCount += 1
			
			return Entry
		end
	end
	
	local function releasePage(Presence) --[[ Line: 474 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), updatePagerOrder (copy), Callback (ref)
		Presence.refCount -= 1
		
		if not (Presence.refCount > 0) then
			Presence.disconnectOnScreen()
			T[Presence.page] = nil
			updatePagerOrder(Presence.pager)
			Callback()
		end
	end
	
	return {
		trackPage = function(Page)
			-- upvalues: retainPage (copy), T (copy), updatePagerOrder (copy), Callback (ref)
			local RetainPageResult = retainPage(Page)
			local Flag = true
			
			return function()
				-- upvalues: Flag (ref), RetainPageResult (copy), T (upval), updatePagerOrder (upval), Callback (upval)
				if Flag then
					Flag = false
					RetainPageResult.refCount -= 1
					
					if RetainPageResult.refCount > 0 then return end
					RetainPageResult.disconnectOnScreen()
					T[RetainPageResult.page] = nil
					updatePagerOrder(RetainPageResult.pager)
					Callback()
				end
			end
		end,
		register = function(p1)
			-- upvalues: retainPage (copy), List (copy), Callback (ref), Owner (ref), releaseCamera (copy), T (copy), updatePagerOrder (copy), releasePage (copy)
			local AvatarMomentViewportCamera = Instance.new("Camera")
			AvatarMomentViewportCamera.Name = "AvatarMomentViewportCamera"
			AvatarMomentViewportCamera.Parent = p1.viewportFrame
			p1.viewportFrame.CurrentCamera = AvatarMomentViewportCamera
			AvatarMomentViewportCamera.CFrame = p1.scene.camera.CFrame
			AvatarMomentViewportCamera.FieldOfView = p1.scene.camera.FieldOfView
			p1.scene.root.Parent = p1.worldModel
			local RetainPageResult = retainPage(p1.page)
			local Data = {
				coverage = 0,
				viewportFrameVisible = nil,
				scene = p1.scene,
				page = p1.page,
				viewportFrame = p1.viewportFrame,
				worldModel = p1.worldModel,
				pager = RetainPageResult.pager,
				presence = RetainPageResult,
				viewportCamera = AvatarMomentViewportCamera
			}
			table.insert(List, Data)
			Callback()
			local Flag = true
			
			return function()
				-- upvalues: Flag (ref), Owner (upval), Data (copy), releaseCamera (upval), List (upval), AvatarMomentViewportCamera (copy), RetainPageResult (copy), T (upval), updatePagerOrder (upval), Callback (upval), releasePage (upval)
				if not Flag then return end
				Flag = false
				
				if Owner == Data then
					Owner = nil
					releaseCamera()
				end
				local FoundIndex: number? = table.find(List, Data)
				
				if FoundIndex ~= nil then
					table.remove(List, FoundIndex)
				end
				if Data.viewportFrame.CurrentCamera == AvatarMomentViewportCamera then
					Data.viewportFrame.CurrentCamera = nil
				end
				AvatarMomentViewportCamera:Destroy()
				releasePage(RetainPageResult)
				Callback()
			end
		end,
		getOwnerScene = function()
			-- upvalues: Owner (ref)
			return if Owner == nil then nil else Owner.scene
		end
	}
end