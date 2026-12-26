-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 20.6ms ]]

local CorePackages = game:GetService("CorePackages")
local ModelUtilsModule = require(script.Parent.Parent.Utils.ModelUtils)
local UserInputService = game:GetService("UserInputService")
local FaceAnimatorService = game:FindService("FaceAnimatorService")
local CharacterUtility = require(CorePackages.Packages.Thumbnailing).CharacterUtility
local CFrameUtility = require(CorePackages.Packages.Thumbnailing).CFrameUtility
local PlayerViewRemoteEventSupportEngineFeature = game:GetEngineFeature("PlayerViewRemoteEventSupport")
local TrackerStreamAnimation = nil
local StreamAnimationV2 = nil
local SelfViewRestorePoseSynchronization = game:DefineFastFlag("SelfViewRestorePoseSynchronization", false)
local DebugSelfViewPerfBenchmark = game:DefineFastFlag("DebugSelfViewPerfBenchmark", false)
local GetFFlagSelfViewVisibilityFixFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagSelfViewVisibilityFix
local RunService = game:GetService("RunService")
local Y = 1.31
local A = 0
local Connection = nil
local CharacterAddedConnection = nil
local StoppedConnections = {}
local T = {}
local Animator = nil
local AnimationTracks = {}
local AnimationTracks1 = {}
local Color = nil
local Size = nil
local Viewport = nil
local Camera = nil
local VectorDelta: vector = Vector3.new(1.1720999479293823, 1.1811000108718872, 1.1577999591827393)
local Object = nil
local Copy = nil
local Head = nil
local Copy1 = nil
local Neck = nil
local _CFrame = nil
local Object1 = nil
local v1 = nil
local Object2 = nil
local Flag = false
local Count = 0
local StateChangedConnections = {}
local Config = {
	AnimationPlayed = "AnimationPlayed",
	AnimationPlayedCoreScript = "AnimationPlayedCoreScript",
	DescendantAdded = "DescendantAdded",
	DescendantRemoving = "DescendantRemoving",
	HeadSize = "HeadSize",
	Color = "Color",
	CharacterAdded = "CharacterAdded",
	CharacterRemoving = "CharacterRemoving",
	HumanoidStateChanged = "HumanoidStateChanged",
	FaceControlsChanged = "FaceControlsChanged"
}
local Players = game:GetService("Players")

if not Players.LocalPlayer then
	warn("Players.LocalPlayer does not exist")
end
local LocalPlayer = Players.LocalPlayer
local Flag1 = false

function setCloneDirty(p1)
	-- upvalues: A (ref)
	if p1 then
		A = 0.35
	else
		A = 0
	end
end

function createCloneAnchor()
	-- upvalues: Object (ref), Viewport (ref)
	if Object ~= nil then
		Object:Destroy()
		Object = nil
	end
	local WorldModel = Instance.new("WorldModel")
	WorldModel.Parent = Viewport
	Object = WorldModel
end

local function clearObserver(Key) --[[ Line: 112 | Recovered 19 calls inlined by the compiler ]]
	-- upvalues: StateChangedConnections (copy)
	if StateChangedConnections[Key] then
		StateChangedConnections[Key]:Disconnect()
		StateChangedConnections[Key] = nil
	end
end

function clearCloneCharacter()
	-- upvalues: Copy (ref), Object (ref)
	if Copy then
		Copy:Destroy()
		Copy = nil
	end
	if not Object then
		warn("cloneAnchor is nil, this shouldn't be possible")
		
		return
	end
	assert(Object ~= nil)
	local SelfAvatar = Object:FindFirstChild("SelfAvatar")
	
	if SelfAvatar then
		SelfAvatar:Destroy()
	end
	createCloneAnchor()
end

local function clearClone()
	-- upvalues: StateChangedConnections (copy), AnimationTracks (ref), StreamAnimationV2 (ref), Animator (ref), clearObserver (copy)
	stopRenderStepped()
	clearObserver("AnimationPlayed")
	clearObserver("AnimationPlayedCoreScript")
	for _, AnimationTrack in AnimationTracks do
		if AnimationTrack then
			AnimationTrack:Stop(0)
		end
	end
	if StreamAnimationV2 then
		StreamAnimationV2:Stop(0)
		StreamAnimationV2 = nil
	end
	Animator = nil
	AnimationTracks = {}
	clearCloneCharacter()
