-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperienceWorldJoystick = require(BuildExperience.Parent.SharedFlags).FFlagBuildExperienceWorldJoystick
local _ = require(BuildExperience.WorldTouchControls.createWorldTouchInput)
local JoystickMathModule = require(BuildExperience.WorldTouchControls.joystickMath)
local ViewerCameraMathModule = require(BuildExperience.ViewerCamera.viewerCameraMath)
local ViewerWorldRaycastModule = require(BuildExperience.ViewerCamera.viewerWorldRaycast)
local Methods = {
	pick = function(p1, p2)
		-- upvalues: ViewerWorldRaycastModule (copy)
		local ViewerWorldRaycastModuleResult = ViewerWorldRaycastModule(p1, workspace, p2)
		
		return if ViewerWorldRaycastModuleResult == nil then nil else {
			position = ViewerWorldRaycastModuleResult.Position,
			normal = ViewerWorldRaycastModuleResult.Normal,
			part = ViewerWorldRaycastModuleResult.Instance
		}
	end,
	getRayDirection = function(Camera: Camera, Vector)
		return Camera:ScreenPointToRay(Vector.X, Vector.Y).Direction.Unit
	end
}

local function createInputAction(Parent, Name, Type, Inputs)
	local InputAction = Instance.new("InputAction")
	InputAction.Name = Name
	InputAction.Type = Type
	
	for _, Input in Inputs do
		local InputBinding = Instance.new("InputBinding")
		InputBinding.KeyCode = Input.KeyCode or Enum.KeyCode.None
		InputBinding.PrimaryModifier = Input.PrimaryModifier or Enum.KeyCode.None
		InputBinding.Up = Input.Up or Enum.KeyCode.None
		InputBinding.Down = Input.Down or Enum.KeyCode.None
		InputBinding.Left = Input.Left or Enum.KeyCode.None
		InputBinding.Right = Input.Right or Enum.KeyCode.None
		InputBinding.Vector2Scale = Input.Vector2Scale or Vector2.one
		InputBinding.Parent = InputAction
	end
	InputAction.Parent = Parent
	
	return InputAction
end

local function getFocusCFrame(Target, Radius: number, p1, Vector, Degrees: number, Model: Model, p2): CFrame?
	local Rotation = CFrame.lookAt(Vector3.new(0.5, 0.5, 1), Vector3.new(0, 0, 0)).Rotation
	
	if p1 == nil or Vector.X <= 1 or Vector.Y <= 1 then
		local Z = math.max(10, Radius * 2.5)
		
		return CFrame.lookAt(Target + Vector3.new(Z * 0.5, Z * 0.5, Z), Target)
	end
	local Width: number = p1.Width
	local Height: number = p1.Height
	
	if Width <= 1 or Height <= 1 then
		return nil
	end
	local Smallest = math.min(32, Width / 4, Height / 4)
	local TangentRatio = math.tan(math.rad(Degrees) / 2) * 2 / Vector.Y
	local ScaledX = (p1.Min.X + Smallest - Vector.X / 2) * TangentRatio
	local ScaledX1 = (p1.Max.X - Smallest - Vector.X / 2) * TangentRatio
	local ScaledY = (Vector.Y / 2 - p1.Max.Y + Smallest) * TangentRatio
	local ScaledY1 = (Vector.Y / 2 - p1.Min.Y - Smallest) * TangentRatio
	local ScaledXRatio = (ScaledX + ScaledX1) / 2
	local ScaledYRatio = (ScaledY + ScaledY1) / 2
	local Largest = math.max(10, Radius * math.sqrt(1 + ScaledX * ScaledX) / (ScaledXRatio - ScaledX), Radius * math.sqrt(1 + ScaledX1 * ScaledX1) / (ScaledX1 - ScaledXRatio), Radius * math.sqrt(1 + ScaledY * ScaledY) / (ScaledYRatio - ScaledY), Radius * math.sqrt(1 + ScaledY1 * ScaledY1) / (ScaledY1 - ScaledYRatio))
	
	if p2 and Model ~= nil then
		local BoundingCFrame, BoundingSize = Model:GetBoundingBox()
		local Largest1 = 10
		
		for X = -1, 1, 2 do
			for Y = -1, 1, 2 do
				for Z1 = -1, 1, 2 do
					local Vector1 = Rotation:VectorToObjectSpace(BoundingCFrame:PointToWorldSpace(BoundingSize * Vector3.new(X, Y, Z1) / 2) - Target)
					Largest1 = math.max(Largest1, Vector1.Z + 1, (-Vector1.X - ScaledX * Vector1.Z) / (ScaledXRatio - ScaledX), (Vector1.X + ScaledX1 * Vector1.Z) / (ScaledX1 - ScaledXRatio), (-Vector1.Y - ScaledY * Vector1.Z) / (ScaledYRatio - ScaledY), (Vector1.Y + ScaledY1 * Vector1.Z) / (ScaledY1 - ScaledYRatio))
				end
			end
		end
		Largest = math.max(Largest / 1.5, Largest1)
	end
	return CFrame.new(Target - Rotation:VectorToWorldSpace((Vector3.new(ScaledXRatio * Largest, ScaledYRatio * Largest, -Largest)))) * Rotation
