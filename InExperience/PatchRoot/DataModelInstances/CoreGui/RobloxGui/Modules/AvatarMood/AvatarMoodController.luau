-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.0ms ]]

local Config = {
	EmoteStopped = "currentEmoteTrackStopped",
	EmoteKeyframeReached = "emoteKeyframeReached",
	AnimationInstanceChanged = "animationInstanceChanged",
	EmoteTriggered = "localEmote",
	AnimateScriptAdded = "animateScriptAdded",
	AnimateScriptMoodAdded = "animateScriptMoodAdded",
	AnimateScriptMoodRemoved = "animateScriptMoodRemoved",
	MoodChildAdded = "moodChildAdded",
	HeadChildAdded = "headChildAdded",
	CharacterHumanoidAdded = "characterHumanoidAdded",
	HumanoidAnimatorAdded = "humanoidAnimatorAdded",
	CharacterChildAdded = "characterChildAdded",
	CharacterChildRemoved = "characterChildRemoved",
	DescendantAdded = "DescendantAdded",
	DescendantRemoving = "DescendantRemoving",
	AnimationStreamTrackPlayed = "AnimationStreamTrackPlayed",
	StreamTrackStopped = "StreamTrackStopped"
}
local Set = {
	wave = true,
	point = true,
	dance = true,
	dance2 = true,
	dance3 = true,
	laugh = true,
	cheer = true
}