end

local function syncTrack(Animator, Key)
	-- upvalues: StreamAnimationV2 (ref), TrackerStreamAnimation (ref), LocalPlayer (copy), StoppedConnections (copy)
	if not Animator or not Key.Animation then return end
	local v2 = nil
	
	if not Key.Animation or not Key.Animation:IsA("Animation") then
		if Key.Animation and Key.Animation:IsA("TrackerStreamAnimation") then
			if StreamAnimationV2 then
				StreamAnimationV2:Stop(0)
			end
			TrackerStreamAnimation = Instance.new("TrackerStreamAnimation")
			assert(TrackerStreamAnimation ~= nil)
			StreamAnimationV2 = if game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then Animator:LoadStreamAnimationV2(TrackerStreamAnimation, LocalPlayer, false, false) else Animator:LoadStreamAnimationForSelfieView_deprecated(TrackerStreamAnimation, LocalPlayer)
			v2 = StreamAnimationV2
		else
			warn("No animation to clone in SelfView")
		end
	end
	if v2 then
		v2:Play()
		v2.Priority = Key.Priority
		StoppedConnections[Key] = Key.Stopped:Connect(function()
			-- upvalues: v2 (ref), StoppedConnections (upval), Key (copy)
			v2:Stop(0)
			
			if StoppedConnections[Key] then
				StoppedConnections[Key]:Disconnect()
			end
		end)
	end
end

