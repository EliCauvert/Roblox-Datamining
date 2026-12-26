-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local NewResult = require(game:GetService("CorePackages").Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local FFlagEmoteHelperInjectableWaitModule = require(script.Parent.Flags.FFlagEmoteHelperInjectableWait)
local Module = {
	EMOTE_LOOP_TRANSITION_WAIT_TIME = 0.3,
	EMOTE_LOOP_WAIT_TIMEOUT = 5,
	wait = if FFlagEmoteHelperInjectableWaitModule then wait else nil,
	LegacyDefaultEmotes = {
		wave = true,
		point = true,
		dance = true,
		dance2 = true,
		dance3 = true,
		laugh = true,
		cheer = true
	}
}

local function clearConnection(Connection) --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	if Connection then
		Connection:Disconnect()
	end
end

function Module.getAnyActiveDefaultChatTriggeredEmoteTrack(Player: Player)
	-- upvalues: Module (copy)
	if not Player.Character then
		return nil
	end
	local Humanoid = Player.Character:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then
		return nil
	end
	local Animator = Humanoid:FindFirstChildOfClass("Animator")
	
	if not Animator then
		return nil
	end
	for _, PlayingAnimationTrack in pairs((Animator:GetPlayingAnimationTracks())) do
		if PlayingAnimationTrack.Animation and PlayingAnimationTrack.Animation.Parent and PlayingAnimationTrack:IsA("AnimationTrack") and Module.LegacyDefaultEmotes[PlayingAnimationTrack.Animation.Parent.Name] and PlayingAnimationTrack.IsPlaying then
			return PlayingAnimationTrack
		end
	end
	return nil
end

local function waitForEmoteEventInternal(Player, AnimationTrack, p1, Callback: () -> ())
	-- upvalues: NewResult (copy), Module (copy), FFlagEmoteHelperInjectableWaitModule (copy), waitForEmoteEventInternal (copy), clearConnection (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local ClockTime = os.clock()
	local Flag = true
	
	local function v9() --[[ Line: 78 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), BindableEvent (copy)
		if Flag and BindableEvent then
			Flag = false
			BindableEvent:Fire()
		end
	end
	
	local StoppedConnection = AnimationTrack.Stopped:Connect(function()
		-- upvalues: NewResult (upval), Flag (ref), BindableEvent (copy), v9 (copy)
		NewResult:trace("EmoteHelper.waitForEmoteEventInternal: Stopped")
		v9()
	end)
	local KeyframeReachedConnection = AnimationTrack.KeyframeReached:Connect(function(KeyframeName)
		-- upvalues: AnimationTrack (copy), p1 (copy), NewResult (upval), Flag (ref), BindableEvent (copy), ClockTime (ref)
		if KeyframeName == "End" and (not AnimationTrack.Looped or p1) then
			NewResult:trace("EmoteHelper.waitForEmoteEventInternal: KeyframeReached")
			
			if Flag and BindableEvent then
				Flag = false
				BindableEvent:Fire()
			end
		else
			ClockTime = os.clock()
		end
	end)
	task.spawn(function()
		-- upvalues: ClockTime (ref), Flag (ref), Module (upval), FFlagEmoteHelperInjectableWaitModule (upval), NewResult (upval), BindableEvent (copy), v9 (copy)
		local Elapsed = os.clock() - ClockTime
		while Flag and Elapsed < Module.EMOTE_LOOP_WAIT_TIMEOUT do
			if FFlagEmoteHelperInjectableWaitModule then
				Module.wait(Module.EMOTE_LOOP_WAIT_TIMEOUT - Elapsed)
			else
				wait(Module.EMOTE_LOOP_WAIT_TIMEOUT - Elapsed)
			end
			Elapsed = os.clock() - ClockTime
		end
		if Flag then
			NewResult:trace("EmoteHelper.waitForEmoteEventInternal: Timeout!")
			v9()
		end
	end)
	BindableEvent.Event:Wait()
	BindableEvent:Destroy()
	clearConnection(StoppedConnection)
	clearConnection(KeyframeReachedConnection)
	if p1 then
		if FFlagEmoteHelperInjectableWaitModule then
			Module.wait(Module.EMOTE_LOOP_TRANSITION_WAIT_TIME)
		else
			wait(Module.EMOTE_LOOP_TRANSITION_WAIT_TIME)
		end
		local AnyActiveDefaultChatTriggeredEmoteTrack = Module.getAnyActiveDefaultChatTriggeredEmoteTrack(Player)
		
		if AnyActiveDefaultChatTriggeredEmoteTrack then
			waitForEmoteEventInternal(Player, AnyActiveDefaultChatTriggeredEmoteTrack, p1, Callback)
		elseif Callback then
			Callback()
		end
	elseif Callback then
		Callback()
	end
end

function Module.createEmoteFinishEvent(p2, p3, p4)
	-- upvalues: waitForEmoteEventInternal (copy)
	local BindableEvent = Instance.new("BindableEvent")
	task.spawn(waitForEmoteEventInternal, p2, p3, p4, function()
		-- upvalues: BindableEvent (copy)
		BindableEvent:Fire()
		BindableEvent:Destroy()
	end)
	
	return BindableEvent.Event
end

return Module