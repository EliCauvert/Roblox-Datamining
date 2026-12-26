-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local FakeInstanceModule = require(script.Parent.FakeInstance)
local CreateFakeSignalModule = require(script.Parent.createFakeSignal)
local Module = {
	createTrack = function(Animation, p1)
		-- upvalues: CreateFakeSignalModule (copy)
		local p2 = p1 or {}
		
		return {
			Priority = nil,
			IsPlaying = false,
			destroyed = false,
			playCount = 0,
			stopCount = 0,
			Animation = Animation,
			Looped = p2.looped or false,
			Stopped = CreateFakeSignalModule(),
			KeyframeReached = CreateFakeSignalModule(),
			_className = p2.className or "AnimationTrack",
			IsA = function(p3, ClassName): boolean
				return ClassName == p3._className
			end,
			Play = function(Track)
				Track.IsPlaying = true
				Track.playCount += 1
			end,
			Stop = function(Track)
				Track.IsPlaying = false
				Track.stopCount += 1
			end,
			Destroy = function(p3)
				p3.destroyed = true
			end,
			finish = function(Track)
				Track.IsPlaying = false
				Track.Stopped:Fire()
			end
		}
	end
}

function Module.createAnimator()
	-- upvalues: FakeInstanceModule (copy), CreateFakeSignalModule (copy), Module (copy)
	local Animator = FakeInstanceModule.new("Animator")
	Animator.loadedTracks = {}
	Animator.coreScriptTracks = {}
	Animator.AnimationStreamTrackPlayed = CreateFakeSignalModule()
	
	function Animator.LoadAnimation(p1, Animation)
		-- upvalues: Module (upval)
		local Track = Module.createTrack(Animation)
		table.insert(p1.loadedTracks, Track)
		
		return Track
	end
	
	function Animator.GetPlayingAnimationTracksCoreScript(p1)
		return table.clone(p1.coreScriptTracks)
	end
	
	return Animator
end

function Module.createHumanoid()
	-- upvalues: FakeInstanceModule (copy), CreateFakeSignalModule (copy)
	local Humanoid = FakeInstanceModule.new("Humanoid")
	Humanoid.EmoteTriggered = CreateFakeSignalModule()
	Humanoid.playingTracks = {}
	
	function Humanoid.GetPlayingAnimationTracks(p1)
		return table.clone(p1.playingTracks)
	end
	
	return Humanoid
end

function Module.createChatEmoteTrack(Text)
	-- upvalues: FakeInstanceModule (copy), Module (copy)
	local StringValue = FakeInstanceModule.new("StringValue", Text)
	local Animation = FakeInstanceModule.new("Animation", Text .. "Anim")
	Animation:setParent(StringValue)
	local Track = Module.createTrack(Animation)
	Track.IsPlaying = true
	
	return Track
end

function Module.createMoodFolder(Mood)
	-- upvalues: FakeInstanceModule (copy)
	local StringValue = FakeInstanceModule.new("StringValue", "mood")
	local Animation = nil
	
	if Mood then
		Animation = FakeInstanceModule.new("Animation", Mood)
		Animation:setParent(StringValue)
	end
	return StringValue, Animation
end

function Module.createCharacter(p1)
	-- upvalues: FakeInstanceModule (copy), Module (copy)
	local p2 = p1 or {}
	local Model = FakeInstanceModule.new("Model", "Character")
	local Data = {
		model = Model,
		head = FakeInstanceModule.new("MeshPart", "Head")
	}
	
	if p2.faceControls ~= false then
		Data.faceControls = FakeInstanceModule.new("FaceControls")
		Data.faceControls:setParent(Data.head)
	end
	Data.head:setParent(Model)
	
	if p2.humanoid ~= false then
		Data.humanoid = Module.createHumanoid()
		
		if p2.animator ~= false then
			Data.animator = Module.createAnimator()
			Data.animator:setParent(Data.humanoid)
		end
		Data.humanoid:setParent(Model)
	end
	if p2.animate ~= false then
		Data.animate = FakeInstanceModule.new("LocalScript", "Animate")
		
		if p2.moodsEnabled then
			FakeInstanceModule.new("BoolValue", "MoodsEnabled"):setParent(Data.animate)
		end
		if p2.mood ~= false then
			Data.moodFolder, Data.moodAnimation = Module.createMoodFolder(p2.mood or "Mood")
			Data.moodFolder:setParent(Data.animate)
		end
		Data.animate:setParent(Model)
	end
	return Data
end

function Module.createLocalPlayer()
	return { UserId = 1, Name = "LocalPlayer", Character = nil }
end

return Module