return {
	EMOTE_LOOP_TRANSITION_TIME = 0.3,
	MOOD_START_DELAY = 0.1,
	new = function(p1)
		-- upvalues: Config (copy), Set (copy)
		local LocalPlayer = p1.localPlayer
		local Wait1 = p1.wait or wait
		local Delay = p1.delay or task.delay
		local Animation = nil
		local AnimationTrack = nil
		local Core = Enum.AnimationPriority.Core
		local AnimationTrack1 = nil
		local Flag = true
		local Flag1 = false
		local StoppedConnections = {}
		
		local function getPlayerHumanoid(Player: Player)
			if Player.Character then
				return Player.Character:FindFirstChildOfClass("Humanoid")
			else
				return nil
			end
		end
		
		local function getPlayerAnimator(Player: Player)
			local Humanoid = if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil
			
			if Humanoid then
				return Humanoid:FindFirstChildOfClass("Animator")
			else
				return nil
			end
		end
		
		local function switchPriority(Core1) --[[ Line: 86 | Recovered 7 calls inlined by the compiler ]]
			-- upvalues: Core (ref), AnimationTrack (ref)
			Core = Core1
			
			if AnimationTrack then
				AnimationTrack.Priority = Core
			end
		end
		
		local function disconnectAndRemoveConnection(EmoteKeyframeReached) --[[ Line: 93 | Recovered 42 calls inlined by the compiler ]]
			-- upvalues: StoppedConnections (copy)
			if StoppedConnections[EmoteKeyframeReached] ~= nil then
				StoppedConnections[EmoteKeyframeReached]:Disconnect()
				StoppedConnections[EmoteKeyframeReached] = nil
			end
		end
		
		local function resumeMoodAfterEmote()
			-- upvalues: AnimationTrack1 (ref), AnimationTrack (ref), StoppedConnections (copy), disconnectAndRemoveConnection (copy)
			AnimationTrack1 = nil
			
			if AnimationTrack ~= nil then
				AnimationTrack:Play()
			end
			disconnectAndRemoveConnection("currentEmoteTrackStopped")
			disconnectAndRemoveConnection("emoteKeyframeReached")
		end
		
		local function onEmoteTriggered(Success, AnimationTrack2)
			-- upvalues: Flag (ref), AnimationTrack (ref), AnimationTrack1 (ref), Flag1 (ref), StoppedConnections (copy), Config (upval), disconnectAndRemoveConnection (copy)
			if not Flag or AnimationTrack == nil then return end
			if Success and AnimationTrack2 then
				AnimationTrack:Stop()
				AnimationTrack1 = AnimationTrack2
				Flag1 = true
				disconnectAndRemoveConnection("currentEmoteTrackStopped")
				disconnectAndRemoveConnection("emoteKeyframeReached")
				StoppedConnections.currentEmoteTrackStopped = AnimationTrack1.Stopped:Connect(function()
					-- upvalues: AnimationTrack1 (upval), AnimationTrack (upval), Config (upval), StoppedConnections (upval), Flag1 (upval), disconnectAndRemoveConnection (upval)
					AnimationTrack1 = nil
					
					if AnimationTrack ~= nil then
						AnimationTrack:Play()
					end
					local EmoteStopped = Config.EmoteStopped
					disconnectAndRemoveConnection(EmoteStopped)
					local EmoteKeyframeReached = Config.EmoteKeyframeReached
					disconnectAndRemoveConnection(EmoteKeyframeReached)
					Flag1 = false
				end)
				StoppedConnections.emoteKeyframeReached = AnimationTrack1.KeyframeReached:Connect(function(KeyframeName)
					-- upvalues: AnimationTrack1 (upval), AnimationTrack (upval), Config (upval), StoppedConnections (upval), Flag1 (upval), disconnectAndRemoveConnection (upval)
					if KeyframeName == "End" and not AnimationTrack1.Looped then
						AnimationTrack1 = nil
						
						if AnimationTrack ~= nil then
							AnimationTrack:Play()
						end
						local EmoteStopped = Config.EmoteStopped
						disconnectAndRemoveConnection(EmoteStopped)
						local EmoteKeyframeReached = Config.EmoteKeyframeReached
						disconnectAndRemoveConnection(EmoteKeyframeReached)
						Flag1 = false
					end
				end)
			end
		end
		
		local _ = nil
		
		local function checkEmotePlaying(Humanoid): boolean
			-- upvalues: Set (upval), StoppedConnections (copy), AnimationTrack1 (ref), Flag1 (ref), AnimationTrack (ref), Wait1 (copy), checkEmotePlaying (ref), Config (upval), disconnectAndRemoveConnection (copy)
			local Flag = false
			
			for _, PlayingAnimationTrack in pairs((Humanoid:GetPlayingAnimationTracks())) do
				if PlayingAnimationTrack.IsPlaying and PlayingAnimationTrack.Animation.Parent and Set[PlayingAnimationTrack.Animation.Parent.Name] then
					disconnectAndRemoveConnection("currentEmoteTrackStopped")
					disconnectAndRemoveConnection("emoteKeyframeReached")
					AnimationTrack1 = PlayingAnimationTrack
					Flag1 = false
					AnimationTrack:Stop()
					StoppedConnections.currentEmoteTrackStopped = AnimationTrack1.Stopped:Connect(function()
						-- upvalues: Wait1 (upval), checkEmotePlaying (upval), Humanoid (copy), Flag1 (upval), AnimationTrack1 (upval), AnimationTrack (upval), Config (upval), StoppedConnections (upval), disconnectAndRemoveConnection (upval)
						Wait1(0.3)
						
						if not checkEmotePlaying(Humanoid) and not Flag1 then
							AnimationTrack1 = nil
							
							if AnimationTrack ~= nil then
								AnimationTrack:Play()
							end
							local EmoteStopped = Config.EmoteStopped
							disconnectAndRemoveConnection(EmoteStopped)
							local EmoteKeyframeReached = Config.EmoteKeyframeReached
							disconnectAndRemoveConnection(EmoteKeyframeReached)
						end
					end)
					StoppedConnections.emoteKeyframeReached = AnimationTrack1.KeyframeReached:Connect(function(KeyframeName)
						-- upvalues: Wait1 (upval), checkEmotePlaying (upval), Humanoid (copy), Flag1 (upval), AnimationTrack1 (upval), AnimationTrack (upval), Config (upval), StoppedConnections (upval), disconnectAndRemoveConnection (upval)
						if KeyframeName == "End" then
							Wait1(0.3)
							
							if not checkEmotePlaying(Humanoid) and not Flag1 then
								AnimationTrack1 = nil
								
								if AnimationTrack ~= nil then
									AnimationTrack:Play()
								end
								local EmoteStopped = Config.EmoteStopped
								disconnectAndRemoveConnection(EmoteStopped)
								local EmoteKeyframeReached = Config.EmoteKeyframeReached
								disconnectAndRemoveConnection(EmoteKeyframeReached)
							end
						end
					end)
					Flag = true
				end
			end
			return Flag
		end
		
		local function stopAndDestroyCurrentMoodTrack() --[[ Line: 207 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: AnimationTrack (ref)
			if AnimationTrack ~= nil then
				AnimationTrack:Stop()
				AnimationTrack:Destroy()
				AnimationTrack = nil
			end
		end
		
		local function stopAndDestroyCurrentMoodTrackConnections()
			-- upvalues: AnimationTrack (ref), StoppedConnections (copy), Animation (ref), disconnectAndRemoveConnection (copy), stopAndDestroyCurrentMoodTrack (copy)
			stopAndDestroyCurrentMoodTrack()
			disconnectAndRemoveConnection("currentEmoteTrackStopped")
			disconnectAndRemoveConnection("emoteKeyframeReached")
			disconnectAndRemoveConnection("animationInstanceChanged")
			disconnectAndRemoveConnection("localEmote")
			Animation = nil
		end
		
		local function updateCharacterMoodOnAnimatorAdded(_, _, p2, Animator: Animator)
			-- upvalues: AnimationTrack (ref), Animation (ref), Core (ref), Delay (copy), AnimationTrack1 (ref), StoppedConnections (copy), onEmoteTriggered (copy), disconnectAndRemoveConnection (copy)
			AnimationTrack = Animator:LoadAnimation(Animation)
			AnimationTrack.Priority = Core
			Delay(0.1, function()
				-- upvalues: AnimationTrack1 (upval), Animation (upval), AnimationTrack (upval), Animator (copy), Core (upval), StoppedConnections (upval), p2 (copy), onEmoteTriggered (upval), disconnectAndRemoveConnection (upval)
				if AnimationTrack1 == nil and Animation then
					if not AnimationTrack then
						AnimationTrack = Animator:LoadAnimation(Animation)
					end
					if AnimationTrack then
						AnimationTrack.Priority = Core
						AnimationTrack:Play()
					end
				end
				disconnectAndRemoveConnection("localEmote")
				StoppedConnections.localEmote = p2.EmoteTriggered:Connect(onEmoteTriggered)
			end)
		end
		
		local function updateCharacterMoodOnHumanoidAdded(p2, p3, Humanoid)
			-- upvalues: AnimationTrack (ref), Animation (ref), Core (ref), Delay (copy), AnimationTrack1 (ref), StoppedConnections (copy), onEmoteTriggered (copy)
			local Animator = Humanoid:FindFirstChild("Animator")
			
			if Animator then
				AnimationTrack = Animator:LoadAnimation(Animation)
				AnimationTrack.Priority = Core
				Delay(0.1, function()
					-- upvalues: AnimationTrack1 (upval), Animation (upval), AnimationTrack (upval), Animator (copy), Core (upval), StoppedConnections (upval), Humanoid (copy), onEmoteTriggered (upval)
					if AnimationTrack1 == nil and Animation then
						if not AnimationTrack then
							AnimationTrack = Animator:LoadAnimation(Animation)
						end
						if AnimationTrack then
							AnimationTrack.Priority = Core
							AnimationTrack:Play()
						end
					end
					disconnectAndRemoveConnection("localEmote")
					StoppedConnections.localEmote = Humanoid.EmoteTriggered:Connect(onEmoteTriggered)
				end)
			end
			if StoppedConnections.humanoidAnimatorAdded and StoppedConnections.humanoidAnimatorAdded ~= nil then
				StoppedConnections.humanoidAnimatorAdded:Disconnect()
				StoppedConnections.humanoidAnimatorAdded = nil
			end
			StoppedConnections.humanoidAnimatorAdded = Humanoid.ChildAdded:Connect(function(Child: Animator)
				-- upvalues: p2 (copy), p3 (copy), Humanoid (copy), AnimationTrack (upval), Animation (upval), Core (upval), Delay (upval), AnimationTrack1 (upval), StoppedConnections (upval), onEmoteTriggered (upval)
				if Child.Name == "Animator" then
					AnimationTrack = Child:LoadAnimation(Animation)
					AnimationTrack.Priority = Core
					Delay(0.1, function()
						-- upvalues: AnimationTrack1 (upval), Animation (upval), AnimationTrack (upval), Child (copy), Core (upval), StoppedConnections (upval), Humanoid (copy), onEmoteTriggered (upval)
						if AnimationTrack1 == nil and Animation then
							if not AnimationTrack then
								AnimationTrack = Child:LoadAnimation(Animation)
							end
							if AnimationTrack then
								AnimationTrack.Priority = Core
								AnimationTrack:Play()
							end
						end
						disconnectAndRemoveConnection("localEmote")
						StoppedConnections.localEmote = Humanoid.EmoteTriggered:Connect(onEmoteTriggered)
					end)
				end
			end)
		end
		
		local _ = nil
		
		local function updateCharacterMood(Character, Animation1)
			-- upvalues: Flag (ref), StoppedConnections (copy), AnimationTrack (ref), Animation (ref), updateCharacterMood (ref), updateCharacterMoodOnHumanoidAdded (copy), stopAndDestroyCurrentMoodTrack (copy)
			if Character == nil or Animation1 == nil or not Flag then return end
			if StoppedConnections.animationInstanceChanged and StoppedConnections.animationInstanceChanged ~= nil then
				StoppedConnections.animationInstanceChanged:Disconnect()
				StoppedConnections.animationInstanceChanged = nil
			end
			if StoppedConnections.characterHumanoidAdded and StoppedConnections.characterHumanoidAdded ~= nil then
				StoppedConnections.characterHumanoidAdded:Disconnect()
				StoppedConnections.characterHumanoidAdded = nil
			end
			stopAndDestroyCurrentMoodTrack()
			Animation = Animation1
			StoppedConnections.animationInstanceChanged = Animation.Changed:Connect(function(_)
				-- upvalues: updateCharacterMood (upval), Character (copy), Animation1 (copy)
				updateCharacterMood(Character, Animation1)
			end)
			local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
			
			if Humanoid then
				updateCharacterMoodOnHumanoidAdded(Character, Animation1, Humanoid)
			end
			StoppedConnections.characterHumanoidAdded = Character.ChildAdded:Connect(function(Child: Humanoid)
				-- upvalues: updateCharacterMoodOnHumanoidAdded (upval), Character (copy), Animation1 (copy), Humanoid (copy)
				if Child:IsA("Humanoid") then
					updateCharacterMoodOnHumanoidAdded(Character, Animation1, Humanoid)
				end
			end)
		end
		
		local function initAvatarMood(Object)
			-- upvalues: StoppedConnections (copy), Flag (ref), updateCharacterMood (ref), LocalPlayer (copy), AnimationTrack (ref), Config (upval), Animation (ref), disconnectAndRemoveConnection (copy), stopAndDestroyCurrentMoodTrack (copy)
			local MoodsEnabled = Object:FindFirstChild("MoodsEnabled")
			disconnectAndRemoveConnection("animateScriptMoodAdded")
			disconnectAndRemoveConnection("animateScriptMoodRemoved")
			if MoodsEnabled then
				Flag = false
				
				return
			end
			local Mood = Object:FindFirstChild("mood")
			
			if Mood then
				if #Mood:GetChildren() > 0 then
					updateCharacterMood(LocalPlayer.Character, Mood:FindFirstChildWhichIsA("Animation"))
				end
				disconnectAndRemoveConnection("moodChildAdded")
				StoppedConnections.moodChildAdded = Mood.ChildAdded:Connect(function(Child)
					-- upvalues: updateCharacterMood (upval), LocalPlayer (upval)
					if Child:IsA("Animation") then
						updateCharacterMood(LocalPlayer.Character, Child)
					end
				end)
			else
				stopAndDestroyCurrentMoodTrack()
				local EmoteStopped = Config.EmoteStopped
				disconnectAndRemoveConnection(EmoteStopped)
				local EmoteKeyframeReached = Config.EmoteKeyframeReached
				disconnectAndRemoveConnection(EmoteKeyframeReached)
				local AnimationInstanceChanged = Config.AnimationInstanceChanged
				disconnectAndRemoveConnection(AnimationInstanceChanged)
				local EmoteTriggered = Config.EmoteTriggered
				disconnectAndRemoveConnection(EmoteTriggered)
				Animation = nil
			end
			StoppedConnections.animateScriptMoodAdded = Object.ChildAdded:Connect(function(Child)
				-- upvalues: updateCharacterMood (upval), LocalPlayer (upval), StoppedConnections (upval), Flag (upval), disconnectAndRemoveConnection (upval)
				if Child.Name == "mood" then
					if #Child:GetChildren() > 0 then
						updateCharacterMood(LocalPlayer.Character, Child:GetChildren()[1])
					end
					disconnectAndRemoveConnection("moodChildAdded")
					StoppedConnections.moodChildAdded = Child.ChildAdded:Connect(function(Child)
						-- upvalues: updateCharacterMood (upval), LocalPlayer (upval)
						updateCharacterMood(LocalPlayer.Character, Child)
					end)
				elseif Child.Name == "MoodsEnabled" then
					Flag = false
				end
			end)
			StoppedConnections.animateScriptMoodRemoved = Object.ChildRemoved:Connect(function(Child)
				-- upvalues: Object (copy), updateCharacterMood (upval), LocalPlayer (upval), AnimationTrack (upval), Config (upval), StoppedConnections (upval), Animation (upval), disconnectAndRemoveConnection (upval), stopAndDestroyCurrentMoodTrack (upval)
				if Child.Name == "mood" then
					local Mood = Object:FindFirstChild("mood")
					
					if Mood then
						updateCharacterMood(LocalPlayer.Character, Mood:FindFirstChildWhichIsA("Animation"))
						
						return
					end
					stopAndDestroyCurrentMoodTrack()
					local EmoteStopped = Config.EmoteStopped
					disconnectAndRemoveConnection(EmoteStopped)
					local EmoteKeyframeReached = Config.EmoteKeyframeReached
					disconnectAndRemoveConnection(EmoteKeyframeReached)
					local AnimationInstanceChanged = Config.AnimationInstanceChanged
					disconnectAndRemoveConnection(AnimationInstanceChanged)
					local EmoteTriggered = Config.EmoteTriggered
					disconnectAndRemoveConnection(EmoteTriggered)
					Animation = nil
				end
			end)
		end
		
		local function waitForAnimateScript()
			-- upvalues: LocalPlayer (copy), initAvatarMood (copy), StoppedConnections (copy), disconnectAndRemoveConnection (copy)
			local Animate = LocalPlayer.Character:FindFirstChild("Animate")
			
			if Animate then
				initAvatarMood(Animate)
			end
			disconnectAndRemoveConnection("animateScriptAdded")
			StoppedConnections.animateScriptAdded = LocalPlayer.Character.ChildAdded:Connect(function(Child)
				-- upvalues: initAvatarMood (upval)
				if Child.Name == "Animate" then
					initAvatarMood(Child)
				end
			end)
		end
		
		local function onHeadAdded(Head)
			-- upvalues: waitForAnimateScript (copy), StoppedConnections (copy), disconnectAndRemoveConnection (copy)
			if Head:FindFirstChildWhichIsA("FaceControls") then
				waitForAnimateScript()
			end
			disconnectAndRemoveConnection("headChildAdded")
			StoppedConnections.headChildAdded = Head.ChildAdded:Connect(function(Child)
				-- upvalues: waitForAnimateScript (upval)
				if Child:IsA("FaceControls") then
					waitForAnimateScript()
				end
			end)
		end
		
		local function syncWithStreamTrack(p2)
			-- upvalues: StoppedConnections (copy), Core (ref), AnimationTrack (ref), switchPriority (copy), disconnectAndRemoveConnection (copy)
			disconnectAndRemoveConnection("StreamTrackStopped")
			switchPriority(Enum.AnimationPriority.Idle)
			StoppedConnections.StreamTrackStopped = p2.Stopped:Connect(function()
				-- upvalues: StoppedConnections (upval), Core (upval), AnimationTrack (upval), switchPriority (upval), disconnectAndRemoveConnection (upval)
				disconnectAndRemoveConnection("StreamTrackStopped")
				switchPriority(Enum.AnimationPriority.Core)
			end)
		end
		
		local function onAnimatorAdded(Animator)
			-- upvalues: StoppedConnections (copy), Config (upval), Core (ref), AnimationTrack (ref), switchPriority (copy), disconnectAndRemoveConnection (copy)
			disconnectAndRemoveConnection("AnimationStreamTrackPlayed")
			StoppedConnections.AnimationStreamTrackPlayed = Animator.AnimationStreamTrackPlayed:Connect(function(AnimationTrack1)
				-- upvalues: Config (upval), StoppedConnections (upval), Core (upval), AnimationTrack (upval), switchPriority (upval), disconnectAndRemoveConnection (upval)
				local StreamTrackStopped = Config.StreamTrackStopped
				disconnectAndRemoveConnection(StreamTrackStopped)
				switchPriority(Enum.AnimationPriority.Idle)
				StoppedConnections[Config.StreamTrackStopped] = AnimationTrack1.Stopped:Connect(function()
					-- upvalues: StoppedConnections (upval), Core (upval), AnimationTrack (upval)
					disconnectAndRemoveConnection("StreamTrackStopped")
					switchPriority(Enum.AnimationPriority.Core)
				end)
			end)
			local v1 = nil
			
			for _, AnimationStreamTrack in Animator:GetPlayingAnimationTracksCoreScript() do
				if AnimationStreamTrack:IsA("AnimationStreamTrack") then
					v1 = AnimationStreamTrack
					break
				end
			end
			if v1 then
				local StreamTrackStopped = Config.StreamTrackStopped
				disconnectAndRemoveConnection(StreamTrackStopped)
				switchPriority(Enum.AnimationPriority.Idle)
				StoppedConnections[Config.StreamTrackStopped] = v1.Stopped:Connect(function()
					-- upvalues: StoppedConnections (upval), Core (upval), AnimationTrack (upval)
					disconnectAndRemoveConnection("StreamTrackStopped")
					switchPriority(Enum.AnimationPriority.Core)
				end)
			else
				switchPriority(Enum.AnimationPriority.Core)
			end
		end
		
		local function onAnimatorRemoving(Player: Player, _)
			-- upvalues: StoppedConnections (copy), Core (ref), AnimationTrack (ref), onAnimatorAdded (copy), switchPriority (copy), disconnectAndRemoveConnection (copy)
			disconnectAndRemoveConnection("AnimationStreamTrackPlayed")
			disconnectAndRemoveConnection("StreamTrackStopped")
			switchPriority(Enum.AnimationPriority.Core)
			local Humanoid = if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil
			local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
			
			if Animator then
				onAnimatorAdded(Animator)
			end
		end
		
		local function onCharacterAdded(Player: Player, Object)
			-- upvalues: onHeadAdded (copy), StoppedConnections (copy), AnimationTrack (ref), onAnimatorAdded (copy), Config (upval), Core (ref), stopAndDestroyCurrentMoodTrack (copy), switchPriority (copy), disconnectAndRemoveConnection (copy)
			local Head = Object:FindFirstChild("Head")
			
			if Head then
				onHeadAdded(Head)
			end
			StoppedConnections.characterChildAdded = Object.ChildAdded:Connect(function(Child)
				-- upvalues: onHeadAdded (upval)
				if Child.Name == "Head" then
					onHeadAdded(Child)
				end
			end)
			StoppedConnections.characterChildRemoved = Object.ChildRemoved:Connect(function(Child)
				-- upvalues: AnimationTrack (upval), Object (copy), onHeadAdded (upval), stopAndDestroyCurrentMoodTrack (upval)
				if Child.Name == "Head" then
					stopAndDestroyCurrentMoodTrack()
					local Head = Object:FindFirstChild("Head")
					
					if Head then
						onHeadAdded(Head)
					end
				end
			end)
			StoppedConnections.DescendantAdded = Object.DescendantAdded:Connect(function(Descendant: Animator)
				-- upvalues: onAnimatorAdded (upval)
				if Descendant:IsA("Animator") then
					onAnimatorAdded(Descendant)
				end
			end)
			local Animator = Object:FindFirstChildWhichIsA("Animator", true)
			
			if Animator then
				onAnimatorAdded(Animator)
			end
			StoppedConnections.DescendantRemoving = Object.DescendantRemoving:Connect(function(Descendant: Animator)
				-- upvalues: Player (copy), Config (upval), StoppedConnections (upval), Core (upval), AnimationTrack (upval), onAnimatorAdded (upval), switchPriority (upval), disconnectAndRemoveConnection (upval)
				if Descendant:IsA("Animator") then
					local AnimationStreamTrackPlayed = Config.AnimationStreamTrackPlayed
					disconnectAndRemoveConnection(AnimationStreamTrackPlayed)
					local StreamTrackStopped = Config.StreamTrackStopped
					disconnectAndRemoveConnection(StreamTrackStopped)
					switchPriority(Enum.AnimationPriority.Core)
					local Humanoid = if Player.Character then Player.Character:FindFirstChildOfClass("Humanoid") else nil
					local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
					
					if Animator then
						onAnimatorAdded(Animator)
					end
				end
			end)
		end
		
		return {
			onCharacterAdded = function(p2)
				-- upvalues: onCharacterAdded (copy), LocalPlayer (copy)
				onCharacterAdded(LocalPlayer, p2)
			end,
			onCharacterRemoving = function(_)
				-- upvalues: AnimationTrack (ref), StoppedConnections (copy), stopAndDestroyCurrentMoodTrack (copy)
				stopAndDestroyCurrentMoodTrack()
				for _, StoppedConnection in pairs(StoppedConnections) do
					if StoppedConnection then
						StoppedConnection:Disconnect()
					end
				end
				table.clear(StoppedConnections)
			end,
			onChatted = function(Text: string)
				-- upvalues: Flag (ref), AnimationTrack (ref), LocalPlayer (copy), Set (upval), Wait1 (copy), checkEmotePlaying (ref)
				if not Flag or AnimationTrack == nil then return end
				if LocalPlayer.Character then
					local Humanoid = LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
					
					if Humanoid then
						local Segment = ""
						
						if string.sub(Text, 1, 3) == "/e " then
							Segment = string.sub(Text, 4)
						elseif string.sub(Text, 1, 7) == "/emote " then
							Segment = string.sub(Text, 8)
						end
						if Set[Segment] then
							Wait1(0.3)
							checkEmotePlaying(Humanoid)
						end
					end
				end
			end,
			getMoodTrack = function()
				-- upvalues: AnimationTrack (ref)
				return AnimationTrack
			end,
			getMoodPriority = function()
				-- upvalues: Core (ref)
				return Core
			end,
			isEnabled = function()
				-- upvalues: Flag (ref)
				return Flag
			end,
			getConnectionCount = function(): number
				-- upvalues: StoppedConnections (copy)
				local Count = 0
				
				for _ in StoppedConnections do
					Count += 1
				end
				return Count
			end
		}
	end
}