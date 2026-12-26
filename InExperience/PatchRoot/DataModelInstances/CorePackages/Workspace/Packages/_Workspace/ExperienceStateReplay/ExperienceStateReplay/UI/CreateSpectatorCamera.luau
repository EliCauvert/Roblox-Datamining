-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.0ms ]]

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
game:DefineFastString("ExperienceStateReplayCameraMode", "RECORDED_POV_VIEWMODEL")
local Parent = script.Parent
local CreateTemporaryOverlayModule = require(Parent.CreateTemporaryOverlay)
local FFlagDmctVideoCapturePlaybackClientEnabledModule = require(Parent.Parent.Flags.FFlagDmctVideoCapturePlaybackClientEnabled)
local FFlagExperienceStateReplayRecordedViewportEventModule = require(Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local DisplayName = nil
local CF = nil
local A = 0
local Players = {}
local B = 1
local CameraSubject = nil
local Value = 50
local Interpolated: vector = Vector3.new(0, 0, 0)
local Vector = nil
local Freecams = {}
local Clears = {}

return {
	createSpectatorCamera = function(p1)
		-- upvalues: Freecams (copy), RunService (copy), Clears (copy), Value (ref), Players (ref), B (ref), UserInputService (copy), CF (ref), Interpolated (ref), Vector (ref), Workspace (copy), FFlagDmctVideoCapturePlaybackClientEnabledModule (copy), Parent (copy), DisplayName (ref), CreateTemporaryOverlayModule (copy), CameraSubject (ref), A (ref), FFlagExperienceStateReplayRecordedViewportEventModule (copy)
		local Freecam = {}
		
		local function unbindRenderStep(Key) --[[ Line: 53 | Recovered 7 calls inlined by the compiler ]]
			-- upvalues: Freecams (upval), RunService (upval), Clears (upval), Freecam (copy)
			local Freecam1 = Freecams[Key]
			RunService:UnbindFromRenderStep(Key)
			Freecams[Key] = nil
			local Clear: () -> () = Clears[Freecam1]
			
			if Freecam1 ~= nil and Freecam1 ~= Freecam and Clear ~= nil then
				Clear()
			end
		end
		
		local function bindRenderStep(ActionName, Priority, StepFreecam) --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: RunService (upval), Freecams (upval), Freecam (copy)
			RunService:BindToRenderStep(ActionName, Priority, StepFreecam)
			Freecams[ActionName] = Freecam
		end
		
		local function unbindOwnedRenderStep(Str) --[[ Line: 66 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Freecams (upval), Freecam (copy), RunService (upval), Clears (upval), unbindRenderStep (copy)
			if Freecams[Str] == Freecam then
				unbindRenderStep(Str)
			end
		end
		
		local InputFrame = Instance.new("Frame")
		InputFrame.Name = "InputFrame"
		InputFrame.Size = UDim2.new(0.4, 0, 0.15, 0)
		InputFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		InputFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		InputFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		InputFrame.BackgroundTransparency = 0.4
		InputFrame.BorderSizePixel = 0
		InputFrame.Visible = false
		InputFrame.Parent = p1.screenGui
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		ListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Padding = UDim.new(0, 5)
		ListLayout.Parent = InputFrame
		local SpeedLabel = Instance.new("TextLabel")
		SpeedLabel.Name = "SpeedLabel"
		SpeedLabel.Size = UDim2.new(0.9, 0, 0.3, 0)
		SpeedLabel.BackgroundTransparency = 1
		SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		SpeedLabel.Font = Enum.Font.SourceSans
		SpeedLabel.TextScaled = true
		SpeedLabel.Text = "Free Cam Speed (Current: " .. math.floor(Value) .. ") Between 10 And 20000"
		SpeedLabel.Parent = InputFrame
		local SpeedTextBox = Instance.new("TextBox")
		SpeedTextBox.Name = "SpeedTextBox"
		SpeedTextBox.Size = UDim2.new(0.9, 0, 0.25, 0)
		SpeedTextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		SpeedTextBox.BackgroundTransparency = 0
		SpeedTextBox.Text = tostring((math.floor(Value)))
		SpeedTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		SpeedTextBox.TextScaled = true
		SpeedTextBox.Font = Enum.Font.SourceSans
		SpeedTextBox.ClearTextOnFocus = true
		SpeedTextBox.TextXAlignment = Enum.TextXAlignment.Center
		SpeedTextBox.Parent = InputFrame
		local ApplyButton = Instance.new("TextButton")
		ApplyButton.Name = "ApplyButton"
		ApplyButton.Size = UDim2.new(0.9, 0, 0.25, 0)
		ApplyButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
		ApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		ApplyButton.Text = "Apply Speed"
		ApplyButton.Font = Enum.Font.SourceSansBold
		ApplyButton.TextScaled = true
		ApplyButton.Parent = InputFrame
		ApplyButton.MouseButton1Click:Connect(function()
			-- upvalues: SpeedTextBox (copy), Value (upval), SpeedLabel (copy)
			local Success, Result = pcall(tonumber, SpeedTextBox.Text)
			
			if Success and type(Result) == "number" and Result >= 10 and Result <= 20000 then
				Value = Result
				SpeedLabel.Text = "Free Cam Speed (Current: " .. math.floor(Value) .. ") Between 10 And 20000"
			else
				warn("Invalid speed input: " .. SpeedTextBox.Text .. ". Please enter a number between 10 and 20000.")
				SpeedTextBox.Text = tostring((math.floor(Value)))
			end
		end)
		local Inverted = false
		
		local function updateHumanoidList()
			-- upvalues: Players (upval)
			Players = {}
			
			for _, Humanoid in ipairs(workspace:GetDescendants()) do
				if Humanoid:IsA("Humanoid") then
					table.insert(Players, Humanoid)
				end
			end
		end
		
		local function getCurrentHumanoid() --[[ Line: 167 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: updateHumanoidList (copy), Players (upval), B (upval)
			updateHumanoidList()
			
			return if #Players == 0 then nil else Players[B]
		end
		
		local function getNextHumanoid()
			-- upvalues: updateHumanoidList (copy), Players (upval), B (upval)
			updateHumanoidList()
			
			if #Players == 0 then
				return nil
			else
				B = B % #Players + 1
				
				return Players[B]
			end
		end
		
		local function getHumanoidWithName(DisplayName)
			-- upvalues: updateHumanoidList (copy), Players (upval)
			updateHumanoidList()
			
			if #Players == 0 then
				return nil
			end
			for _, Player in ipairs(Players) do
				if Player.DisplayName == DisplayName then
					return Player
				end
			end
			return nil
		end
		
		local function StepFreecam(DeltaTime: number)
			-- upvalues: Value (upval), UserInputService (upval), CF (upval), Interpolated (upval), Vector (upval), Workspace (upval)
			local ScaledValue = if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then Value * 3 else Value
			local Direction = Vector3.new(0, 0, 0)
			
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				Direction += CF.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				Direction -= CF.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				Direction += CF.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				Direction -= CF.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.E) then
				Direction += Vector3.new(0, 1, 0)
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
				Direction -= Vector3.new(0, 1, 0)
			end
			if Direction.Magnitude > 0 then
				Direction = Direction.Unit
			end
			local ScaledDirection: vector = Direction * ScaledValue
			Interpolated = Interpolated:Lerp(ScaledDirection, 1 - math.exp(-10 * DeltaTime))
			
			if ScaledDirection.Magnitude == 0 and Interpolated.Magnitude < 0.1 then
				Interpolated = Vector3.new(0, 0, 0)
			end
			CF += Interpolated * DeltaTime
			
			if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
				local MouseDelta = UserInputService:GetMouseDelta()
				local IsXAbove: boolean = Vector == nil and (MouseDelta.X > 700 or MouseDelta.Y > 300)
				local IsAbsoluteXAbove: boolean = Vector ~= nil and (math.abs(MouseDelta.X - Vector.X) > 300 or math.abs(MouseDelta.Y - Vector.Y) > 150)
				Vector = MouseDelta
				
				if not IsXAbove and not IsAbsoluteXAbove then
					local Position = CF.Position
					local ScaledRotation = CFrame.Angles(0, math.rad(-MouseDelta.X * 0.4), 0) * CF.Rotation * CFrame.Angles(math.rad(-MouseDelta.Y * 0.4), 0, 0)
					CF = CFrame.new(Position) * ScaledRotation
				end
			else
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			end
			Workspace.CurrentCamera.CFrame = CF
		end
		
		local CreateResult = nil
		
		if FFlagDmctVideoCapturePlaybackClientEnabledModule then
			CreateResult = require(Parent.RecordedPlaybackCamera).create()
			Clears[Freecam] = CreateResult.clear
		end
		local function setCameraMode(C: number)
			-- upvalues: FFlagDmctVideoCapturePlaybackClientEnabledModule (upval), Freecams (upval), RunService (upval), Clears (upval), Freecam (copy), CreateResult (ref), UserInputService (upval), InputFrame (copy), DisplayName (upval), Workspace (upval), updateHumanoidList (copy), Players (upval), setCameraMode (copy), CreateTemporaryOverlayModule (upval), p1 (copy), CF (upval), StepFreecam (copy), Inverted (ref), SpeedTextBox (copy), Value (upval), SpeedLabel (copy), CameraSubject (upval), B (upval), A (upval), unbindRenderStep (copy), bindRenderStep (copy), getCurrentHumanoid (copy)
			if FFlagDmctVideoCapturePlaybackClientEnabledModule then
				unbindRenderStep("Freecam")
				unbindRenderStep("ReplayCam")
				CreateResult.clear()
			else
				RunService:UnbindFromRenderStep("Freecam")
			end
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
			InputFrame.Visible = false
			
			if DisplayName == nil then
				if Workspace.CurrentCamera.CameraSubject == nil then
					C = math.max(1, C)
				else
					DisplayName = Workspace.CurrentCamera.CameraSubject.DisplayName
				end
			end
			if C == 0 then
				Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
				local DisplayName1 = DisplayName
				updateHumanoidList()
				local CameraSubject1 = nil
				
				if #Players == 0 then
					CameraSubject1 = nil
				else
					CameraSubject1 = nil
					
					for _, Player in ipairs(Players) do
						if Player.DisplayName == DisplayName1 then
							CameraSubject1 = Player
							break
						end
					end
				end
				if CameraSubject1 == nil then
					warn("Default humanoid not found: " .. tostring(DisplayName))
					setCameraMode(1)
				else
					Workspace.CurrentCamera.CameraSubject = CameraSubject1
					CreateTemporaryOverlayModule.showOverlay("Default Camera", 2, p1.screenGui)
				end
			else
				if C == 1 then
					Workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
					Workspace.CurrentCamera.CameraSubject = nil
					CF = Workspace.CurrentCamera.CFrame
					
					if FFlagDmctVideoCapturePlaybackClientEnabledModule then
						bindRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
					else
						RunService:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, StepFreecam)
					end
					InputFrame.Visible = Inverted
					SpeedTextBox.Text = tostring((math.floor(Value)))
					SpeedLabel.Text = "Free Cam Speed (Current: " .. math.floor(Value) .. ") Between 10 And 20000"
					CreateTemporaryOverlayModule.showOverlay("Free Camera", 2, p1.screenGui)
				elseif C == 2 then
					CameraSubject = getCurrentHumanoid()
					
					if CameraSubject then
						Workspace.CurrentCamera.CameraType = Enum.CameraType.Follow
						Workspace.CurrentCamera.CameraSubject = CameraSubject
						CreateTemporaryOverlayModule.showOverlay("Follow " .. CameraSubject.DisplayName, 2, p1.screenGui)
					else
						A = 0
						setCameraMode(0)
					end
				end
			end
		end
		
		local function cycleCameraMode()
			-- upvalues: A (upval), setCameraMode (copy)
			A = (A + 1) % 3
			setCameraMode(A)
		end
		
		local function onInputBegan(Input, GameProcessed)
			-- upvalues: A (upval), setCameraMode (copy), updateHumanoidList (copy), Players (upval), B (upval), Inverted (ref), InputFrame (copy), SpeedTextBox (copy)
			if GameProcessed then return end
			if Input.KeyCode == Enum.KeyCode.C then
				A = (A + 1) % 3
				setCameraMode(A)
			end
			if Input.KeyCode == Enum.KeyCode.N and A == 2 then
				updateHumanoidList()
				
				if #Players ~= 0 then
					B = B % #Players + 1
					local _ = Players[B]
				end
				setCameraMode(2)
			end
			if Input.KeyCode == Enum.KeyCode.V and A == 1 then
				Inverted = not Inverted
				InputFrame.Visible = Inverted
				
				if Inverted then
					SpeedTextBox:CaptureFocus()
					
					return
				end
				SpeedTextBox:ReleaseFocus()
			end
		end
		
		updateHumanoidList()
		
		if FFlagDmctVideoCapturePlaybackClientEnabledModule then
			local InputBeganConnection = UserInputService.InputBegan:Connect(onInputBegan)
			
			function p1.activateFollowRecordedCamera(p2)
				-- upvalues: Freecams (upval), RunService (upval), Clears (upval), Freecam (copy), UserInputService (upval), InputFrame (copy), CreateResult (ref), bindRenderStep (copy), unbindRenderStep (copy)
				unbindRenderStep("Freecam")
				unbindRenderStep("ReplayCam")
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				InputFrame.Visible = false
				CreateResult.activate(game:GetFastString("ExperienceStateReplayCameraMode"), bindRenderStep, p2)
			end
			
			p1.hasSyncedRecordedCamera = CreateResult.hasSyncedRecordedCamera
			p1.noteSourceClockFrameApplied = CreateResult.noteAppliedProjection
			
			if FFlagExperienceStateReplayRecordedViewportEventModule then
				p1.resetRecordedScreenContext = CreateResult.resetRecordedScreenContext
			end
			p1.screenGui.Destroying:Connect(function()
				-- upvalues: InputBeganConnection (copy), FFlagExperienceStateReplayRecordedViewportEventModule (upval), CreateResult (ref), p1 (copy), Freecams (upval), Freecam (copy), Clears (upval), RunService (upval), unbindRenderStep (copy), unbindOwnedRenderStep (copy)
				InputBeganConnection:Disconnect()
				
				if FFlagExperienceStateReplayRecordedViewportEventModule then
					CreateResult.destroy()
				end
				p1.activateFollowRecordedCamera = nil
				p1.hasSyncedRecordedCamera = nil
				p1.noteSourceClockFrameApplied = nil
				
				if FFlagExperienceStateReplayRecordedViewportEventModule then
					p1.resetRecordedScreenContext = nil
				end
				local IsFreecamMatch: boolean = Freecams.Freecam == Freecam or Freecams.ReplayCam == Freecam
				local Clear: () -> () = Clears[Freecam]
				unbindOwnedRenderStep("Freecam")
				unbindOwnedRenderStep("ReplayCam")
				if IsFreecamMatch and Clear ~= nil then
					Clear()
				end
				Clears[Freecam] = nil
			end)
		else
			UserInputService.InputBegan:Connect(onInputBegan)
		end
	end
}