end

local function getRecenteredCFrame(Position, CF, WorldViewportRect, Vector, Degrees: number): CFrame?
	local Negated = -CF:PointToObjectSpace(Position).Z
	
	if Negated <= 0 or WorldViewportRect.Width <= 1 or WorldViewportRect.Height <= 1 or Vector.X <= 1 or Vector.Y <= 1 then
		return nil
	else
		local TangentRatio = math.tan(math.rad(Degrees) / 2) * 2 / Vector.Y
		local MinRatio = (WorldViewportRect.Min + WorldViewportRect.Max) / 2
		local Rotation = CF.Rotation
		
		return CFrame.new(Position - Rotation:VectorToWorldSpace((Vector3.new((MinRatio.X - Vector.X / 2) * TangentRatio * Negated, (Vector.Y / 2 - MinRatio.Y) * TangentRatio * Negated, -Negated)))) * Rotation
	end
end

return function(Camera: Camera, UserInputService: UserInputService, p3, p4, p5, p6, p7)
	-- upvalues: createInputAction (copy), Methods (copy), FFlagBuildExperienceWorldJoystick (copy), ViewerCameraMathModule (copy), getRecenteredCFrame (copy), getFocusCFrame (copy), JoystickMathModule (copy)
	local p8 = p4 or game:GetService("GuiService")
	local Callback = p5 or createInputAction
	Camera.CameraType = Enum.CameraType.Scriptable
	Camera.CFrame = CFrame.new(0, 150, 300) * CFrame.Angles(-0.2617993877991494, 0, 0)
	local Token = 0
	local Rx, Ry = Camera.CFrame:ToEulerAnglesYXZ()
	local Position = nil
	local Radius = 0
	local Model = nil
	local Flag = false
	local Flag1 = false
	local Data = nil
	local WorldViewportRect = nil
	local ViewportSize = Camera.ViewportSize
	local FieldOfView = Camera.FieldOfView
	local Total = 0
	local Flag2 = false
	local Data1 = nil
	local v1 = nil
	local Tbl = {}
	local Key = nil
	local _Vector2 = nil
	local v2 = nil
	local Inverted = false
	local Token1 = 0
	local v3 = nil
	local Flag3 = false
	
	local function rotateBy(Offset)
		-- upvalues: Flag (ref), Data (ref), Ry (ref), Rx (ref), Camera (copy)
		if Offset.Magnitude > 0 then
			Flag = false
			Data = nil
		end
		Ry -= Offset.X * 0.003
		Rx = math.clamp(Rx - Offset.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
		Camera.CFrame = CFrame.new(Camera.CFrame.Position) * CFrame.fromEulerAnglesYXZ(Rx, Ry, 0)
	end
	
	local function getWorldPick()
		-- upvalues: p7 (copy), Methods (upval)
		return p7 or Methods
	end
	
	local function startLook(Key1, Enabled)
		-- upvalues: Key (ref), _Vector2 (ref), p3 (copy), p7 (copy), Methods (upval), Camera (copy), v2 (ref)
		Key = Key1
		local _Vector2_1 = Vector2.new(Key1.Position.X, Key1.Position.Y)
		_Vector2 = _Vector2_1
		local IsWorldItemFunction = p3.isWorldItem
		local PickResult = if Enabled and IsWorldItemFunction ~= nil then (p7 or Methods).pick(Camera, _Vector2_1) else nil
		v2 = if PickResult == nil or IsWorldItemFunction == nil or not IsWorldItemFunction(PickResult.part) then nil else PickResult
	end
	
	local function endLook()
		-- upvalues: Key (ref), _Vector2 (ref), v2 (ref)
		Key = nil
		_Vector2 = nil
		v2 = nil
	end
	
	local function isTouchOver(Input): boolean --[[ Line: 267 | Recovered 2 calls inlined by the compiler ]]
		return Input.UserInputState == Enum.UserInputState.End or Input.UserInputState == Enum.UserInputState.Cancel
	end
	
	local function countFreeTouches(): number --[[ Line: 271 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (copy)
		local Count = 0
		
		for _, Value in Tbl do
			if not Value then
				Count += 1
			end
		end
		return Count
	end
	
	local function isInputBlocked() --[[ Line: 281 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: p3 (copy), UserInputService (copy)
		return p3.getIsOpen() or UserInputService:GetFocusedTextBox() ~= nil
	end
	
	local function isChatUsingInput(): boolean
		-- upvalues: p3 (copy), p8 (copy), UserInputService (copy)
		if not p3.getIsChatOpen() then
			return false
		elseif p8.SelectedObject == nil then
			local WorldChatTop = p3.getWorldChatTop()
			local WorldChatLeft = p3.getWorldChatLeft()
			local GuiInset = p8:GetGuiInset()
			local MouseLocation = UserInputService:GetMouseLocation()
			
			return if WorldChatTop == nil then WorldChatLeft ~= nil and WorldChatLeft + GuiInset.X <= MouseLocation.X else WorldChatTop + GuiInset.Y <= MouseLocation.Y or WorldChatLeft ~= nil and WorldChatLeft + GuiInset.X <= MouseLocation.X
		else
			return true
		end
	end
	
	local TeamCreateFreeCamera = Instance.new("InputContext")
	TeamCreateFreeCamera.Name = "TeamCreateFreeCamera"
	TeamCreateFreeCamera.Priority = 1000
	TeamCreateFreeCamera.Sink = true
	TeamCreateFreeCamera.Enabled = not isInputBlocked()
	TeamCreateFreeCamera.Parent = game:GetService("CoreGui")
	local Move = Callback(TeamCreateFreeCamera, "Move", Enum.InputActionType.Direction2D, {
		{
			Up = Enum.KeyCode.W,
			Down = Enum.KeyCode.S,
			Left = Enum.KeyCode.A,
			Right = Enum.KeyCode.D
		},
		{
			Up = Enum.KeyCode.Up,
			Down = Enum.KeyCode.Down,
			Left = Enum.KeyCode.Left,
			Right = Enum.KeyCode.Right
		},
		{ KeyCode = Enum.KeyCode.Thumbstick1 }
	})
	local Elevate = Callback(TeamCreateFreeCamera, "Elevate", Enum.InputActionType.Direction1D, {
		{ Up = Enum.KeyCode.E, Down = Enum.KeyCode.Q },
		{ Up = Enum.KeyCode.ButtonR2, Down = Enum.KeyCode.ButtonL2 }
	})
	local Sprint = Callback(TeamCreateFreeCamera, "Sprint", Enum.InputActionType.Bool, {
		{ KeyCode = Enum.KeyCode.LeftShift },
		{ KeyCode = Enum.KeyCode.RightShift }
	})
	local Look = Callback(TeamCreateFreeCamera, "Look", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.MouseRightButton } })
	local Pan = Callback(TeamCreateFreeCamera, "Pan", Enum.InputActionType.Direction2D, {
		{
			KeyCode = Enum.KeyCode.MouseDelta,
			PrimaryModifier = Enum.KeyCode.MouseRightButton,
			Vector2Scale = Vector2.new(-0.003, -0.003)
		},
		{
			KeyCode = Enum.KeyCode.TrackpadPan,
			Vector2Scale = Vector2.new(-0.042, -0.042)
		},
		{
			KeyCode = Enum.KeyCode.Thumbstick2,
			Vector2Scale = Vector2.new(-2.5, 2.5)
		}
	})
	
	local function isTouchGestureBlocked(p9)
		-- upvalues: Tbl (copy)
		for _, Value in Tbl do
			if Value then
				return true
			end
		end
		return p9
	end
	
	local TouchStartedConnection = UserInputService.TouchStarted:Connect(function(Touch, GameProcessedEvent)
		-- upvalues: Flag3 (ref), FFlagBuildExperienceWorldJoystick (upval), p6 (copy), Tbl (copy), Key (ref), _Vector2 (ref), v2 (ref), p3 (copy), UserInputService (copy), v1 (ref), Data1 (ref), startLook (copy), isInputBlocked (copy), isTouchOver (copy)
		if Flag3 then return end
		if FFlagBuildExperienceWorldJoystick and p6 ~= nil then
			for i in Tbl do
				if isTouchOver(i) then
					Tbl[i] = nil
				end
			end
			if Key ~= nil then
				local Input = Key
				
				if isTouchOver(Input) then
					Key = nil
					_Vector2 = nil
					v2 = nil
				end
			end
		end
		Tbl[Touch] = GameProcessedEvent or isInputBlocked()
		
		if Tbl[Touch] then
			v1 = nil
			Data1 = nil
		end
		if FFlagBuildExperienceWorldJoystick and p6 ~= nil and not Tbl[Touch] and Key == nil then
			startLook(Touch, true)
		end
	end)
	local TouchEndedConnection = UserInputService.TouchEnded:Connect(function(Hit)
		-- upvalues: Tbl (copy), FFlagBuildExperienceWorldJoystick (upval), Key (ref), _Vector2 (ref), v2 (ref), p3 (copy)
		Tbl[Hit] = nil
		
		if FFlagBuildExperienceWorldJoystick and Hit == Key then
			Key = nil
			_Vector2 = nil
			v2 = nil
			
			for Input, Value in Tbl do
				if not Value and (Input.UserInputState ~= Enum.UserInputState.End and Input.UserInputState ~= Enum.UserInputState.Cancel) then
					Key = Input
					_Vector2 = Vector2.new(Input.Position.X, Input.Position.Y)
					local _ = p3.isWorldItem
					v2 = nil
					break
				end
			end
		end
	end)
	local WindowFocusReleasedConnection = if FFlagBuildExperienceWorldJoystick and p6 ~= nil then UserInputService.WindowFocusReleased:Connect(function()
		-- upvalues: Tbl (copy), Key (ref), _Vector2 (ref), v2 (ref)
		table.clear(Tbl)
		Key = nil
		_Vector2 = nil
		v2 = nil
	end) else nil
	local InputChangedConnection = if FFlagBuildExperienceWorldJoystick and p6 ~= nil then UserInputService.InputChanged:Connect(function(Input)
		-- upvalues: Flag3 (ref), Key (ref), _Vector2 (ref), Data1 (ref), p3 (copy), UserInputService (copy), Tbl (copy), v2 (ref), rotateBy (copy), ViewerCameraMathModule (upval), Camera (copy), p7 (copy), Methods (upval), Flag (ref), Data (ref), countFreeTouches (copy)
		if Flag3 or Input ~= Key or _Vector2 == nil then return end
		local _Vector2_1 = Vector2.new(Input.Position.X, Input.Position.Y)
		local VectorDelta: Vector2 = _Vector2_1 - _Vector2
		_Vector2 = _Vector2_1
		
		if Data1 == nil and (not p3.getIsOpen() and UserInputService:GetFocusedTextBox() == nil) then
			if countFreeTouches() == 1 then
				local v4 = v2
				
				if v4 == nil then
					rotateBy(VectorDelta)
					
					return
				end
				local GrabResult = ViewerCameraMathModule.grab(Camera.CFrame, v4.position, v4.normal, (p7 or Methods).getRayDirection(Camera, _Vector2_1))
				
				if GrabResult ~= nil then
					Flag = false
					Data = nil
					Camera.CFrame = GrabResult
				end
				return
			end
		end
		v2 = nil
	end) else nil
	local TouchPanConnection = UserInputService.TouchPan:Connect(function(TouchPositions, TotalTranslation, _, UserInputState, p10)
		-- upvalues: FFlagBuildExperienceWorldJoystick (upval), p6 (copy), Flag3 (ref), Tbl (copy), p3 (copy), UserInputService (copy), Data1 (ref), v1 (ref), Flag (ref), Data (ref), Ry (ref), Rx (ref), Camera (copy), isInputBlocked (copy)
		if FFlagBuildExperienceWorldJoystick and p6 ~= nil then return end
		if not Flag3 then
			local Enabled = nil
			local TotalTranslationDelta = nil
			for _, Value in Tbl do
				if Value then
					Enabled = true
					if Enabled or (isInputBlocked() or #TouchPositions ~= 1 or Data1 ~= nil or UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel) then
						v1 = nil
						
						return
					end
					if UserInputState == Enum.UserInputState.Begin then
						v1 = TotalTranslation
						
						return
					end
					if UserInputState == Enum.UserInputState.Change and v1 ~= nil then
						TotalTranslationDelta = TotalTranslation - v1
						v1 = TotalTranslation
						
						if TotalTranslationDelta.Magnitude > 0 then
							Flag = false
							Data = nil
						end
						Ry -= TotalTranslationDelta.X * 0.003
						Rx = math.clamp(Rx - TotalTranslationDelta.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
						Camera.CFrame = CFrame.new(Camera.CFrame.Position) * CFrame.fromEulerAnglesYXZ(Rx, Ry, 0)
					end
					return
				end
			end
			Enabled = p10
			if not Enabled and (not p3.getIsOpen() and UserInputService:GetFocusedTextBox() == nil and #TouchPositions == 1 and Data1 == nil and UserInputState ~= Enum.UserInputState.End and UserInputState ~= Enum.UserInputState.Cancel) then
				if UserInputState == Enum.UserInputState.Begin then
					v1 = TotalTranslation
					
					return
				end
				if UserInputState == Enum.UserInputState.Change and v1 ~= nil then
					TotalTranslationDelta = TotalTranslation - v1
					v1 = TotalTranslation
					
					if TotalTranslationDelta.Magnitude > 0 then
						Flag = false
						Data = nil
					end
					Ry -= TotalTranslationDelta.X * 0.003
					Rx = math.clamp(Rx - TotalTranslationDelta.Y * 0.003, -1.5676547341413067, 1.5676547341413067)
					Camera.CFrame = CFrame.new(Camera.CFrame.Position) * CFrame.fromEulerAnglesYXZ(Rx, Ry, 0)
				end
				return
			end
		end
		v1 = nil
	end)
	local TouchPinchConnection = UserInputService.TouchPinch:Connect(function(_, Scale: number, _, UserInputState, p11)
		-- upvalues: Flag3 (ref), Tbl (copy), p3 (copy), UserInputService (copy), Data1 (ref), v1 (ref), Camera (copy), Position (ref), Flag (ref), Data (ref), isInputBlocked (copy)
		if not Flag3 then
			local Enabled = nil
			for _, Value in Tbl do
				if Value then
					Enabled = true
					if Enabled or (isInputBlocked() or UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel) then
						Data1 = nil
						
						return
					end
					if Scale > 0 and Scale < math.huge then
						if UserInputState == Enum.UserInputState.Begin then
							v1 = nil
							Data1 = {
								cframe = Camera.CFrame,
								distance = if Position == nil then 300 else math.max(1, (Camera.CFrame.Position - Position).Magnitude),
								scale = Scale
							}
							
							return
						end
						if UserInputState == Enum.UserInputState.Change and Data1 ~= nil then
							if Scale ~= Data1.scale then
								Flag = false
								Data = nil
							end
							Camera.CFrame = CFrame.new(Data1.cframe.Position + Data1.cframe.LookVector * (Data1.distance - math.clamp(Data1.distance * (Data1.scale / Scale) ^ 0.35, 1, 100000))) * Data1.cframe.Rotation
						end
						return
					end
					return
				end
			end
			Enabled = p11
			if not Enabled and (not p3.getIsOpen() and UserInputService:GetFocusedTextBox() == nil and UserInputState ~= Enum.UserInputState.End and UserInputState ~= Enum.UserInputState.Cancel) then
				if Scale > 0 and Scale < math.huge then
					if UserInputState == Enum.UserInputState.Begin then
						v1 = nil
						Data1 = {
							cframe = Camera.CFrame,
							distance = if Position == nil then 300 else math.max(1, (Camera.CFrame.Position - Position).Magnitude),
							scale = Scale
						}
						
						return
					end
					if UserInputState == Enum.UserInputState.Change and Data1 ~= nil then
						if Scale ~= Data1.scale then
							Flag = false
							Data = nil
						end
						Camera.CFrame = CFrame.new(Data1.cframe.Position + Data1.cframe.LookVector * (Data1.distance - math.clamp(Data1.distance * (Data1.scale / Scale) ^ 0.35, 1, 100000))) * Data1.cframe.Rotation
					end
					return
				end
				return
			end
		end
		Data1 = nil
	end)
	
	local function reportSettling(Callback: (any) -> ())
		-- upvalues: Token (ref), Token1 (ref), p3 (copy), Inverted (ref), Position (ref), Flag (ref), Flag2 (ref), Data (ref), v3 (ref)
		if Token ~= Token1 then
			Token1 = Token
			local FocusRequest = p3.getFocusRequest()
			Inverted = Position ~= nil and not (FocusRequest ~= nil and FocusRequest.isInWorld == true)
		end
		if not Flag or not Flag2 and Data == nil then
			Inverted = false
		end
		if v3 ~= Inverted then
			v3 = Inverted
			Callback(Inverted)
		end
	end
	
	return {
		step = function(A: number)
			-- upvalues: Flag3 (ref), p3 (copy), Camera (copy), p8 (copy), UserInputService (copy), WorldViewportRect (ref), ViewportSize (ref), FieldOfView (ref), Total (ref), Flag2 (ref), Position (ref), Model (ref), Flag (ref), Data (ref), Token (ref), Radius (ref), Flag1 (ref), Data1 (ref), v1 (ref), getRecenteredCFrame (upval), getFocusCFrame (upval), Rx (ref), Ry (ref), FFlagBuildExperienceWorldJoystick (upval), p6 (copy), reportSettling (copy), TeamCreateFreeCamera (copy), isChatUsingInput (copy), Look (copy), Pan (copy), Sprint (copy), Move (copy), Elevate (copy), JoystickMathModule (upval), isInputBlocked (copy)
			if Flag3 then return end
			local WorldViewportRect1 = p3.getWorldViewportRect()
			local WorldChatTop = p3.getWorldChatTop()
			local WorldChatLeft = p3.getWorldChatLeft()
			local ViewportSize1 = Camera.ViewportSize
			local v4: Rect? = nil
			
			if WorldViewportRect1 ~= nil then
				local GuiInset = p8:GetGuiInset()
				local _Rect = Rect.new(WorldViewportRect1.Min + GuiInset, WorldViewportRect1.Max + GuiInset)
				
				if WorldChatTop ~= nil then
					WorldChatTop += GuiInset.Y
				end
				if WorldChatLeft ~= nil then
					WorldChatLeft += GuiInset.X
				end
				local _Vector2 = Vector2.new(math.clamp(_Rect.Min.X, 0, ViewportSize1.X), (math.clamp(_Rect.Min.Y, 0, ViewportSize1.Y)))
				local Largest = math.max(_Vector2.X, (math.min(ViewportSize1.X, _Rect.Max.X, WorldChatLeft or math.huge)))
				local Smallest = math.min(ViewportSize1.Y, _Rect.Max.Y)
				WorldViewportRect1 = Rect.new(_Vector2, Vector2.new(Largest, (math.max(_Vector2.Y, (math.min(Smallest, WorldChatTop or math.huge))))))
				local Y = if UserInputService.OnScreenKeyboardVisible then UserInputService.OnScreenKeyboardSize.Y else 0
				v4 = Rect.new(_Vector2, Vector2.new(Largest, (math.max(math.min(Smallest, if WorldChatTop == nil then math.huge else WorldChatTop + Y), (math.min(Smallest, _Vector2.Y + (Smallest - _Vector2.Y) * 0.3))))))
			end
			if WorldViewportRect1 == WorldViewportRect and ViewportSize1 == ViewportSize and Camera.FieldOfView == FieldOfView then
				Total += A
			else
				WorldViewportRect = WorldViewportRect1
				ViewportSize = ViewportSize1
				FieldOfView = Camera.FieldOfView
				Total = 0
				Flag2 = true
			end
			local FocusRequest = p3.getFocusRequest()
			
			if FocusRequest == nil then
				Position = nil
				Model = nil
				Flag = false
				Data = nil
			end
			if FocusRequest ~= nil and FocusRequest.token ~= Token and FocusRequest ~= nil then
				Token = FocusRequest.token
				Data = nil
				Position = FocusRequest.position
				Radius = FocusRequest.radius
				Model = FocusRequest.model
				Flag = true
				Flag1 = false
				Flag2 = true
				Data1 = nil
				v1 = nil
				Total = 0
			end
			local Inverted: boolean = WorldViewportRect1 ~= nil and (not p3.getIsChatOpen() or (WorldChatTop ~= nil or WorldChatLeft ~= nil))
			
			if Position ~= nil and Inverted and Flag and Flag2 and Total >= 0.1 then
				Flag2 = false
				Data1 = nil
				v1 = nil
				local RecenteredCFrame = if Flag1 then getRecenteredCFrame(Position, if Data == nil then Camera.CFrame else Data.target, WorldViewportRect1, ViewportSize1, Camera.FieldOfView) else getFocusCFrame(Position, Radius, v4, ViewportSize1, Camera.FieldOfView, Model, WorldChatTop ~= nil or WorldChatLeft ~= nil)
				
				if RecenteredCFrame ~= nil then
					Flag1 = true
					Data = {
						elapsed = 0,
						start = Camera.CFrame,
						target = RecenteredCFrame
					}
				end
			end
			if Data ~= nil then
				local Data2 = Data
				Data2.elapsed += A
				local ClampedElapsed = math.clamp(Data.elapsed / 0.25, 0, 1)
				local ScaledClampedElapsed = ClampedElapsed * ClampedElapsed * (3 - ClampedElapsed * 2)
				Camera.CFrame = if ClampedElapsed == 1 then Data.target else Data.start:Lerp(Data.target, ScaledClampedElapsed)
				Rx, Ry = Camera.CFrame:ToEulerAnglesYXZ()
				
				if ClampedElapsed == 1 then
					Data = nil
				end
			end
			local SetWorldCameraSettling = p3.setWorldCameraSettling
			
			if FFlagBuildExperienceWorldJoystick and p6 ~= nil and SetWorldCameraSettling ~= nil then
				reportSettling(SetWorldCameraSettling)
			end
			local IsInputBlocked = isInputBlocked()
			TeamCreateFreeCamera.Enabled = not IsInputBlocked and not isChatUsingInput()
			
			if TeamCreateFreeCamera.Enabled then
				UserInputService.MouseBehavior = if Look:GetState() then Enum.MouseBehavior.LockCurrentPosition else Enum.MouseBehavior.Default
				local ScaledState = Pan:GetState() * A
				
				if ScaledState.Magnitude > 0 then
					Flag = false
					Data = nil
				end
				Ry += ScaledState.X
				Rx = math.clamp(Rx + ScaledState.Y, -1.5676547341413067, 1.5676547341413067)
				local _CFrame = CFrame.fromEulerAnglesYXZ(Rx, Ry, 0)
				local B = A * 50 * (if Sprint:GetState() then 5 else 1)
				local State = Move:GetState()
				local NewPosition = Camera.CFrame.Position + (_CFrame.RightVector * State.X + _CFrame.LookVector * State.Y + Vector3.new(0, 1, 0) * Elevate:GetState()) * B
				
				if FFlagBuildExperienceWorldJoystick and p6 ~= nil then
					local CombineMoveResult = JoystickMathModule.combineMove(State, p6.getMove())
					NewPosition = Camera.CFrame.Position + (_CFrame.RightVector * CombineMoveResult.X + _CFrame.LookVector * CombineMoveResult.Y + Vector3.new(0, 1, 0) * math.clamp(Elevate:GetState() + p6.getElevate(), -1, 1)) * B
				end
				if NewPosition ~= Camera.CFrame.Position then
					Flag = false
					Data = nil
				end
				Camera.CFrame = CFrame.new(NewPosition) * _CFrame
			else
				if IsInputBlocked then
					Data1 = nil
					v1 = nil
				end
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			end
		end,
		destroy = function()
			-- upvalues: Flag3 (ref), TeamCreateFreeCamera (copy), Data (ref), Data1 (ref), v1 (ref), Tbl (copy), FFlagBuildExperienceWorldJoystick (upval), InputChangedConnection (copy), Key (ref), _Vector2 (ref), v2 (ref), WindowFocusReleasedConnection (copy), TouchStartedConnection (copy), TouchEndedConnection (copy), TouchPanConnection (copy), TouchPinchConnection (copy), UserInputService (copy)
			Flag3 = true
			TeamCreateFreeCamera:Destroy()
			Data = nil
			Data1 = nil
			v1 = nil
			table.clear(Tbl)
			
			if FFlagBuildExperienceWorldJoystick and InputChangedConnection ~= nil then
				InputChangedConnection:Disconnect()
				Key = nil
				_Vector2 = nil
				v2 = nil
			end
			if FFlagBuildExperienceWorldJoystick and WindowFocusReleasedConnection ~= nil then
				WindowFocusReleasedConnection:Disconnect()
			end
			TouchStartedConnection:Disconnect()
			TouchEndedConnection:Disconnect()
			TouchPanConnection:Disconnect()
			TouchPinchConnection:Disconnect()
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
	}
end