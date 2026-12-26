-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.0ms ]]

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local CreateTemporaryOverlayModule = require(script.Parent.CreateTemporaryOverlay)
local AimAlignmentProbeModule = require(script.Parent.AimAlignmentProbe)
local RecordedReticleAlignmentModule = require(script.Parent.RecordedReticleAlignment)
local RecordedScreenContextModule = require(script.Parent.RecordedScreenContext)
local ExperienceStateReplayAimAlignmentProbe = game:DefineFastFlag("ExperienceStateReplayAimAlignmentProbe", false)
local ExperienceStateReplayCenterRecordedReticle = game:DefineFastFlag("ExperienceStateReplayCenterRecordedReticle", false)
local FFlagExperienceStateReplayRestoreRecordedClothingModule = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)
local FFlagExperienceStateReplayUseRecordedCurrentCameraModule = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)
local FFlagExperienceStateReplayRecordedViewportEventModule = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

return {
	create = function()
		-- upvalues: RecordedReticleAlignmentModule (copy), FFlagExperienceStateReplayRecordedViewportEventModule (copy), ExperienceStateReplayCenterRecordedReticle (copy), ExperienceStateReplayAimAlignmentProbe (copy), RecordedScreenContextModule (copy), Workspace (copy), Players (copy), FFlagExperienceStateReplayRestoreRecordedClothingModule (copy), AimAlignmentProbeModule (copy), FFlagExperienceStateReplayUseRecordedCurrentCameraModule (copy), CreateTemporaryOverlayModule (copy)
		local T = {}
		local Model = nil
		local Flag = false
		local DescendantAddedConnection = nil
		local DescendantRemovingConnection = nil
		local T1 = {}
		local Data = nil
		local Object = nil
		local Flag1 = false
		local v1 = nil
		local Count = 0
		local v2 = nil
		local Flag2 = false
		local IsRecordedPovViewmodel = false
		local Count1 = 0
		local NewRecordedReticleAlignment = RecordedReticleAlignmentModule.create()
		local StartResult = if FFlagExperienceStateReplayRecordedViewportEventModule and (ExperienceStateReplayCenterRecordedReticle or ExperienceStateReplayAimAlignmentProbe) then RecordedScreenContextModule.start() else nil
		local Flag3 = false
		local Ancestor = nil
		local LocalTransparencyModifiers = {}
		local ClassNames = {
			"BasePart",
			"Decal",
			"Beam",
			"ParticleEmitter",
			"Trail"
		}
		
		local function clearRecordedPovCameraState() --[[ Line: 58 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Data (ref), Object (ref)
			if Data ~= nil then
				local Camera = Data.camera
				
				if Camera.Parent ~= nil then
					Camera.CameraType = Data.cameraType
					Camera.CameraSubject = Data.cameraSubject
					Camera.Focus = Data.focus
					Camera.FieldOfView = Data.fieldOfView
				end
				Data = nil
			end
			Object = nil
		end
		
		local function captureRecordedPovCameraState(Camera: Camera)
			-- upvalues: Data (ref), Object (ref), v1 (ref), Count (ref), v2 (ref), clearRecordedPovCameraState (copy)
			if Data ~= nil and Data.camera == Camera then return end
			clearRecordedPovCameraState()
			v1 = nil
			Count = 0
			
			if v2 ~= nil and v2.camera ~= Camera then
				v2 = nil
			end
			Data = {
				camera = Camera,
				cameraType = Camera.CameraType,
				cameraSubject = Camera.CameraSubject,
				focus = Camera.Focus,
				fieldOfView = Camera.FieldOfView
			}
		end
		
		local function restoreViewmodelPart(p1, Part: Part) --[[ Line: 94 | Recovered 1 call inlined by the compiler ]]
			local OriginalProperty = p1.originalProperties[Part]
			
			if OriginalProperty ~= nil then
				if OriginalProperty.anchored ~= nil and Part:IsA("BasePart") then
					Part.Anchored = OriginalProperty.anchored
				end
				Part.LocalTransparencyModifier = OriginalProperty.localTransparencyModifier
			end
		end
		
		local function hasLocalTransparencyModifier(Object): boolean
			-- upvalues: ClassNames (copy)
			for _, ClassName in ClassNames do
				if Object:IsA(ClassName) then
					return true
				end
			end
			return false
		end
		
		local function removeCachedViewmodelPart(p1, Part)
			local PartIndice = p1.partIndices[Part]
			
			if PartIndice == nil then return end
			local Part1 = p1.parts[#p1.parts]
			p1.parts[PartIndice] = Part1
			p1.parts[#p1.parts] = nil
			p1.partIndices[Part] = nil
			
			if Part1 ~= Part then
				p1.partIndices[Part1] = PartIndice
			end
			p1.originalProperties[Part] = nil
		end
		
		local function getViewmodelParts(Key)
			-- upvalues: T (ref), ClassNames (copy), restoreViewmodelPart (copy)
			local Entry = T[Key]
			
			if Entry ~= nil then
				return Entry.parts
			end
			local Config = { parts = {}, partIndices = {}, originalProperties = {} }
			
			local function addPart(Descendant: Part)
				-- upvalues: ClassNames (upval), Config (ref)
				local Flag = false
				
				for _, ClassName in ClassNames do
					if Descendant:IsA(ClassName) then
						Flag = true
						break
					end
				end
				if Flag and Config.partIndices[Descendant] == nil then
					table.insert(Config.parts, Descendant)
					Config.partIndices[Descendant] = #Config.parts
					Config.originalProperties[Descendant] = {
						anchored = if Descendant:IsA("BasePart") then Descendant.Anchored else nil,
						localTransparencyModifier = Descendant.LocalTransparencyModifier
					}
				end
			end
			
			for _, Descendant in Key:GetDescendants() do
				addPart(Descendant)
			end
			Config.descendantAdded = Key.DescendantAdded:Connect(addPart)
			Config.descendantRemoving = Key.DescendantRemoving:Connect(function(Descendant: Part)
				-- upvalues: Config (ref), restoreViewmodelPart (upval)
				restoreViewmodelPart(Config, Descendant)
				local Config1 = Config
				local PartIndice = Config1.partIndices[Descendant]
				
				if PartIndice == nil then return end
				local Part = Config1.parts[#Config1.parts]
				Config1.parts[PartIndice] = Part
				Config1.parts[#Config1.parts] = nil
				Config1.partIndices[Descendant] = nil
				
				if Part ~= Descendant then
					Config1.partIndices[Part] = PartIndice
				end
				Config1.originalProperties[Descendant] = nil
			end)
			T[Key] = Config
			
			return Config.parts
		end
		
		local function clearViewmodelPartState(Key)
			-- upvalues: T (ref)
			local Entry = T[Key]
			
			if Entry == nil then return end
			Entry.descendantAdded:Disconnect()
			Entry.descendantRemoving:Disconnect()
			
			for OriginalProperty1 in Entry.originalProperties do
				local OriginalProperty = Entry.originalProperties[OriginalProperty1]
				
				if OriginalProperty ~= nil then
					if OriginalProperty.anchored ~= nil and OriginalProperty1:IsA("BasePart") then
						OriginalProperty1.Anchored = OriginalProperty.anchored
					end
					OriginalProperty1.LocalTransparencyModifier = OriginalProperty.localTransparencyModifier
				end
			end
			T[Key] = nil
		end
		
		local function clearViewmodelPartStates()
			-- upvalues: T (ref), Model (ref), Flag (ref), T1 (ref), DescendantAddedConnection (ref), DescendantRemovingConnection (ref)
			local T2 = T
			T = {}
			
			for _, Value in T2 do
				Value.descendantAdded:Disconnect()
				Value.descendantRemoving:Disconnect()
				
				for OriginalProperty1 in Value.originalProperties do
					local OriginalProperty = Value.originalProperties[OriginalProperty1]
					
					if OriginalProperty ~= nil then
						if OriginalProperty.anchored ~= nil and OriginalProperty1:IsA("BasePart") then
							OriginalProperty1.Anchored = OriginalProperty.anchored
						end
						OriginalProperty1.LocalTransparencyModifier = OriginalProperty.localTransparencyModifier
					end
				end
			end
			Model = nil
			Flag = false
			T1 = {}
			
			if DescendantAddedConnection ~= nil then
				DescendantAddedConnection:Disconnect()
				DescendantAddedConnection = nil
			end
			if DescendantRemovingConnection ~= nil then
				DescendantRemovingConnection:Disconnect()
				DescendantRemovingConnection = nil
			end
		end
		
		local function clearHiddenAvatarParts() --[[ Line: 199 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: LocalTransparencyModifiers (ref), Ancestor (ref)
			for i, LocalTransparencyModifier in LocalTransparencyModifiers do
				i.LocalTransparencyModifier = LocalTransparencyModifier
			end
			LocalTransparencyModifiers = {}
			Ancestor = nil
		end
		
		local function considerFirstPersonViewmodel(Descendant: Model)
			-- upvalues: Model (ref), clearViewmodelPartState (copy), Workspace (upval), T1 (ref)
			if not Descendant:IsA("Model") or Descendant.Name ~= "FirstPerson" then return end
			if Model ~= nil and Model ~= Descendant then
				local Object = Model
				clearViewmodelPartState(Object)
				
				if Object:IsDescendantOf(Workspace) then
					T1[Object] = true
				end
			end
			Model = Descendant
			T1[Descendant] = nil
		end
		
		local function reconsiderPendingFirstPersonModels(Key)
			-- upvalues: T1 (ref), Workspace (upval), Model (ref), clearViewmodelPartState (copy)
			local Models = T1
			T1 = {}
			
			for Model1 in Models do
				if Model1:IsDescendantOf(Workspace) and (Key == nil or not Model1:IsDescendantOf(Key)) and Model1:IsA("Model") and Model1.Name == "FirstPerson" then
					if Model ~= nil and Model ~= Model1 then
						local Object = Model
						clearViewmodelPartState(Object)
						
						if Object:IsDescendantOf(Workspace) then
							T1[Object] = true
						end
					end
					Model = Model1
					T1[Model1] = nil
				end
			end
		end
		
		local function findFirstPersonViewmodel()
			-- upvalues: Model (ref), Workspace (upval), clearViewmodelPartState (copy), reconsiderPendingFirstPersonModels (copy), DescendantAddedConnection (ref), considerFirstPersonViewmodel (copy), DescendantRemovingConnection (ref), T1 (ref), Flag (ref)
			if Model ~= nil then
				if Model:IsDescendantOf(Workspace) then
					return Model
				end
				local Model1 = Model
				clearViewmodelPartState(Model1)
				Model = nil
				reconsiderPendingFirstPersonModels(Model1)
			end
			if DescendantAddedConnection == nil then
				DescendantAddedConnection = Workspace.DescendantAdded:Connect(considerFirstPersonViewmodel)
				DescendantRemovingConnection = Workspace.DescendantRemoving:Connect(function(Descendant)
					-- upvalues: T1 (upval), Model (upval), clearViewmodelPartState (upval), reconsiderPendingFirstPersonModels (upval)
					T1[Descendant] = nil
					
					if Descendant == Model then
						clearViewmodelPartState(Descendant)
						Model = nil
						reconsiderPendingFirstPersonModels(Descendant)
					end
				end)
			end
			local ViewModels = Workspace:FindFirstChild("ViewModels")
			local FirstPerson = ViewModels and ViewModels:FindFirstChild("FirstPerson")
			
			if FirstPerson ~= nil and FirstPerson:IsA("Model") then
				Model = FirstPerson
				T1[FirstPerson] = nil
				
				return Model
			end
			if not Flag then
				Flag = true
				
				for _, Model2 in Workspace:GetDescendants() do
					if Model2:IsA("Model") and Model2.Name == "FirstPerson" then
						if Model ~= nil and Model ~= Model2 then
							local Object = Model
							clearViewmodelPartState(Object)
							
							if Object:IsDescendantOf(Workspace) then
								T1[Object] = true
							end
						end
						Model = Model2
						T1[Model2] = nil
					end
				end
			end
			return Model
		end
		
		local function findRecordedCamera(CurrentCamera)
			-- upvalues: Flag2 (ref), Workspace (upval), Object (ref)
			if Flag2 and CurrentCamera.Name == "Camera" and CurrentCamera.Parent == Workspace then
				Object = CurrentCamera
				
				return CurrentCamera
			end
			if Object ~= nil and (Object ~= CurrentCamera and Object:IsDescendantOf(Workspace)) and Object.Name == "Camera" then
				return Object
			end
			Object = nil
			
			for _, Camera in Workspace:GetChildren() do
				if Camera:IsA("Camera") and Camera ~= CurrentCamera and Camera.Name == "Camera" then
					Object = Camera
					
					return Object
				end
			end
			return nil
		end
		
		local function findRecordedViewport(CurrentCamera)
			-- upvalues: findRecordedCamera (copy), StartResult (copy)
			if CurrentCamera == nil then
				return nil, nil
			end
			local RecordedCamera = findRecordedCamera(CurrentCamera)
			
			if StartResult == nil then
				return RecordedCamera, nil
			else
				return RecordedCamera, StartResult.getViewportSize()
			end
		end
		
		local function isUnsetFocus(Focus): boolean --[[ Line: 337 | Recovered 2 calls inlined by the compiler ]]
			return Focus == CFrame.new() or Focus == CFrame.new(0, 0, -5)
		end
		
		local function stepAvatarVisibility(CurrentCamera)
			-- upvalues: Players (upval), Ancestor (ref), LocalTransparencyModifiers (ref), clearHiddenAvatarParts (copy)
			if CurrentCamera == nil then return end
			local Position = CurrentCamera.CFrame.Position
			local Ancestor1 = nil
			local A = 1.8
			
			for _, Player in Players:GetPlayers() do
				local Character = Player.Character
				
				if Player ~= Players.LocalPlayer and Character ~= nil then
					local Head = Character:FindFirstChild("Head")
					
					if Head ~= nil and Head:IsA("BasePart") then
						local Distance = (Head.Position - Position).Magnitude
						
						if Distance < A then
							Ancestor1 = Character
							A = Distance
						end
					end
				end
			end
			if Ancestor1 ~= Ancestor then
				clearHiddenAvatarParts()
				if Ancestor1 ~= nil then
					print("[CAMVIS] hiding camera-occupying avatar distance=" .. tostring(A))
				end
				Ancestor = Ancestor1
			end
			if Ancestor == nil then return end
			for i, LocalTransparencyModifier in LocalTransparencyModifiers do
				if not i:IsDescendantOf(Ancestor) then
					i.LocalTransparencyModifier = LocalTransparencyModifier
					LocalTransparencyModifiers[i] = nil
				end
			end
			for _, Descendant in Ancestor:GetDescendants() do
				if (Descendant:IsA("BasePart") or Descendant:IsA("Decal")) and Descendant:FindFirstAncestorOfClass("Tool") == nil then
					if LocalTransparencyModifiers[Descendant] == nil then
						LocalTransparencyModifiers[Descendant] = Descendant.LocalTransparencyModifier
					end
					Descendant.LocalTransparencyModifier = 1
				end
			end
		end
		
		local function syncRecordedCamera()
			-- upvalues: Workspace (upval), findRecordedCamera (copy), captureRecordedPovCameraState (copy), v2 (ref), Flag1 (ref), isUnsetFocus (copy)
			local CurrentCamera = Workspace.CurrentCamera
			
			if CurrentCamera == nil then return end
			local RecordedCamera = findRecordedCamera(CurrentCamera)
			
			if RecordedCamera ~= nil then
				captureRecordedPovCameraState(CurrentCamera)
				CurrentCamera.CameraType = Enum.CameraType.Scriptable
				CurrentCamera.CameraSubject = nil
				
				if RecordedCamera == CurrentCamera then
					if v2 ~= nil and v2.camera == CurrentCamera then
						if CurrentCamera.CFrame ~= v2.cframe then
							CurrentCamera.CFrame = v2.cframe
						end
						if CurrentCamera.Focus ~= v2.focus then
							CurrentCamera.Focus = v2.focus
						end
						if CurrentCamera.FieldOfView ~= v2.fieldOfView then
							CurrentCamera.FieldOfView = v2.fieldOfView
						end
					end
				else
					Flag1 = true
					CurrentCamera.CFrame = RecordedCamera.CFrame
					local Focus = RecordedCamera.Focus
					local IsUnsetFocus: boolean = isUnsetFocus(Focus)
					CurrentCamera.Focus = if IsUnsetFocus then RecordedCamera.CFrame else Focus
					CurrentCamera.FieldOfView = RecordedCamera.FieldOfView
				end
			end
		end
		
		local function stepRecordedPov()
			-- upvalues: syncRecordedCamera (copy), Workspace (upval), FFlagExperienceStateReplayRestoreRecordedClothingModule (upval), stepAvatarVisibility (copy), Object (ref), v1 (ref), Count (ref), Flag1 (ref), ExperienceStateReplayCenterRecordedReticle (upval), Flag3 (ref), FFlagExperienceStateReplayRecordedViewportEventModule (upval), NewRecordedReticleAlignment (copy), findRecordedViewport (copy), findRecordedCamera (copy), ExperienceStateReplayAimAlignmentProbe (upval), Count1 (ref), AimAlignmentProbeModule (upval), IsRecordedPovViewmodel (ref), findFirstPersonViewmodel (copy), getViewmodelParts (copy)
			syncRecordedCamera()
			local CurrentCamera = Workspace.CurrentCamera
			
			if FFlagExperienceStateReplayRestoreRecordedClothingModule then
				stepAvatarVisibility(CurrentCamera)
			end
			if CurrentCamera ~= nil and Object == nil then
				local CurrentCameraCFrame = CurrentCamera.CFrame
				
				if v1 ~= nil and CurrentCameraCFrame ~= v1 then
					Count += 1
					
					if Count >= 3 and not Flag1 then
						Flag1 = true
						print("[CAMDRV] synchronized moving in-place playback camera")
					end
				end
				v1 = CurrentCameraCFrame
			end
			if ExperienceStateReplayCenterRecordedReticle and not Flag3 then
				local Success = nil
				local Result = nil
				if FFlagExperienceStateReplayRecordedViewportEventModule then
					Success, Result = pcall(NewRecordedReticleAlignment.step, CurrentCamera, findRecordedViewport(CurrentCamera))
				else
					Success, Result = pcall(NewRecordedReticleAlignment.step, CurrentCamera, CurrentCamera and findRecordedCamera(CurrentCamera))
				end
				if not Success then
					Flag3 = true
					warn("[AIMALIGN] reticle correction failed: " .. tostring(Result))
				end
			end
			if ExperienceStateReplayAimAlignmentProbe then
				Count1 += 1
				
				if Count1 % 300 == 1 then
					local Success1 = nil
					local Result1 = nil
					if FFlagExperienceStateReplayRecordedViewportEventModule then
						Success1, Result1 = pcall(AimAlignmentProbeModule.sample, CurrentCamera, findRecordedViewport(CurrentCamera))
					else
						Success1, Result1 = pcall(AimAlignmentProbeModule.sample, CurrentCamera, CurrentCamera and findRecordedCamera(CurrentCamera))
					end
					if not Success1 then
						warn("[AIMALIGN] probe failed: " .. tostring(Result1))
					end
				end
			end
			if not IsRecordedPovViewmodel then return end
			local FirstPersonViewmodel = findFirstPersonViewmodel()
			
			if CurrentCamera == nil then return end
			for _, Part in if FirstPersonViewmodel == nil then {} else getViewmodelParts(FirstPersonViewmodel) do
				if Part:IsA("BasePart") then
					Part.Anchored = true
				end
				Part.LocalTransparencyModifier = 0
			end
		end
		
		return {
			activate = function(p1, Callback: (any, any, any) -> (), Enabled)
				-- upvalues: LocalTransparencyModifiers (ref), Ancestor (ref), clearViewmodelPartStates (copy), Data (ref), Object (ref), Flag1 (ref), v1 (ref), v2 (ref), Flag2 (ref), Count (ref), IsRecordedPovViewmodel (ref), Count1 (ref), NewRecordedReticleAlignment (copy), Flag3 (ref), FFlagExperienceStateReplayUseRecordedCurrentCameraModule (upval), CreateTemporaryOverlayModule (upval), stepRecordedPov (copy), Workspace (upval), findRecordedCamera (copy), syncRecordedCamera (copy), clearRecordedPovCameraState (copy), clearHiddenAvatarParts (copy)
				clearHiddenAvatarParts()
				clearViewmodelPartStates()
				clearRecordedPovCameraState()
				Flag1 = false
				v1 = nil
				v2 = nil
				Flag2 = false
				Count = 0
				IsRecordedPovViewmodel = false
				Count1 = 0
				NewRecordedReticleAlignment.clear()
				Flag3 = false
				Flag2 = FFlagExperienceStateReplayUseRecordedCurrentCameraModule and Enabled == true
				local Replaced = string.gsub(string.gsub(p1 or "RECORDED_POV_VIEWMODEL", "^%s+", ""), "%s+$", "")
				
				if Replaced == "" then
					Replaced = "RECORDED_POV_VIEWMODEL"
				end
				if Replaced ~= "RECORDED_POV" and Replaced ~= "RECORDED_POV_VIEWMODEL" then
					warn("Unsupported headless replay camera mode: " .. Replaced .. "; using RECORDED_POV_VIEWMODEL")
					Replaced = "RECORDED_POV_VIEWMODEL"
				end
				IsRecordedPovViewmodel = Replaced == "RECORDED_POV_VIEWMODEL"
				CreateTemporaryOverlayModule.hideOverlay()
				Callback("ReplayCam", Enum.RenderPriority.Last.Value, stepRecordedPov)
				
				if Flag2 then
					local CurrentCamera = Workspace.CurrentCamera
					
					if CurrentCamera ~= nil and findRecordedCamera(CurrentCamera) == CurrentCamera then
						syncRecordedCamera()
					end
				end
			end,
			clear = function()
				-- upvalues: LocalTransparencyModifiers (ref), Ancestor (ref), clearViewmodelPartStates (copy), Data (ref), Object (ref), Flag1 (ref), v1 (ref), v2 (ref), Flag2 (ref), Count (ref), IsRecordedPovViewmodel (ref), Count1 (ref), NewRecordedReticleAlignment (copy), Flag3 (ref), clearRecordedPovCameraState (copy), clearHiddenAvatarParts (copy)
				clearHiddenAvatarParts()
				clearViewmodelPartStates()
				clearRecordedPovCameraState()
				Flag1 = false
				v1 = nil
				v2 = nil
				Flag2 = false
				Count = 0
				IsRecordedPovViewmodel = false
				Count1 = 0
				NewRecordedReticleAlignment.clear()
				Flag3 = false
			end,
			destroy = function()
				-- upvalues: StartResult (copy)
				if StartResult ~= nil then
					StartResult.stop()
				end
			end,
			resetRecordedScreenContext = if StartResult == nil then nil else StartResult.reset,
			hasSyncedRecordedCamera = function()
				-- upvalues: Flag1 (ref)
				return Flag1
			end,
			noteAppliedProjection = function()
				-- upvalues: Flag2 (ref), Workspace (upval), findRecordedCamera (copy), v2 (ref), Flag1 (ref), isUnsetFocus (copy)
				if not Flag2 then return end
				local CurrentCamera = Workspace.CurrentCamera
				
				if CurrentCamera == nil or findRecordedCamera(CurrentCamera) ~= CurrentCamera then return end
				local Focus = CurrentCamera.Focus
				local Data = {
					camera = CurrentCamera,
					cframe = CurrentCamera.CFrame,
					focus = if IsUnsetFocus then CurrentCamera.CFrame else Focus,
					fieldOfView = CurrentCamera.FieldOfView
				}
				local IsUnsetFocus: boolean = isUnsetFocus(Focus)
				v2 = Data
				
				if not Flag1 then
					Flag1 = true
					print("[CAMDRV] synchronized recorded CurrentCamera from the source clock")
				end
			end
		}
	end
}