local function updateClone(Player: Player)
	-- upvalues: clearClone (copy), ModelUtilsModule (copy), Copy (ref), T (copy), Object (ref), Camera (ref), CFrameUtility (copy), CharacterUtility (copy), VectorDelta (ref), Y (ref), Copy1 (ref), Neck (ref), _CFrame (ref), Animator (ref), SelfViewRestorePoseSynchronization (copy), TrackerStreamAnimation (ref), syncTrack (copy), StateChangedConnections (copy)
	clearClone()
	
	if not Player then return end
	assert(Player ~= nil)
	startRenderStepped(Player)
	local _ = Player.Character
	
	if not Player or not Player.Character then return end
	local Character = Player.Character
	
	if not Character then return end
	assert(Character ~= nil)
	local Animator1 = ModelUtilsModule.getAnimator(Character, 10)
	clearCloneCharacter()
	local Archivable = Character.Archivable
	Character.Archivable = true
	local Head = ModelUtilsModule.getHead(Character)
	
	if not Head then return end
	Copy = Character:Clone()
	
	if Copy == nil then return end
	assert(Copy ~= nil)
	ModelUtilsModule.resetPartOrientation(Copy)
	ModelUtilsModule.updateTransparency(Copy, T)
	ModelUtilsModule.removeTags(Copy)
	Copy.Name = "SelfAvatar"
	ModelUtilsModule.removeScripts(Copy)
	ModelUtilsModule.sanitizeCharacter(Copy)
	Character.Archivable = Archivable
	Copy.Parent = Object
	local HumanoidRootPart = Copy:FindFirstChild("HumanoidRootPart")
	
	if HumanoidRootPart then
		HumanoidRootPart.CFrame = CFrame.new(Vector3.new(0, 0, 0))
		assert(Camera ~= nil)
		
		if Head then
			local Head1 = ModelUtilsModule.getHead(Copy)
			
			if Head1 then
				assert(Head1 ~= nil)
				local HeadExtents, HeadExtents2 = CharacterUtility.CalculateHeadExtents(Copy, (CFrameUtility.CalculateTargetCFrame(Head1.CFrame)))
				local _Vector3 = Vector3.new(HeadExtents.X, HeadExtents.Y, HeadExtents.Z)
				VectorDelta = Vector3.new(HeadExtents2.X, HeadExtents2.Y, HeadExtents2.Z) - _Vector3
				assert(VectorDelta ~= nil)
				Y = Head1.Size.Y
				local _ = math.min(VectorDelta.X, VectorDelta.Y)
				local Smallest = math.min(VectorDelta.X, VectorDelta.Z)
				local Model = Instance.new("Model")
				Model.Parent = Copy
				local Head2 = ModelUtilsModule.getHead(Copy)
				Character.Archivable = true
				Copy1 = Head2:Clone()
				assert(Copy1 ~= nil)
				Copy1.CanCollide = false
				Copy1.Parent = Model
				Neck = ModelUtilsModule.getNeck(Copy, Copy1)
				_CFrame = Copy1.CFrame
				Copy1:Destroy()
				assert(_CFrame ~= nil)
				Camera.CFrame = CFrame.lookAt(_CFrame.Position + _CFrame.LookVector * (Smallest * 2) + Vector3.new(0, 0.10499999672174454, -0.25), _CFrame.Position)
				Camera.Focus = _CFrame
				Character.Archivable = Archivable
				Model:Destroy()
			end
		else
			Camera.CFrame = CFrame.lookAt(HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 2.5 + Vector3.new(0, 1.5, 0), HumanoidRootPart.Position)
			Camera.CFrame = CFrame.new(Camera.CFrame.Position) * CFrame.Angles(-0.0006981317007977319, math.pi, 0)
		end
	end
	if Copy == nil then return end
	local Humanoid = Copy:FindFirstChildWhichIsA("Humanoid")
	
	if Humanoid then
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	end
	Animator = ModelUtilsModule.getAnimator(Copy, 0)
	
	if Animator then
		if not SelfViewRestorePoseSynchronization then
			local Tracks = Animator:GetPlayingAnimationTracks()
			local PlayingAnimationTracksCoreScript = Animator:GetPlayingAnimationTracksCoreScript()
			
			for _, Value in ipairs(Tracks) do
				if Value ~= nil then
					Value:Stop(0)
					Value:Destroy()
				end
			end
			for _, Value in ipairs(PlayingAnimationTracksCoreScript) do
				if Value ~= nil then
					Value:Stop(0)
					Value:Destroy()
				end
			end
			if TrackerStreamAnimation then
				TrackerStreamAnimation:Destroy()
				TrackerStreamAnimation = nil
			end
		end
		if Animator1 then
			if SelfViewRestorePoseSynchronization then
				Animator:SynchronizeWith(Animator1)
			else
				for _, Value1 in ipairs(Animator1:GetPlayingAnimationTracksCoreScript()) do
					syncTrack(Animator, Value1)
				end
				StateChangedConnections.AnimationPlayedCoreScript = Animator1.AnimationPlayedCoreScript:Connect(function(AnimationTrack)
					-- upvalues: syncTrack (upval), Animator (upval)
					syncTrack(Animator, AnimationTrack)
				end)
			end
			setCloneDirty(false)
		end
	end
end

local function hasProperty(p1, p2)
	local _ = p1[p2]
end

function updateCachedHeadColor(p1)
	-- upvalues: Color (ref), Size (ref)
	if p1 == nil then return end
	assert(p1 ~= nil)
	
	if pcall(function()
		-- upvalues: p1 (copy)
		local _ = p1.Color
	end) then
		Color = p1.Color
		
		if pcall(function()
			-- upvalues: p1 (copy)
			local _ = p1.Size
		end) then
			Size = p1.Size
		end
	end
end

local function addHumanoidStateChangedObserver(Humanoid)
	-- upvalues: StateChangedConnections (copy)
	if not Humanoid then return end
	if not StateChangedConnections.HumanoidStateChanged then
		StateChangedConnections.HumanoidStateChanged = Humanoid.StateChanged:Connect(function(OldState, NewState)
			if OldState == Enum.HumanoidStateType.PlatformStanding and NewState == Enum.HumanoidStateType.Running then
				setCloneDirty(true)
			end
			if NewState == Enum.HumanoidStateType.GettingUp then
				setCloneDirty(true)
			end
		end)
	end
end

