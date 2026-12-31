local FFlagAvatarWorkshopPreviewDynamicHeadMoodModule = require(script:FindFirstAncestor("AvatarWorkshop").Flags.FFlagAvatarWorkshopPreviewDynamicHeadMood)
local AvatarAnimationLoaderModule = require(script.Parent.AvatarAnimationLoader)
local AvatarPreviewUtilsModule = require(script.Parent.AvatarPreviewUtils)
local _ = require(script.Parent.Parent.Parent.Stores.Creators.createUiStateStore)
local list = {
	"idle", "walk", "run", "jump", "fall", "climb", "swim"
}

local function waitForTrackLength(p1): boolean
	local Count = 0
	while p1.Length <= 0 and Count < 5 do
		task.wait(0.1)
		Count += 0.1
	end
	return p1.Length > 0
end

local config = { kind = "Pack", animation = "idle" }

local function pickAnimation(Child)
	if not Child then
		return nil
	end
	local v1 = nil
	local v2 = -1e999
	
	for _, Animation in Child:GetChildren() do
		if Animation:IsA("Animation") then
			local Weight = Animation:FindFirstChild("Weight")
			local Value = if Weight and Weight:IsA("NumberValue") then Weight.Value else 1
			
			if Value > 0 and v2 < Value then
				v1 = Animation
				v2 = Value
			end
		end
	end
	return v1
end

local function _(p2): boolean
	-- upvalues: FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (copy), AvatarPreviewUtilsModule (copy)
	return FFlagAvatarWorkshopPreviewDynamicHeadMoodModule and p2.Name == AvatarPreviewUtilsModule.MOOD_TRACK_NAME
end

