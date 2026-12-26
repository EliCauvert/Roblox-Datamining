-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.5ms ]]

local AvatarAnimationLoaderModule = require(script.Parent.AvatarAnimationLoader)
local AvatarPreviewUtilsModule = require(script.Parent.AvatarPreviewUtils)
local _ = require(script.Parent.Parent.Parent.Stores.Creators.createUiStateStore)
local List = {
	"idle", "walk", "run", "jump", "fall", "climb", "swim"
}

local function waitForTrackLength(p1): boolean
	local A = 0
	while p1.Length <= 0 and A < 5 do
		task.wait(0.1)
		A += 0.1
	end
	return p1.Length > 0
end

local PackInfo = { kind = "Pack", animation = "idle" }

local function pickAnimation(Child)
	if not Child then
		return nil
	end
	local v1 = nil
	local A = -math.huge
	
	for _, Animation in Child:GetChildren() do
		if Animation:IsA("Animation") then
			local Weight = Animation:FindFirstChild("Weight")
			local Value = if Weight and Weight:IsA("NumberValue") then Weight.Value else 1
			
			if Value > 0 and A < Value then
				v1 = Animation
				A = Value
			end
		end
	end
	return v1
end

return function(p2)
	-- upvalues: AvatarAnimationLoaderModule (copy), waitForTrackLength (copy), AvatarPreviewUtilsModule (copy), List (copy), pickAnimation (copy), PackInfo (copy)
	local Loader = if p2 and p2.loader then p2.loader else AvatarAnimationLoaderModule
	local Delay = if p2 and p2.delay then p2.delay else function(Delay, p3)
		return task.delay(Delay, p3)
	end
	local Cancel = if p2 and p2.cancel then p2.cancel else function(p3)
		task.cancel(p3)
	end
	local WaitForLoad = if p2 and p2.waitForLoad then p2.waitForLoad else waitForTrackLength
	local Warn = if p2 and p2.warn then p2.warn else warn
	local Count = 0
	local List1 = {}
	local v2 = nil
	local T = {}
	local T1 = {}
	
	local function warnOnce(Key, Str, Message) --[[ Line: 106 | Recovered 15 calls inlined by the compiler ]]
		-- upvalues: T (copy), Warn (copy)
		if not T[Key] then
			T[Key] = true
			Warn(Str, Message)
		end
	end
	
	local function destroyTracks()
		-- upvalues: List1 (copy)
		for _, Value in List1 do
			pcall(function()
				-- upvalues: Value (copy)
				Value:Stop(0)
				Value:Destroy()
			end)
		end
		table.clear(List1)
	end
	
	local function destroyEmoteAnimations()
		-- upvalues: T1 (copy)
		for i, Value in T1 do
			pcall(function()
				-- upvalues: Value (copy)
				Value:Destroy()
			end)
			T1[i] = nil
		end
	end
	
	local function supersede() --[[ Line: 134 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Count (ref), v2 (ref), Cancel (copy)
		Count += 1
		
		if v2 then
			Cancel(v2)
			v2 = nil
		end
	end
	
	local function getAnimator(Object) --[[ Line: 147 | Recovered 1 call inlined by the compiler ]]
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		
		return if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
	end
	
	local function stopPlayingTracks(p3)
		for _, PlayingAnimationTrack in p3:GetPlayingAnimationTracks() do
			PlayingAnimationTrack:Stop(0)
		end
	end
	
	local function playAnimation(Animator: Animator, Animation)
		-- upvalues: List1 (copy)
		local AnimationTrack = Animator:LoadAnimation(Animation)
		table.insert(List1, AnimationTrack)
		AnimationTrack.Looped = true
		AnimationTrack:Play(0.1)
		
		return AnimationTrack
	end
	
	local function retireOtherTracks(p4, p5)
		-- upvalues: List1 (copy)
		for i = #List1, 1, -1 do
			local Item = List1[i]
			
			if Item ~= p5 then
				pcall(function()
					-- upvalues: Item (copy)
					Item:Stop(0)
					Item:Destroy()
				end)
				table.remove(List1, i)
			end
		end
		pcall(function()
			-- upvalues: p4 (copy), p5 (copy)
			for _, PlayingAnimationTrack in p4:GetPlayingAnimationTracks() do
				if PlayingAnimationTrack ~= p5 then
					PlayingAnimationTrack:Stop(0)
				end
			end
		end)
	end
	
	local function fallBackToIdle(p6, p7)
		-- upvalues: T (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List1 (copy), warnOnce (copy)
		warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", p7)
		destroyTracks()
		local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, p6)
		
		if Success then
			if Result then
				table.insert(List1, Result)
			end
		else
			warnOnce("idle", "AvatarPreview could not play the idle animation:", Result)
		end
	end
	
	local function playPack(Object, p6, Animation, Count1)
		-- upvalues: List (upval), pickAnimation (upval), T (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List1 (copy), Count (ref), v2 (ref), playAnimation (copy), WaitForLoad (copy), Delay (copy), warnOnce (copy)
		local Animate = Object:FindFirstChild("Animate")
		local List2 = {}
		
		for _, ChildName in if Animation == "all" then List else { Animation } do
			local PickAnimationResult = pickAnimation(if Animate then Animate:FindFirstChild(ChildName) else nil)
			
			if PickAnimationResult then
				table.insert(List2, PickAnimationResult)
			end
		end
		if #List2 ~= 0 then
			local A = 0
			
			local function playNext()
				-- upvalues: Count1 (copy), Count (upval), v2 (upval), destroyTracks (upval), A (ref), List2 (copy), playAnimation (upval), p6 (copy), Object (copy), T (upval), Warn (upval), AvatarPreviewUtilsModule (upval), List1 (upval), WaitForLoad (upval), Animation (copy), Delay (upval), playNext (copy), warnOnce (upval)
				if Count1 ~= Count then return end
				v2 = nil
				destroyTracks()
				A = A % #List2 + 1
				local Success, Result = pcall(playAnimation, p6, List2[A])
				
				if Success then
					task.spawn(function()
						-- upvalues: WaitForLoad (upval), Result (copy), Count1 (upval), Count (upval), Object (upval), Animation (upval), T (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List1 (upval), List2 (upval), v2 (upval), Delay (upval), playNext (upval), warnOnce (upval)
						local WaitForLoadResult = WaitForLoad(Result)
						
						if Count1 ~= Count then return end
						if not WaitForLoadResult then
							local Message: string = `the {Animation} animation did not load`
							warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
							destroyTracks()
							local Success, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
							
							if Success then
								if Result1 then
									table.insert(List1, Result1)
								end
							elseif not T.idle then
								T.idle = true
								Warn("AvatarPreview could not play the idle animation:", Result1)
							end
						elseif #List2 > 1 then
							v2 = Delay(math.max(Result.Length, 2), playNext)
						end
					end)
					
					return
				end
				warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Result)
				destroyTracks()
				local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
				
				if Success1 then
					if Result1 then
						table.insert(List1, Result1)
					end
				else
					warnOnce("idle", "AvatarPreview could not play the idle animation:", Result1)
				end
			end
			
			playNext()
			
			return
		end
		local Message: string = `the avatar has no {Animation} animation`
		warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
		destroyTracks()
		local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
		
		if Success then
			if Result then
				table.insert(List1, Result)
			end
		else
			warnOnce("idle", "AvatarPreview could not play the idle animation:", Result)
		end
	end
	
	local function playEmote(p7, p8, p9, Count1)
		-- upvalues: T1 (copy), Loader (copy), Count (ref), T (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List1 (copy), playAnimation (copy), WaitForLoad (copy), retireOtherTracks (copy), warnOnce (copy)
		task.spawn(function()
			-- upvalues: T1 (upval), p9 (copy), Loader (upval), Count1 (copy), Count (upval), p7 (copy), T (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List1 (upval), playAnimation (upval), p8 (copy), WaitForLoad (upval), retireOtherTracks (upval), warnOnce (upval)
			local Enabled = true
			local v3 = T1[p9]
			
			if not v3 then
				Enabled, v55 = pcall(Loader.loadEmoteAnimation, p9)
			end
			if Enabled and v3 then
				T1[p9] = v3
			end
			if Count1 ~= Count then return end
			if Enabled and v3 then
				local Success, Result = pcall(playAnimation, p8, v3)
				
				if Success then
					local v4 = WaitForLoad(Result)
					
					if Count1 == Count then
						if v4 then
							retireOtherTracks(p8, Result)
							
							return
						end
						local Message: string = `emote {p9} did not load`
						warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
						destroyTracks()
						local Success3, Result3 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, p7)
						
						if Success3 then
							if Result3 then
								table.insert(List1, Result3)
								
								return
							end
						else
							warnOnce("idle", "AvatarPreview could not play the idle animation:", Result3)
						end
					else
						pcall(function()
							-- upvalues: Result (copy)
							Result:Stop(0)
							Result:Destroy()
						end)
						local FoundIndex: number? = table.find(List1, Result)
						
						if FoundIndex then
							table.remove(List1, FoundIndex)
						end
					end
				else
					warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Result)
					destroyTracks()
					local Success2, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, p7)
					
					if Success2 then
						if Result2 then
							table.insert(List1, Result2)
							
							return
						end
					else
						warnOnce("idle", "AvatarPreview could not play the idle animation:", Result2)
					end
				end
			else
				local Message = if Enabled then `emote {p9} has no animation` else v3
				warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
				destroyTracks()
				local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, p7)
				
				if Success1 then
					if Result1 then
						table.insert(List1, Result1)
					end
				else
					warnOnce("idle", "AvatarPreview could not play the idle animation:", Result1)
				end
			end
		end)
	end
	
	return {
		play = function(Object, p7)
			-- upvalues: Count (ref), v2 (ref), Cancel (copy), destroyTracks (copy), PackInfo (upval), stopPlayingTracks (copy), T (copy), Warn (copy), AvatarPreviewUtilsModule (upval), List1 (copy), T1 (copy), Loader (copy), playAnimation (copy), WaitForLoad (copy), retireOtherTracks (copy), playPack (copy), warnOnce (copy), supersede (copy), getAnimator (copy)
			supersede()
			local Animator = getAnimator(Object)
			
			if not Animator then
				destroyTracks()
				
				return
			end
			local Count1: number = Count
			local p8 = p7 or PackInfo
			
			if p8.kind ~= "Emote" then
				destroyTracks()
				pcall(stopPlayingTracks, Animator)
			end
			if p8.kind ~= "Emote" then
				playPack(Object, Animator, p8.animation, Count1)
				
				return
			end
			local Humanoid = Object:FindFirstChildOfClass("Humanoid")
			
			if not Humanoid or Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
				local AssetId = p8.assetId
				task.spawn(function()
					-- upvalues: T1 (upval), AssetId (copy), Loader (upval), Count1 (copy), Count (upval), Object (copy), T (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List1 (upval), playAnimation (upval), Animator (copy), WaitForLoad (upval), retireOtherTracks (upval)
					local Enabled = true
					local v3 = T1[AssetId]
					
					if not v3 then
						Enabled, v55 = pcall(Loader.loadEmoteAnimation, AssetId)
					end
					if Enabled and v3 then
						T1[AssetId] = v3
					end
					if Count1 ~= Count then return end
					if Enabled and v3 then
						local Success, Result = pcall(playAnimation, Animator, v3)
						
						if Success then
							local v4 = WaitForLoad(Result)
							
							if Count1 == Count then
								if v4 then
									retireOtherTracks(Animator, Result)
									
									return
								end
								local Message: string = `emote {AssetId} did not load`
								warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
								destroyTracks()
								local Success3, Result3 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
								
								if Success3 then
									if Result3 then
										table.insert(List1, Result3)
										
										return
									end
								else
									warnOnce("idle", "AvatarPreview could not play the idle animation:", Result3)
								end
							else
								pcall(function()
									-- upvalues: Result (copy)
									Result:Stop(0)
									Result:Destroy()
								end)
								local FoundIndex: number? = table.find(List1, Result)
								
								if FoundIndex then
									table.remove(List1, FoundIndex)
								end
							end
						else
							warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Result)
							destroyTracks()
							local Success2, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
							
							if Success2 then
								if Result2 then
									table.insert(List1, Result2)
									
									return
								end
							else
								warnOnce("idle", "AvatarPreview could not play the idle animation:", Result2)
							end
						end
					else
						local Message = if Enabled then `emote {AssetId} has no animation` else v3
						warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", Message)
						destroyTracks()
						local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
						
						if Success1 then
							if Result1 then
								table.insert(List1, Result1)
							end
						else
							warnOnce("idle", "AvatarPreview could not play the idle animation:", Result1)
						end
					end
				end)
				
				return
			end
			warnOnce("animation", "AvatarPreview could not play the animation, playing idle instead:", "emotes do not play on R6 avatars")
			destroyTracks()
			local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
			
			if Success then
				if Result then
					table.insert(List1, Result)
				end
			else
				warnOnce("idle", "AvatarPreview could not play the idle animation:", Result)
			end
		end,
		stop = function()
			-- upvalues: Count (ref), v2 (ref), Cancel (copy), destroyTracks (copy), supersede (copy)
			supersede()
			destroyTracks()
		end,
		destroy = function()
			-- upvalues: Count (ref), v2 (ref), Cancel (copy), destroyTracks (copy), destroyEmoteAnimations (copy), supersede (copy)
			supersede()
			destroyTracks()
			destroyEmoteAnimations()
		end
	}
end