local function addFaceControlsObserver(FaceControls)
	-- upvalues: StateChangedConnections (copy)
	if not StateChangedConnections.FaceControlsChanged then
		StateChangedConnections.FaceControlsChanged = FaceControls.InternalFacsOverrideChanged:Connect(function()
			setCloneDirty(true)
		end)
	end
end

local function characterAdded(Character)
	-- upvalues: Viewport (ref), Object1 (ref), Head (ref), ModelUtilsModule (copy), StateChangedConnections (copy), Config (copy), Flag (ref), clearObserver (copy)
	if Viewport == nil or Object1 == nil then return end
	if not Character then return end
	Head = ModelUtilsModule.getHead(Character)
	updateCachedHeadColor(Head)
	clearObserver("DescendantAdded")
	clearObserver("DescendantRemoving")
	clearObserver("HeadSize")
	clearObserver("Color")
	local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
	
	if Humanoid and Humanoid and not StateChangedConnections[Config.HumanoidStateChanged] then
		StateChangedConnections[Config.HumanoidStateChanged] = Humanoid.StateChanged:Connect(function(OldState, NewState)
			if OldState == Enum.HumanoidStateType.PlatformStanding and NewState == Enum.HumanoidStateType.Running then
				setCloneDirty(true)
			end
			if NewState == Enum.HumanoidStateType.GettingUp then
				setCloneDirty(true)
			end
		end)
	end
	local FaceControls = Character:FindFirstChildWhichIsA("FaceControls", true)
	
	if FaceControls and not StateChangedConnections[Config.FaceControlsChanged] then
		StateChangedConnections[Config.FaceControlsChanged] = FaceControls.InternalFacsOverrideChanged:Connect(function()
			setCloneDirty(true)
		end)
	end
	StateChangedConnections.DescendantAdded = Character.DescendantAdded:Connect(function(Descendant: Humanoid)
		-- upvalues: Viewport (upval), Object1 (upval), Head (upval), ModelUtilsModule (upval), Character (copy), StateChangedConnections (upval), Config (upval)
		if Viewport == nil or Object1 == nil then return end
		if Descendant.Name == "Head" then
			Head = ModelUtilsModule.getHead(Character)
			updateCachedHeadColor(Head)
		end
		if Descendant:IsA("Humanoid") and Descendant and not StateChangedConnections[Config.HumanoidStateChanged] then
			StateChangedConnections[Config.HumanoidStateChanged] = Descendant.StateChanged:Connect(function(OldState, NewState)
				if OldState == Enum.HumanoidStateType.PlatformStanding and NewState == Enum.HumanoidStateType.Running then
					setCloneDirty(true)
				end
				if NewState == Enum.HumanoidStateType.GettingUp then
					setCloneDirty(true)
				end
			end)
		end
		if Descendant:IsA("FaceControls") and not StateChangedConnections[Config.FaceControlsChanged] then
			StateChangedConnections[Config.FaceControlsChanged] = Descendant.InternalFacsOverrideChanged:Connect(function()
				setCloneDirty(true)
			end)
		end
		if ModelUtilsModule.shouldMarkCloneDirtyForDescendant(Descendant) then
			setCloneDirty(true)
		end
	end)
	StateChangedConnections.DescendantRemoving = Character.DescendantRemoving:Connect(function(Descendant)
		-- upvalues: Viewport (upval), Object1 (upval), ModelUtilsModule (upval)
		if Viewport == nil or Object1 == nil then return end
		if Descendant and (Descendant:IsA("MeshPart") or Descendant:IsA("Accessory")) then
			if Descendant:IsA("MeshPart") and Descendant.MeshId == "" then return end
			if ModelUtilsModule.shouldMarkCloneDirtyForDescendant(Descendant) then
				setCloneDirty(true)
			end
		end
	end)
	setCloneDirty(true)
	Flag = true
end