return function(p2)
	-- upvalues: AvatarAnimationLoaderModule (copy), waitForTrackLength (copy), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (copy), AvatarPreviewUtilsModule (copy), list (copy), pickAnimation (copy), config (copy)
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
	local List = {}
	local v3 = nil
	local t = {}
	local t1 = {}
	
	local function _(Key, p3, p4)
		-- upvalues: t (copy), Warn (copy)
		if not t[Key] then
			t[Key] = true
			Warn(p3, p4)
		end
	end
	
	local function destroyTracks()
		-- upvalues: List (copy)
		for _, value in List do
			pcall(function()
				-- upvalues: value (copy)
				value:Stop(0)
				value:Destroy()
			end)
		end
		table.clear(List)
	end
	
	local function destroyEmoteAnimations()
		-- upvalues: t1 (copy)
		for i, value in t1 do
			pcall(function()
				-- upvalues: value (copy)
				value:Destroy()
			end)
			t1[i] = nil
		end
	end
	
	local _ = function()
		-- upvalues: Count (ref), v3 (ref), Cancel (copy)
		Count += 1
		
		if v3 then
			Cancel(v3)
			v3 = nil
		end
	end
	
	local _ = function(Object)
		local Humanoid = Object:FindFirstChildOfClass("Humanoid")
		
		return if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
	end
	
	local function stopPlayingTracks(p3)
		-- upvalues: FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (upval), AvatarPreviewUtilsModule (upval)
		for _, playingAnimationTrack in p3:GetPlayingAnimationTracks() do
			if not FFlagAvatarWorkshopPreviewDynamicHeadMoodModule or playingAnimationTrack.Name ~= AvatarPreviewUtilsModule.MOOD_TRACK_NAME then
				playingAnimationTrack:Stop(0)
			end
		end
	end
	
	local function playAnimation(Animator: Animator, Animation)
		-- upvalues: List (copy)
		local AnimationTrack = Animator:LoadAnimation(Animation)
		table.insert(List, AnimationTrack)
		AnimationTrack.Looped = true
		AnimationTrack:Play(0.1)
		
		return AnimationTrack
	end
	
	local function retireOtherTracks(Animator, p4)
		-- upvalues: List (copy), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (upval), AvatarPreviewUtilsModule (upval)
		for i = #List, 1, -1 do
			local Entry = List[i]
			
			if Entry ~= p4 then
				pcall(function()
					-- upvalues: Entry (copy)
					Entry:Stop(0)
					Entry:Destroy()
				end)
				table.remove(List, i)
			end
		end
		pcall(function()
			-- upvalues: Animator (copy), p4 (copy), FFlagAvatarWorkshopPreviewDynamicHeadMoodModule (upval), AvatarPreviewUtilsModule (upval)
			for _, playingAnimationTrack in Animator:GetPlayingAnimationTracks() do
				if playingAnimationTrack ~= p4 and (not FFlagAvatarWorkshopPreviewDynamicHeadMoodModule or playingAnimationTrack.Name ~= AvatarPreviewUtilsModule.MOOD_TRACK_NAME) then
					playingAnimationTrack:Stop(0)
				end
			end
		end)
	end
	
	local _ = function(p5, p6)
		-- upvalues: t (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List (copy)
		if not t.animation then
			t.animation = true
			Warn("AvatarPreview could not play the animation, playing idle instead:", p6)
		end
		destroyTracks()
		local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, p5)
		
		if Success then
			if Result then
				table.insert(List, Result)
				
				return
			end
		elseif not t.idle then
			t.idle = true
			Warn("AvatarPreview could not play the idle animation:", Result)
		end
	end
	
	local function playPack(Object, Animator, Animation, Count1)
		-- upvalues: list (upval), pickAnimation (upval), t (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List (copy), Count (ref), v3 (ref), playAnimation (copy), WaitForLoad (copy), Delay (copy)
		local Animate = Object:FindFirstChild("Animate")
		local List1 = {}
		local List2 = if Animation == "all" then list else { Animation }
		for _, ChildName in List2 do
			local PickAnimationResult = pickAnimation(if Animate then Animate:FindFirstChild(ChildName) else nil)
			
			if PickAnimationResult then
				table.insert(List1, PickAnimationResult)
			end
		end
		if #List1 ~= 0 then
			local v4 = 0
			
			local function playNext()
				-- upvalues: Count1 (copy), Count (upval), v3 (upval), destroyTracks (upval), v4 (ref), List1 (copy), playAnimation (upval), Animator (copy), Object (copy), t (upval), Warn (upval), AvatarPreviewUtilsModule (upval), List (upval), WaitForLoad (upval), Animation (copy), Delay (upval), playNext (copy)
				if Count1 ~= Count then return end
				v3 = nil
				destroyTracks()
				v4 = v4 % #List1 + 1
				local Success, Result = pcall(playAnimation, Animator, List1[v4])
				
				if Success then
					task.spawn(function()
						-- upvalues: WaitForLoad (upval), Result (copy), Count1 (upval), Count (upval), Object (upval), Animation (upval), t (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List (upval), List1 (upval), v3 (upval), Delay (upval), playNext (upval)
						local WaitForLoadResult = WaitForLoad(Result)
						
						if Count1 ~= Count then return end
						if not WaitForLoadResult then
							local Message: string = `the {Animation} animation did not load`
							
							if not t.animation then
								t.animation = true
								Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
							end
							destroyTracks()
							local Success, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
							
							if Success then
								if Result1 then
									table.insert(List, Result1)
									
									return
								end
							elseif not t.idle then
								t.idle = true
								Warn("AvatarPreview could not play the idle animation:", Result1)
								
								return
							end
						elseif #List1 > 1 then
							v3 = Delay(math.max(Result.Length, 2), playNext)
						end
					end)
					
					return
				end
				if not t.animation then
					t.animation = true
					Warn("AvatarPreview could not play the animation, playing idle instead:", Result)
				end
				destroyTracks()
				local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
				
				if Success1 then
					if Result1 then
						table.insert(List, Result1)
						
						return
					end
				elseif not t.idle then
					t.idle = true
					Warn("AvatarPreview could not play the idle animation:", Result1)
				end
			end
			
			playNext()
			
			return
		end
		local Message: string = `the avatar has no {Animation} animation`
		
		if not t.animation then
			t.animation = true
			Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
		end
		destroyTracks()
		local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
		
		if Success then
			if Result then
				table.insert(List, Result)
				
				return
			end
		elseif not t.idle then
			t.idle = true
			Warn("AvatarPreview could not play the idle animation:", Result)
		end
	end
	
	local _ = function(Object, p5, p6, Count1)
		-- upvalues: t1 (copy), Loader (copy), Count (ref), t (copy), Warn (copy), destroyTracks (copy), AvatarPreviewUtilsModule (upval), List (copy), playAnimation (copy), WaitForLoad (copy), retireOtherTracks (copy)
		task.spawn(function()
			-- upvalues: t1 (upval), p6 (copy), Loader (upval), Count1 (copy), Count (upval), Object (copy), t (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List (upval), playAnimation (upval), p5 (copy), WaitForLoad (upval), retireOtherTracks (upval)
			local v5 = true
			local v6 = t1[p6]
			
			if not v6 then
				v5, v58 = pcall(Loader.loadEmoteAnimation, p6)
			end
			if v5 and v6 then
				t1[p6] = v6
			end
			if Count1 ~= Count then return end
			if v5 and v6 then
				local Success, Result = pcall(playAnimation, p5, v6)
				
				if Success then
					local v7 = WaitForLoad(Result)
					
					if Count1 == Count then
						if v7 then
							retireOtherTracks(p5, Result)
							
							return
						end
						local Message: string = `emote {p6} did not load`
						
						if not t.animation then
							t.animation = true
							Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
						end
						destroyTracks()
						local Success3, Result3 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
						
						if Success3 then
							if Result3 then
								table.insert(List, Result3)
								
								return
							end
						elseif not t.idle then
							t.idle = true
							Warn("AvatarPreview could not play the idle animation:", Result3)
						end
						return
					else
						pcall(function()
							-- upvalues: Result (copy)
							Result:Stop(0)
							Result:Destroy()
						end)
						local FoundIndex: number? = table.find(List, Result)
						
						if FoundIndex then
							table.remove(List, FoundIndex)
						end
						return
					end
				else
					if not t.animation then
						t.animation = true
						Warn("AvatarPreview could not play the animation, playing idle instead:", Result)
					end
					destroyTracks()
					local Success2, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
					
					if Success2 then
						if Result2 then
							table.insert(List, Result2)
							
							return
						end
					elseif not t.idle then
						t.idle = true
						Warn("AvatarPreview could not play the idle animation:", Result2)
					end
					return
				end
			else
				local Message = if v5 then `emote {p6} has no animation` else v6
				
				if not t.animation then
					t.animation = true
					Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
				end
				destroyTracks()
				local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
				
				if Success1 then
					if Result1 then
						table.insert(List, Result1)
						
						return
					end
				elseif not t.idle then
					t.idle = true
					Warn("AvatarPreview could not play the idle animation:", Result1)
				end
			end
		end)
	end
	
	return {
		play = function(Object, p5)
			-- upvalues: Count (ref), v3 (ref), Cancel (copy), destroyTracks (copy), config (upval), stopPlayingTracks (copy), t (copy), Warn (copy), AvatarPreviewUtilsModule (upval), List (copy), t1 (copy), Loader (copy), playAnimation (copy), WaitForLoad (copy), retireOtherTracks (copy), playPack (copy)
			Count += 1
			
			if v3 then
				Cancel(v3)
				v3 = nil
			end
			local Humanoid = Object:FindFirstChildOfClass("Humanoid")
			local Animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
			
			if not Animator then
				destroyTracks()
				
				return
			end
			local Count1: number = Count
			local P26 = p5 or config
			
			if P26.kind ~= "Emote" then
				destroyTracks()
				pcall(stopPlayingTracks, Animator)
			end
			if P26.kind ~= "Emote" then
				playPack(Object, Animator, P26.animation, Count1)
				
				return
			end
			local Humanoid1 = Object:FindFirstChildOfClass("Humanoid")
			
			if not Humanoid1 or Humanoid1.RigType ~= Enum.HumanoidRigType.R6 then
				local AssetId = P26.assetId
				task.spawn(function()
					-- upvalues: t1 (upval), AssetId (copy), Loader (upval), Count1 (copy), Count (upval), Object (copy), t (upval), Warn (upval), destroyTracks (upval), AvatarPreviewUtilsModule (upval), List (upval), playAnimation (upval), Animator (copy), WaitForLoad (upval), retireOtherTracks (upval)
					local v5 = true
					local v6 = t1[AssetId]
					
					if not v6 then
						v5, v58 = pcall(Loader.loadEmoteAnimation, AssetId)
					end
					if v5 and v6 then
						t1[AssetId] = v6
					end
					if Count1 ~= Count then return end
					if v5 and v6 then
						local Success, Result = pcall(playAnimation, Animator, v6)
						
						if Success then
							local v7 = WaitForLoad(Result)
							
							if Count1 == Count then
								if v7 then
									retireOtherTracks(Animator, Result)
									
									return
								end
								local Message: string = `emote {AssetId} did not load`
								
								if not t.animation then
									t.animation = true
									Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
								end
								destroyTracks()
								local Success3, Result3 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
								
								if Success3 then
									if Result3 then
										table.insert(List, Result3)
										
										return
									end
								elseif not t.idle then
									t.idle = true
									Warn("AvatarPreview could not play the idle animation:", Result3)
								end
								return
							else
								pcall(function()
									-- upvalues: Result (copy)
									Result:Stop(0)
									Result:Destroy()
								end)
								local FoundIndex: number? = table.find(List, Result)
								
								if FoundIndex then
									table.remove(List, FoundIndex)
								end
								return
							end
						else
							if not t.animation then
								t.animation = true
								Warn("AvatarPreview could not play the animation, playing idle instead:", Result)
							end
							destroyTracks()
							local Success2, Result2 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
							
							if Success2 then
								if Result2 then
									table.insert(List, Result2)
									
									return
								end
							elseif not t.idle then
								t.idle = true
								Warn("AvatarPreview could not play the idle animation:", Result2)
							end
							return
						end
					else
						local Message = if v5 then `emote {AssetId} has no animation` else v6
						
						if not t.animation then
							t.animation = true
							Warn("AvatarPreview could not play the animation, playing idle instead:", Message)
						end
						destroyTracks()
						local Success1, Result1 = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
						
						if Success1 then
							if Result1 then
								table.insert(List, Result1)
								
								return
							end
						elseif not t.idle then
							t.idle = true
							Warn("AvatarPreview could not play the idle animation:", Result1)
						end
					end
				end)
				
				return
			end
			if not t.animation then
				t.animation = true
				Warn("AvatarPreview could not play the animation, playing idle instead:", "emotes do not play on R6 avatars")
			end
			destroyTracks()
			local Success, Result = pcall(AvatarPreviewUtilsModule.playIdleAnimation, Object)
			
			if Success then
				if Result then
					table.insert(List, Result)
					
					return
				end
			elseif not t.idle then
				t.idle = true
				Warn("AvatarPreview could not play the idle animation:", Result)
			end
		end,
		stop = function()
			-- upvalues: Count (ref), v3 (ref), Cancel (copy), destroyTracks (copy)
			Count += 1
			
			if v3 then
				Cancel(v3)
				v3 = nil
			end
			destroyTracks()
		end,
		destroy = function()
			-- upvalues: Count (ref), v3 (ref), Cancel (copy), destroyTracks (copy), destroyEmoteAnimations (copy)
			Count += 1
			
			if v3 then
				Cancel(v3)
				v3 = nil
			end
			destroyTracks()
			destroyEmoteAnimations()
		end
	}
end