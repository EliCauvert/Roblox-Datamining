-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.4ms ]]

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local Parent = VoiceChat.Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local FIntVoiceRestrictionExpiryGraceSecondsModule = require(VoiceChat.Flags.FIntVoiceRestrictionExpiryGraceSeconds)
local Config = {
	UNACKNOWLEDGED_UNEXPIRED = 8,
	ACKNOWLEDGED_UNEXPIRED = 9,
	UNACKNOWLEDGED_EXPIRED = 10
}

local function isUFRBanReason(p1): boolean
	return p1 == 8 or (p1 == 9 or p1 == 10)
end

local function isUnacknowledgedBanReason(p1): boolean
	return p1 == 8 or p1 == 10
end

local function isJoinLikeTrigger(Trigger): boolean --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
	return Trigger == "gameJoin" or (Trigger == "expiry" or Trigger == "acknowledgement")
end

return function(p1)
	-- upvalues: SignalsModule (copy), FIntVoiceRestrictionExpiryGraceSecondsModule (copy), Config (copy), PromiseModule (copy), isJoinLikeTrigger (copy)
	local Normal, Normal2 = SignalsModule.createSignal("normal")
	local GetNowFunction = p1.getNow
	local Flag = false
	local v1 = nil
	local DelayedThread = nil
	local Flag1 = false
	local Flag2 = false
	local Callback = nil
	
	local function hasEnded(p2): boolean --[[ Line: 98 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: GetNowFunction (copy)
		local BannedUntil = p2.bannedUntil
		
		return BannedUntil ~= nil and BannedUntil.Seconds <= GetNowFunction()
	end
	
	local function cancelExpiry() --[[ Line: 103 | Recovered 16 calls inlined by the compiler ]]
		-- upvalues: Flag2 (ref), DelayedThread (ref)
		Flag2 = false
		
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
	end
	
	local function endRestriction() --[[ Line: 111 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: Flag2 (ref), DelayedThread (ref), Flag1 (ref), Normal2 (copy), cancelExpiry (copy)
		cancelExpiry()
		Flag1 = false
		Normal2("hiddenUntilRejoin")
	end
	
	local function scheduleExpiryCheck(p2) --[[ Line: 118 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: Flag2 (ref), DelayedThread (ref), GetNowFunction (copy), Callback (ref), cancelExpiry (copy)
		cancelExpiry()
		DelayedThread = task.delay(math.max(p2 - GetNowFunction(), 0), function()
			-- upvalues: DelayedThread (upval), Flag2 (upval), Callback (upval)
			DelayedThread = nil
			Flag2 = false
			Callback("expiry")
		end)
	end
	
	local function scheduleExpiryAfterEnd(Seconds) --[[ Line: 129 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: FIntVoiceRestrictionExpiryGraceSecondsModule (upval), Flag2 (ref), DelayedThread (ref), GetNowFunction (copy), Callback (ref), cancelExpiry (copy), scheduleExpiryCheck (copy)
		if Seconds then
			local NewSeconds = Seconds + FIntVoiceRestrictionExpiryGraceSecondsModule
			scheduleExpiryCheck(NewSeconds)
		else
			cancelExpiry()
		end
	end
	
	local function createAcknowledgementHandler(p2)
		-- upvalues: Normal (copy), Flag1 (ref), GetNowFunction (copy), Callback (ref)
		return function()
			-- upvalues: Normal (upval), Flag1 (upval), p2 (copy), GetNowFunction (upval), Callback (upval)
			if Normal(false) ~= "restricted" or Flag1 then return end
			local BannedUntil = p2.bannedUntil
			
			if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
				Callback("acknowledgement")
			end
		end
	end
	
	local function showUFRRestriction(p2, p3)
		-- upvalues: p1 (copy), Normal (copy), Flag1 (ref), GetNowFunction (copy), Callback (ref)
		p1.showUFRRestriction(p2, p3, function()
			-- upvalues: Normal (upval), Flag1 (upval), p2 (copy), GetNowFunction (upval), Callback (upval)
			if Normal(false) ~= "restricted" or Flag1 then return end
			local BannedUntil = p2.bannedUntil
			
			if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
				Callback("acknowledgement")
			end
		end)
	end
	
	local function failCheck(p2, p3)
		-- upvalues: Flag2 (ref), DelayedThread (ref), Flag1 (ref), Normal2 (copy), p1 (copy), cancelExpiry (copy), endRestriction (copy)
		if p2 ~= "expiry" and p2 ~= "acknowledgement" then
			p1.onError(p3)
			
			return
		end
		endRestriction()
	end
	
	local function showDialogIfUnseen(p2, p3, Callback1)
		-- upvalues: Config (upval), p1 (copy), Normal (copy), Flag1 (ref), GetNowFunction (copy), Callback (ref), isJoinLikeTrigger (upval)
		local Trigger = p2.trigger
		local BanReason = p3.banReason
		local IsBanReasonMatch: boolean = BanReason == Config.UNACKNOWLEDGED_UNEXPIRED or (BanReason == Config.ACKNOWLEDGED_UNEXPIRED or BanReason == Config.UNACKNOWLEDGED_EXPIRED)
		local Enabled = nil
		
		if IsBanReasonMatch and Trigger == "removedFromVoice" then
			Enabled = true
		elseif isJoinLikeTrigger(Trigger) then
			if IsBanReasonMatch then
				Enabled = p3.banReason == 9
			else
				Enabled = p1.getInformedOfBan()
				
				if not Callback1() then return end
			end
		else
			Enabled = false
		end
		local v2: string? = nil
		
		if Enabled == false then
			v2 = Trigger
		elseif p2.micTapped then
			v2 = "micTap"
		else
			if Enabled == nil then
				p1.onError("InformedOfBanUnavailable")
				
				return
			end
			return
		end
		if IsBanReasonMatch then
			p1.showUFRRestriction(p3, v2, function()
				-- upvalues: Normal (upval), Flag1 (upval), p3 (copy), GetNowFunction (upval), Callback (upval)
				if Normal(false) ~= "restricted" or Flag1 then return end
				local BannedUntil = p3.bannedUntil
				
				if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
					Callback("acknowledgement")
				end
			end)
		else
			p1.showLegacyRestriction(p3, v2, Callback1)
		end
	end
	
	local function handleEndedRestriction(p2, p3)
		-- upvalues: Config (upval), GetNowFunction (copy), FIntVoiceRestrictionExpiryGraceSecondsModule (upval), Flag2 (ref), DelayedThread (ref), Callback (ref), p1 (copy), Normal (copy), Flag1 (ref), Normal2 (copy), cancelExpiry (copy), endRestriction (copy), scheduleExpiryCheck (copy)
		local Trigger = p2.trigger
		local BanReason = p3.banReason
		local IsBanReasonMatch: boolean = BanReason == Config.UNACKNOWLEDGED_UNEXPIRED or (BanReason == Config.ACKNOWLEDGED_UNEXPIRED or BanReason == Config.UNACKNOWLEDGED_EXPIRED)
		
		if Trigger == "removedFromVoice" then
			local NewNow = GetNowFunction() + FIntVoiceRestrictionExpiryGraceSecondsModule
			scheduleExpiryCheck(NewNow)
			Flag2 = true
		end
		if not Flag2 then
			endRestriction()
			local BanReason1 = p3.banReason
			
			if (BanReason1 == Config.UNACKNOWLEDGED_UNEXPIRED or BanReason1 == Config.UNACKNOWLEDGED_EXPIRED) and Trigger ~= "acknowledgement" then
				p1.showUFRRestriction(p3, Trigger, function()
					-- upvalues: Normal (upval), Flag1 (upval), p3 (copy), GetNowFunction (upval), Callback (upval)
					if Normal(false) ~= "restricted" or Flag1 then return end
					local BannedUntil = p3.bannedUntil
					
					if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
						Callback("acknowledgement")
					end
				end)
			end
		elseif IsBanReasonMatch and (Trigger == "micTap" or p2.micTapped) then
			p1.showUFRRestriction(p3, "micTap", function()
				-- upvalues: Normal (upval), Flag1 (upval), p3 (copy), GetNowFunction (upval), Callback (upval)
				if Normal(false) ~= "restricted" or Flag1 then return end
				local BannedUntil = p3.bannedUntil
				
				if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
					Callback("acknowledgement")
				end
			end)
		end
	end
	
	local function runCheck(p2, p3)
		-- upvalues: v1 (ref), p1 (copy), Flag2 (ref), DelayedThread (ref), Flag1 (ref), Normal2 (copy), GetNowFunction (copy), FIntVoiceRestrictionExpiryGraceSecondsModule (upval), Callback (ref), showDialogIfUnseen (copy), Normal (copy), handleEndedRestriction (copy), cancelExpiry (copy), hasEnded (copy), endRestriction (copy), scheduleExpiryCheck (copy), scheduleExpiryAfterEnd (copy)
		local function isCurrent(): boolean
			-- upvalues: v1 (upval), p2 (copy)
			return v1 == p2
		end
		
		local Trigger = p2.trigger
		local p4 = p3 or p1.getSettings()
		
		if v1 ~= p2 then return end
		if p4 then
			if p4.isBanned then
				if not hasEnded(p4) then
					Flag1 = false
					Normal2("restricted")
					local Seconds = if p4.bannedUntil then p4.bannedUntil.Seconds else nil
					scheduleExpiryAfterEnd(Seconds)
					showDialogIfUnseen(p2, p4, isCurrent)
					
					return
				end
			end
			if not Flag1 then
				if p4.isBanned or p4.banReason == 10 then
					handleEndedRestriction(p2, p4)
					
					return
				end
				if Trigger == "gameJoin" or Trigger == "removedFromVoice" then
					p1.onError("PlayerModeratedBadState")
					
					return
				end
				endRestriction()
				return
			elseif Trigger == "micTap" or p2.micTapped then
				p1.showUFRRestriction(p4, "micTap", function()
					-- upvalues: Normal (upval), Flag1 (upval), p4 (copy), GetNowFunction (upval), Callback (upval)
					if Normal(false) ~= "restricted" or Flag1 then return end
					local BannedUntil = p4.bannedUntil
					
					if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
						Callback("acknowledgement")
					end
				end)
			end
		else
			if Trigger ~= "expiry" and Trigger ~= "acknowledgement" then
				p1.onError("SettingsUnavailable")
				
				return
			end
			endRestriction()
		end
	end
	
	Callback = function(Trigger, p2)
		-- upvalues: Flag (ref), PromiseModule (upval), v1 (ref), Flag1 (ref), Flag2 (ref), DelayedThread (ref), GetNowFunction (copy), Normal2 (copy), runCheck (copy), p1 (copy), cancelExpiry (copy), hasEnded (copy), endRestriction (copy)
		if Flag then
			return PromiseModule.resolve()
		end
		local v2 = v1
		
		if Trigger == "micTap" and v2 and v2.promise then
			v2.micTapped = true
			
			return v2.promise
		end
		if Trigger == "gameJoin" or Trigger == "removedFromVoice" and not Flag1 then
			cancelExpiry()
		end
		if Trigger == "gameJoin" or Trigger == "expiry" then
			Flag1 = false
		end
		local Data = { micTapped = false, trigger = Trigger }
		v1 = Data
		local v3 = if p2 and p2.banReason ~= nil then p2 else nil
		local IsBanned = false
		
		if Trigger == "gameJoin" then
			IsBanned = false
			
			if v3 ~= nil then
				IsBanned = v3.isBanned
				
				if IsBanned then
					IsBanned = hasEnded(v3)
				end
			end
		end
		if Trigger ~= "micTap" and not IsBanned then
			Normal2("restricted")
		end
		local Promise = PromiseModule.defer(function(Callback: () -> ())
			-- upvalues: runCheck (upval), Data (copy), v3 (copy)
			runCheck(Data, v3)
			Callback()
		end):catch(function()
			-- upvalues: v1 (upval), Data (copy), Trigger (copy), Flag2 (upval), DelayedThread (upval), Flag1 (upval), Normal2 (upval), p1 (upval), cancelExpiry (upval), endRestriction (upval)
			if v1 == Data then
				if Trigger == "expiry" or Trigger == "acknowledgement" then
					endRestriction()
				else
					p1.onError("RestrictionRequestFailed")
				end
			end
		end)
		Data.promise = Promise
		Promise:finally(function()
			-- upvalues: Data (copy)
			Data.promise = nil
		end)
		
		return Promise
	end
	
	return {
		getPresentationState = Normal,
		check = Callback,
		applyUFRTimeout = function(p2)
			-- upvalues: Flag (ref), v1 (ref), Flag1 (ref), Normal2 (copy), FIntVoiceRestrictionExpiryGraceSecondsModule (upval), Flag2 (ref), DelayedThread (ref), GetNowFunction (copy), Callback (ref), cancelExpiry (copy), scheduleExpiryCheck (copy)
			if Flag then return end
			v1 = nil
			Flag1 = true
			Normal2("restricted")
			
			if p2 then
				local NewFIntVoiceRestrictionExpiryGraceSecondsModule = p2 + FIntVoiceRestrictionExpiryGraceSecondsModule
				scheduleExpiryCheck(NewFIntVoiceRestrictionExpiryGraceSecondsModule)
			else
				cancelExpiry()
			end
		end,
		showPendingAcknowledgement = function(p2)
			-- upvalues: Flag (ref), Normal (copy), v1 (ref), Flag1 (ref), p1 (copy), GetNowFunction (copy), Callback (ref)
			if Flag or p2.isBanned or p2.banReason ~= 10 then return end
			if Normal(false) == "normal" and not v1 and not Flag1 then
				p1.showUFRRestriction(p2, "gameJoin", function()
					-- upvalues: Normal (upval), Flag1 (upval), p2 (copy), GetNowFunction (upval), Callback (upval)
					if Normal(false) ~= "restricted" or Flag1 then return end
					local BannedUntil = p2.bannedUntil
					
					if not BannedUntil or BannedUntil.Seconds <= GetNowFunction() then
						Callback("acknowledgement")
					end
				end)
			end
		end,
		dispose = function()
			-- upvalues: Flag (ref), v1 (ref), Flag2 (ref), DelayedThread (ref), Normal2 (copy), cancelExpiry (copy)
			Flag = true
			
			if v1 and v1.promise then
				v1.promise:cancel()
			end
			v1 = nil
			cancelExpiry()
			Normal2("normal")
		end
	}
end