local function createViewport()
	-- upvalues: Viewport (ref), Object1 (ref), Camera (ref)
	if Viewport then
		Viewport:Destroy()
	end
	Viewport = Instance.new("ViewportFrame")
	Viewport.Position = UDim2.new(0, 0, 0, 0)
	Viewport.Size = UDim2.new(1, 0, 1, 0)
	Viewport.BackgroundTransparency = 1
	Viewport.Parent = Object1
	Viewport.Ambient = Color3.new(0.7529411765, 0.7098039216, 0.7137254902)
	Viewport.LightColor = Color3.new(1, 0.9960784314, 0.9960784314)
	Viewport.LightDirection = Vector3.new(9.5, -12, 7.5)
	Viewport.IsMirrored = true
	local _ = Instance.new("UICorner")
	Instance.new("UICorner").Parent = Viewport
	createCloneAnchor()
	
	if Object1 then
		Object1.Destroying:Connect(clearViewportFrame)
	end
	Camera = Instance.new("Camera")
	assert(Camera ~= nil)
	Camera.FieldOfView = 70
	Viewport.CurrentCamera = Camera
	Camera.Parent = Viewport
end

function ReInit(Player: Player)
	-- upvalues: GetFFlagSelfViewVisibilityFixFunction (copy), Object2 (ref), Flag1 (ref), Head (ref), ModelUtilsModule (copy), StateChangedConnections (copy), clearClone (copy), createViewport (copy), clearObserver (copy)
	assert(Player.Character ~= nil)
	
	if GetFFlagSelfViewVisibilityFixFunction() and Object2 and not Object2.Visible then
		Flag1 = false
		
		return
	end
	Head = ModelUtilsModule.getHead(Player.Character)
	updateCachedHeadColor(Head)
	setCloneDirty(false)
	clearObserver("CharacterAdded")
	clearObserver("CharacterRemoving")
	clearClone()
	createViewport()
	playerAdded(Player)
	startRenderStepped(Player)
end

local function onCharacterAdded(Character)
	-- upvalues: CharacterAddedConnection (ref), Flag (ref), characterAdded (copy), LocalPlayer (copy), StateChangedConnections (copy), Config (copy), clearObserver (copy)
	if CharacterAddedConnection then
		CharacterAddedConnection:Disconnect()
	end
	if Flag then
		ReInit(LocalPlayer)
	else
		characterAdded(Character)
	end
	clearObserver("HumanoidStateChanged")
	local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
	
	if Humanoid and not StateChangedConnections[Config.HumanoidStateChanged] then
		StateChangedConnections[Config.HumanoidStateChanged] = Humanoid.StateChanged:Connect(function(OldState, NewState)
			if OldState == Enum.HumanoidStateType.PlatformStanding and NewState == Enum.HumanoidStateType.Running then
				setCloneDirty(true)
			end
			if NewState == Enum.HumanoidStateType.GettingUp then
				setCloneDirty(true)
			end
		end)
	end
end

local function FindInParents(AncestorName)
	-- upvalues: Object1 (ref)
	if not AncestorName then
		return nil
	elseif Object1 then
		assert(Object1 ~= nil, "Wrapper Frame cannot be nil")
		assert(AncestorName ~= nil, "Frame name cannot be nil ")
		
		return Object1:FindFirstAncestor(AncestorName)
	else
		return nil
	end
end

function clearViewportFrame()
	-- upvalues: Viewport (ref), Object1 (ref)
	if Viewport then
		Viewport:Destroy()
	end
	Object1 = nil
	stopRenderStepped()
end

local function onOuterContainerVisibilityChanged()
	-- upvalues: Object2 (ref), Flag (ref), Flag1 (ref)
	if Object2 then
		if not Object2.Visible then
			Flag1 = false
		elseif Flag then
			Flag1 = true
		else
			return
		end
	end
end

function playerAdded(Player: Player)
	-- upvalues: LocalPlayer (copy), CharacterAddedConnection (ref), StateChangedConnections (copy), onCharacterAdded (copy), characterAdded (copy), clearClone (copy), clearObserver (copy)
	if Player ~= nil and Player == LocalPlayer then
		if CharacterAddedConnection ~= nil then
			CharacterAddedConnection:Disconnect()
			CharacterAddedConnection = nil
			clearObserver("CharacterAdded")
		end
		local _ = Player.Character
		local Character = Player.Character
		CharacterAddedConnection = Player.CharacterAdded:Connect(onCharacterAdded)
		
		if Character then
			characterAdded(Character)
		end
		StateChangedConnections.CharacterAdded = Player.CharacterAdded:Connect(characterAdded)
		StateChangedConnections.CharacterRemoving = Player.CharacterRemoving:Connect(function()
			-- upvalues: StateChangedConnections (upval), clearClone (upval), clearObserver (upval)
			clearObserver("DescendantAdded")
			clearObserver("DescendantRemoving")
			clearObserver("HeadSize")
			clearObserver("Color")
			clearClone()
			clearObserver("CharacterRemoving")
		end)
	end
