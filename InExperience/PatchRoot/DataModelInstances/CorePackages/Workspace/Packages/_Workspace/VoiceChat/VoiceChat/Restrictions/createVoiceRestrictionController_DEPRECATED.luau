-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), PromiseModule (copy)
	local Normal, Normal2 = SignalsModule.createSignal("normal")
	local Count = 0
	local Flag = false
	local Promise = nil
	local v1 = nil
	local Flag1 = false
	local DelayedThread = nil
	
	local function cancelExpiry() --[[ Line: 46 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: DelayedThread (ref)
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
	end
	
	local function expireRestriction() --[[ Line: 54 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), DelayedThread (ref), Count (ref), Normal2 (copy), cancelExpiry (copy)
		if Flag then return end
		cancelExpiry()
		Count += 1
		Normal2("hiddenUntilRejoin")
	end
	
	local function scheduleExpiry(Settings)
		-- upvalues: DelayedThread (ref), Flag (ref), Count (ref), Normal2 (copy), cancelExpiry (copy)
		cancelExpiry()
		local BannedUntil = Settings.bannedUntil
		
		if not BannedUntil then return end
		local SecondsDelta = BannedUntil.Seconds - DateTime.now().UnixTimestamp
		
		if not (SecondsDelta <= 0) then
			DelayedThread = task.delay(SecondsDelta, function()
				-- upvalues: DelayedThread (upval), Flag (upval), Count (upval), Normal2 (upval), cancelExpiry (upval)
				DelayedThread = nil
				
				if Flag then return end
				cancelExpiry()
				Count += 1
				Normal2("hiddenUntilRejoin")
			end)
		end
	end
	
	local function runCheck(p2, Settings, Callback)
		-- upvalues: p1 (copy), DelayedThread (ref), Normal2 (copy), scheduleExpiry (copy), Flag1 (ref), cancelExpiry (copy)
		local Settings1 = Settings
		
		if not Settings1 or Settings1.banReason == nil then
			Settings1 = p1.getSettings()
		end
		if not Callback() then return end
		if not Settings1 then
			p1.onError("SettingsUnavailable")
			
			return
		end
		if Settings1.isBanned then
			Normal2("restricted")
			scheduleExpiry(Settings1)
			local InformedOfBan = p2 == "gameJoin" and p1.getInformedOfBan()
			
			if not Callback() then return end
			if InformedOfBan == false then
				p1.showLegacyRestriction(Settings1, p2, Callback)
				
				return
			end
			if Flag1 then
				p1.showLegacyRestriction(Settings1, "micTap", Callback)
				
				return
			end
			if InformedOfBan == nil then
				p1.onError("InformedOfBanUnavailable")
			end
		else
			if p2 ~= "micTap" then
				p1.onError("PlayerModeratedBadState")
				
				return
			end
			cancelExpiry()
			Normal2("hiddenUntilRejoin")
		end
	end
	
	return {
		getPresentationState = Normal,
		check = function(p2, p3)
			-- upvalues: Flag (ref), PromiseModule (upval), DelayedThread (ref), Count (ref), Normal2 (copy), Promise (ref), v1 (ref), Flag1 (ref), runCheck (copy), p1 (copy), cancelExpiry (copy), expireRestriction (copy)
			if Flag then
				return PromiseModule.resolve()
			end
			if p2 == "expiry" then
				expireRestriction()
				return PromiseModule.resolve()
			elseif p2 == "micTap" and Promise then
				if v1 == "gameJoin" then
					Flag1 = true
				end
				return Promise
			else
				if (p2 == "gameJoin" or p2 == "removedFromVoice") and DelayedThread then
					task.cancel(DelayedThread)
					DelayedThread = nil
				end
				Flag1 = false
				Count += 1
				local Count1: number = Count
				
				local function isCurrent(): boolean --[[ Line: 155 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: Flag (upval), Count (upval), Count1 (copy)
					return not Flag and Count == Count1
				end
				
				if p2 ~= "micTap" then
					Normal2("restricted")
				end
				local Promise1 = PromiseModule.defer(function(Callback: () -> ())
					-- upvalues: runCheck (upval), p2 (copy), p3 (copy), isCurrent (copy)
					runCheck(p2, p3, isCurrent)
					Callback()
				end):catch(function()
					-- upvalues: Flag (upval), Count (upval), Count1 (copy), p1 (upval), isCurrent (copy)
					if isCurrent() then
						p1.onError("RestrictionRequestFailed")
					end
				end)
				Promise = Promise1
				v1 = p2
				Promise1:finally(function()
					-- upvalues: Promise (upval), Promise1 (copy), v1 (upval), Flag1 (upval)
					if Promise == Promise1 then
						Promise = nil
						v1 = nil
						Flag1 = false
					end
				end)
				
				return Promise1
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), Count (ref), Promise (ref), v1 (ref), Flag1 (ref), DelayedThread (ref), Normal2 (copy), cancelExpiry (copy)
			Flag = true
			Count += 1
			
			if Promise then
				Promise:cancel()
				Promise = nil
				v1 = nil
				Flag1 = false
			end
			cancelExpiry()
			Normal2("normal")
		end
	}
end