end

function stopRenderStepped()
	-- upvalues: Connection (ref)
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
end

function updateClonePartsColor(p1)
	-- upvalues: Head (ref), Color (ref), LocalPlayer (copy), Copy (ref)
	if pcall(function()
		-- upvalues: Head (upval)
		local _ = Head.Color
	end) and Head and Head.Color ~= Color then
		local Character = LocalPlayer.Character
		
		if not Character then return end
		assert(Character ~= nil)
		
		if not Copy then return end
		assert(Copy ~= nil)
		
		for _, Part in pairs(Character:GetChildren()) do
			if Part:IsA("MeshPart") then
				local Name = Copy:FindFirstChild(Part.Name)
				
				if Name and Name:IsA("MeshPart") and Name.Color and Part.Color then
					Name.Color = Part.Color
				end
			end
		end
	end
	Color = p1
end

function startRenderStepped(Player)
	-- upvalues: DebugSelfViewPerfBenchmark (copy), RunService (copy), Connection (ref), GetFFlagSelfViewVisibilityFixFunction (copy), Copy (ref), Object2 (ref), Flag1 (ref), Animator (ref), LocalPlayer (copy), Head (ref), ModelUtilsModule (copy), AnimationTracks1 (ref), AnimationTracks (ref), UserInputService (copy), Count (ref), Copy1 (ref), Neck (ref), _CFrame (ref), Camera (ref), VectorDelta (ref), FaceAnimatorService (copy), PlayerViewRemoteEventSupportEngineFeature (copy), Y (ref), Size (ref), Color (ref), A (ref), updateClone (copy)
	stopRenderStepped()
	Connection = (if DebugSelfViewPerfBenchmark then RunService.Heartbeat else RunService.RenderStepped):Connect(function(B: number)
		-- upvalues: DebugSelfViewPerfBenchmark (upval), GetFFlagSelfViewVisibilityFixFunction (upval), Copy (upval), Object2 (upval), Flag1 (upval), Animator (upval), LocalPlayer (upval), Head (upval), ModelUtilsModule (upval), AnimationTracks1 (upval), AnimationTracks (upval), UserInputService (upval), Count (upval), Copy1 (upval), Neck (upval), _CFrame (upval), Camera (upval), VectorDelta (upval), FaceAnimatorService (upval), PlayerViewRemoteEventSupportEngineFeature (upval), Y (upval), Size (upval), Color (upval), A (upval), updateClone (upval), Player (copy)
		if DebugSelfViewPerfBenchmark then
			debug.profilebegin("faceclone")
		end
		if GetFFlagSelfViewVisibilityFixFunction() and Copy and Object2 and not Flag1 then
			if Animator ~= nil then
				for _, PlayingAnimationTrack in pairs((Animator:GetPlayingAnimationTracks())) do
					if PlayingAnimationTrack ~= nil then
						PlayingAnimationTrack:Stop(0)
					end
				end
			end
		else
			if LocalPlayer then
				local Character = LocalPlayer.Character
				
				if not Character or Character.Parent == nil then return end
				assert(Character ~= nil)
				
				if Head == nil or Head.Parent ~= Character then
					Head = ModelUtilsModule.getHead(Character)
				end
				if Head then
					local Animator1 = ModelUtilsModule.getAnimator(Character, 0)
					
					if Animator ~= nil and Animator1 ~= nil then
						assert(Animator ~= nil)
						
						for _, PlayingAnimationTrack in pairs((Animator:GetPlayingAnimationTracks())) do
							if PlayingAnimationTrack ~= nil then
								PlayingAnimationTrack:Stop(0)
							end
						end
						AnimationTracks1 = {}
						
						for _, PlayingAnimationTrack in ipairs((Animator1:GetPlayingAnimationTracks())) do
							local Animation = PlayingAnimationTrack.Animation
							
							if Animation and Animation:IsA("Animation") and Animation.AnimationId ~= "" then
								AnimationTracks1[Animation.AnimationId] = PlayingAnimationTrack
								
								if not AnimationTracks[Animation.AnimationId] then
									AnimationTracks[Animation.AnimationId] = Animator:LoadAnimation(Animation)
								end
								local AnimationTrack = AnimationTracks[Animation.AnimationId]
								assert(AnimationTrack ~= nil)
								AnimationTrack:Play()
								AnimationTrack.TimePosition = PlayingAnimationTrack.TimePosition
								AnimationTrack.Priority = PlayingAnimationTrack.Priority
								AnimationTrack:AdjustWeight(PlayingAnimationTrack.WeightCurrent, 0.1)
							end
						end
						for AnimationTrack1 in AnimationTracks do
							local AnimationTrack = AnimationTracks[AnimationTrack1]
							
							if AnimationTrack then
								local Animation = AnimationTrack.Animation
								
								if Animation and not AnimationTracks1[Animation.AnimationId] then
									local AnimationTrack2 = AnimationTracks[Animation.AnimationId]
									
									if AnimationTrack2 ~= nil then
										AnimationTrack2:Stop(0)
									end
									AnimationTracks[Animation.AnimationId] = nil
								end
							end
						end
						for _, AnimationTrack in ipairs(Animator1:GetPlayingAnimationTracksCoreScript()) do
							for _, AnimationTrack2 in pairs((Animator:GetPlayingAnimationTracksCoreScript())) do
								if AnimationTrack2.Animation:IsA("TrackerStreamAnimation") then
									AnimationTrack2.Priority = AnimationTrack.Priority
									AnimationTrack2:AdjustWeight(AnimationTrack.WeightCurrent, 0)
								end
							end
						end
					end
				end
				local CF = nil
				local Platform = UserInputService:GetPlatform()
				
				if (Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android) and Animator ~= nil then
					for _, Value in pairs((Animator:GetPlayingAnimationTracksCoreScript())) do
						if Value.Animation:IsA("TrackerStreamAnimation") then
							local _, _
							_, CF, _ = Value:GetTrackerData()
						end
					end
				end
				Count += 1
				
				if Count == 1 then
					Count = 0
					
					if Copy then
						if not Copy1 then
							Copy1 = ModelUtilsModule.getHead(Copy)
							
							if Copy1 then
								Neck = ModelUtilsModule.getNeck(Copy, Copy1)
							end
						end
						if Copy1 then
							_CFrame = Copy1.CFrame
						end
					end
					if Camera and Copy1 then
						local Position = Copy1.Position
						local Position1 = Copy1.Position
						local _ = Copy1.CFrame
						
						if Neck then
							local Part0 = Neck.Part0
							local _ = Neck.Part1
							local C0 = Neck.C0
							local C1 = Neck.C1
							local Transform = Neck.Transform
							
							if Part0 and C0 then
								local ScaledC = Part0.CFrame * C0 * Transform * C1:Inverse()
								Position1 = Vector3.new(ScaledC.Position.X * 0.25, (Copy1.CFrame.Position.Y + ScaledC.Position.Y + ScaledC.Position.Y * 0.75) * 0.33333, ScaledC.Position.Z)
								Position = Vector3.new(ScaledC.Position.X * 0.6, (Copy1.CFrame.Position.Y + ScaledC.Position.Y + ScaledC.Position.Y * 0.75) * 0.33333, ScaledC.Position.Z)
							end
						end
						if not VectorDelta then
							warn("boundsSize is nil, this shouldn't be possible")
						end
						assert(VectorDelta ~= nil)
						
						if FaceAnimatorService and FaceAnimatorService.VideoAnimationEnabled and (CF ~= nil or PlayerViewRemoteEventSupportEngineFeature) then
							if PlayerViewRemoteEventSupportEngineFeature then
								local DeviceCameraCFrameForSelfView = game:GetService("PlayerViewService"):GetDeviceCameraCFrameForSelfView()
								local Position2 = DeviceCameraCFrameForSelfView.Position
								local Rx, Ry, Rz = DeviceCameraCFrameForSelfView:ToEulerAnglesYXZ()
								local _CFrame1 = CFrame.fromEulerAnglesYXZ(Rx, Ry, Rz)
								local Negated = -(VectorDelta.Z + 1)
								Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(_CFrame1 * (Position + Vector3.new(0, 0.105, math.floor((Negated + (if Position2.Z > 0 then math.clamp(0.5 - Position2.Z * 3, -0.5, 0.5) else 0) * Negated) * 100) / 100)), Position1), 0.5)
							elseif CF then
								local _Vector3 = Vector3.new(0, 0.105, -(VectorDelta.Z + 1))
								local Rx1, Ry1, Rz1 = CF:ToEulerAnglesXYZ()
								Camera.CFrame = CFrame.lookAt(CFrame.Angles(-Rx1 * 0.5, -Ry1 * 0.5, -Rz1 * 0.5) * (Position + _Vector3), Position1)
							end
						else
							local _Vector3 = Vector3.new(0, Y * 0.25 - 1.25, -(VectorDelta.Z + 1) + 0.125)
							
							if Character then
								local Head1 = Character:FindFirstChild("Head")
								
								if Head1 then
									local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
									
									if HumanoidRootPart then
										local ScaledInverted = HumanoidRootPart.CFrame:Inverse() * Head1.CFrame
										Camera.CFrame = CFrame.lookAt(Position + _Vector3 + Vector3.new(ScaledInverted.Position.X * 0.15 + 0.125, ScaledInverted.Position.Y, ScaledInverted.Position.Z * 0.05), Position1)
										Camera.Focus = Copy1.CFrame
									end
								end
							end
						end
					end
				end
				if Head then
					if Head.Size ~= Size then
						Size = Head.Size
						setCloneDirty(true)
					end
					if pcall(function()
						-- upvalues: Head (upval)
						local _ = Head.Color
					end) and Head.Color ~= Color then
						updateClonePartsColor(Head.Color)
					end
				end
			end
			if A > 0 then
				A -= B
				
				if A <= 0 then
					updateClone(Player)
					A = 0
				end
			end
			if DebugSelfViewPerfBenchmark then
				debug.profileend()
			end
		end
	end)
end

return function(p2, p3, p4)
	-- upvalues: Object1 (ref), GetFFlagSelfViewVisibilityFixFunction (copy), v1 (ref), Object2 (ref), onOuterContainerVisibilityChanged (copy), createViewport (copy), Players (copy), LocalPlayer (copy), StateChangedConnections (copy), clearClone (copy), clearObserver (copy)
	if not p3 then return end
	Object1 = p3
	if GetFFlagSelfViewVisibilityFixFunction() and p4 then
		v1 = p4
		local AncestorName = v1
		local Ancestor = nil
		
		if AncestorName then
			if Object1 then
				assert(Object1 ~= nil, "Wrapper Frame cannot be nil")
				assert(AncestorName ~= nil, "Frame name cannot be nil ")
				Ancestor = Object1:FindFirstAncestor(AncestorName)
			else
				Ancestor = nil
			end
		else
			Ancestor = nil
		end
		Object2 = Ancestor
		
		if Object2 then
			Object2:GetPropertyChangedSignal("Visible"):Connect(onOuterContainerVisibilityChanged)
		end
	end
	createViewport()
	playerAdded(p2)
	Players.PlayerAdded:Connect(playerAdded)
	Players.PlayerRemoving:Connect(function(Player)
		-- upvalues: LocalPlayer (upval), StateChangedConnections (upval), clearClone (upval), clearObserver (upval)
		if Player == LocalPlayer then
			clearObserver("HumanoidStateChanged")
			clearObserver("CharacterAdded")
			clearObserver("CharacterRemoving")
			clearObserver("FaceControlsChanged")
			clearClone()
		end
	end)
	startRenderStepped(p2)
	
	return clearClone
end