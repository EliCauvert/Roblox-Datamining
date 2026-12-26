-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.0ms ]]

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent
local _ = require(UniversalFeatureRestrictions.Common.AbuseVector)
local FeatureRestrictionDisplayDirectSignalModule = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplayDirectSignal)
local GetModerationDetailModule = require(UniversalFeatureRestrictions.Http.GetModerationDetail)
local _ = require(Parent.ModerationCommon.Types)
local _ = require(UniversalFeatureRestrictions.Utils.showFeatureRestrictionDirect)
local UFRRunUnlessFeatureRestrictedTimeoutMs = game:DefineFastInt("UFRRunUnlessFeatureRestrictedTimeoutMs", 2000)

local function isNudge(ModerationDetail): boolean --[[ Line: 44 | Recovered 1 call inlined by the compiler ]]
	local PunishmentTypeDescription: string = ModerationDetail.punishmentTypeDescription
	
	return type(PunishmentTypeDescription) == "string" and string.find(PunishmentTypeDescription:lower(), "nudge", 1, true) ~= nil
end

local function expectsAcknowledgement(ModerationDetail): boolean --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	local InterventionId = ModerationDetail.interventionId
	
	return ModerationDetail.acknowledgeable == true and type(InterventionId) == "string" and InterventionId ~= ""
end

return function(AbuseVector, p1)
	-- upvalues: FeatureRestrictionDisplayDirectSignalModule (copy), GetModerationDetailModule (copy), UFRRunUnlessFeatureRestrictedTimeoutMs (copy), isNudge (copy), expectsAcknowledgement (copy)
	local Flag = false
	local Flag1 = false
	local DelayedThread = nil
	
	local function setPhase(Str) --[[ Line: 67 | Recovered 11 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		if p1.onPhaseChanged then
			p1.onPhaseChanged(Str)
		end
	end
	
	local function settle() --[[ Line: 73 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref), p1 (copy), setPhase (copy)
		if Flag1 then return end
		Flag1 = true
		setPhase("Settled")
	end
	
	local function proceed(p2)
		-- upvalues: Flag (ref), p1 (copy)
		if not Flag then
			Flag = true
			task.spawn(function()
				-- upvalues: p1 (upval), p2 (copy)
				p1.onProceed(p2)
			end)
		end
	end
	
	local function restrict(p2)
		-- upvalues: Flag (ref), p1 (copy)
		if Flag then return end
		Flag = true
		local OnRestricted = p1.onRestricted
		
		if OnRestricted then
			task.spawn(function()
				-- upvalues: OnRestricted (copy), p2 (copy)
				OnRestricted(p2)
			end)
		end
	end
	
	local function failOpen()
		-- upvalues: Flag1 (ref), p1 (copy), Flag (ref), setPhase (copy), settle (copy)
		settle()
		if not Flag then
			Flag = true
			local Str = "CheckFailed"
			task.spawn(function()
				-- upvalues: p1 (upval), Str (copy)
				p1.onProceed(Str)
			end)
		end
	end
	
	local function showDialog(ModerationDetail)
		-- upvalues: p1 (copy), Flag1 (ref), Flag (ref), FeatureRestrictionDisplayDirectSignalModule (upval), AbuseVector (copy), setPhase (copy), settle (copy), isNudge (upval), expectsAcknowledgement (upval)
		local IsNudge: boolean = isNudge(ModerationDetail)
		local IsNudge1: boolean = IsNudge
		
		if IsNudge1 then
			IsNudge1 = expectsAcknowledgement(ModerationDetail)
		end
		local Flag2 = false
		local v1 = false
		local v2 = nil
		
		local function evaluate()
			-- upvalues: Flag2 (ref), v1 (ref), IsNudge1 (copy), v2 (ref), p1 (upval), Flag1 (upval), IsNudge (copy), Flag (upval), setPhase (upval), settle (upval)
			if not Flag2 then return end
			if not v1 or not IsNudge1 or v2 ~= nil then
				settle()
				if IsNudge then
					if v2 == "Succeeded" then
						if not Flag then
							Flag = true
							local Str1 = "Nudged"
							task.spawn(function()
								-- upvalues: p1 (upval), Str1 (copy)
								p1.onProceed(Str1)
							end)
							
							return
						end
						return
					elseif v2 == "Failed" then
						if Flag then return end
						Flag = true
						local OnRestricted1 = p1.onRestricted
						
						if OnRestricted1 then
							local Str2 = "NudgeAcknowledgementFailed"
							task.spawn(function()
								-- upvalues: OnRestricted1 (copy), Str2 (copy)
								OnRestricted1(Str2)
							end)
							
							return
						end
					elseif v1 then
						if Flag then return end
						Flag = true
						local Str4 = "Nudged"
						task.spawn(function()
							-- upvalues: p1 (upval), Str4 (copy)
							p1.onProceed(Str4)
						end)
					elseif Flag then
						return
					end
					Flag = true
					local OnRestrictedFunction = p1.onRestricted
					
					if OnRestrictedFunction then
						local Str3 = "NudgeDismissedUnacknowledged"
						task.spawn(function()
							-- upvalues: OnRestrictedFunction (copy), Str3 (copy)
							OnRestrictedFunction(Str3)
						end)
						
						return
					end
				elseif Flag then
					return
				end
				Flag = true
				local OnRestricted = p1.onRestricted
				
				if OnRestricted then
					local Str = "ActiveRestriction"
					task.spawn(function()
						-- upvalues: OnRestricted (copy), Str (copy)
						OnRestricted(Str)
					end)
					
					return
				end
			else
				setPhase("Acknowledging")
			end
		end
		
		local Copy = table.clone(p1.dialogOptions or {})
		local OnAcknowledgementSuccessFunction = Copy.onAcknowledgementSuccess
		local OnAcknowledgementFailureFunction = Copy.onAcknowledgementFailure
		
		function Copy.onAcknowledgementSuccess()
			-- upvalues: v2 (ref), evaluate (copy), OnAcknowledgementSuccessFunction (copy)
			v2 = "Succeeded"
			evaluate()
			
			if OnAcknowledgementSuccessFunction then
				OnAcknowledgementSuccessFunction()
			end
		end
		
		function Copy.onAcknowledgementFailure()
			-- upvalues: v2 (ref), evaluate (copy), OnAcknowledgementFailureFunction (copy)
			v2 = "Failed"
			evaluate()
			
			if OnAcknowledgementFailureFunction then
				OnAcknowledgementFailureFunction()
			end
		end
		
		local Flag3 = false
		local Success, Result = pcall(function()
			-- upvalues: FeatureRestrictionDisplayDirectSignalModule (upval), AbuseVector (upval), ModerationDetail (copy), Copy (copy), Flag3 (ref), Flag2 (ref), v1 (ref), evaluate (copy)
			FeatureRestrictionDisplayDirectSignalModule:fire({
				abuseVector = AbuseVector,
				moderationDetail = ModerationDetail,
				options = Copy,
				onHandled = function()
					-- upvalues: Flag3 (upval)
					Flag3 = true
				end,
				onClosed = function(p2)
					-- upvalues: Flag2 (upval), v1 (upval), evaluate (upval)
					if not Flag2 then
						Flag2 = true
						v1 = p2
						evaluate()
					end
				end
			})
		end)
		
		if not Success then
			warn(`runUnlessFeatureRestricted: a listener failed while showing the dialog: {Result}`)
		end
		if Flag3 then
			setPhase("ShowingDialog")
			evaluate()
		else
			settle()
			if not Flag then
				Flag = true
				local Str = "CheckFailed"
				task.spawn(function()
					-- upvalues: p1 (upval), Str (copy)
					p1.onProceed(Str)
				end)
			end
		end
	end
	
	
	setPhase("Checking")
	local Flag2 = false
	local ModerationDetailModule = GetModerationDetailModule({ abuseVector = AbuseVector })
	DelayedThread = task.delay(p1.timeoutSeconds or UFRRunUnlessFeatureRestrictedTimeoutMs / 1000, function()
		-- upvalues: DelayedThread (ref), Flag2 (ref), ModerationDetailModule (copy), Flag1 (ref), p1 (copy), Flag (ref), setPhase (copy), settle (copy)
		DelayedThread = nil
		
		if Flag2 then return end
		Flag2 = true
		ModerationDetailModule:cancel()
		settle()
		if not Flag then
			Flag = true
			local Str = "CheckFailed"
			task.spawn(function()
				-- upvalues: p1 (upval), Str (copy)
				p1.onProceed(Str)
			end)
		end
	end)
	
	local function finishCheck(): boolean --[[ Line: 210 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Flag2 (ref), DelayedThread (ref)
		if Flag2 then
			return false
		end
		Flag2 = true
		
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
		return true
	end
	
	ModerationDetailModule:andThen(function(Result)
		-- upvalues: Flag2 (ref), DelayedThread (ref), Flag1 (ref), p1 (copy), Flag (ref), showDialog (copy), setPhase (copy), finishCheck (copy), settle (copy)
		local FinishCheckResult: boolean = finishCheck()
		if not FinishCheckResult then return end
		if Result == nil or type(Result) == "table" and next(Result) == nil then
			settle()
			if not Flag then
				Flag = true
				local Str = "Clear"
				task.spawn(function()
					-- upvalues: p1 (upval), Str (copy)
					p1.onProceed(Str)
				end)
				
				return
			end
		else
			if type(Result) == "table" then
				showDialog(Result)
				
				return
			end
			settle()
			if not Flag then
				Flag = true
				local Str1 = "CheckFailed"
				task.spawn(function()
					-- upvalues: p1 (upval), Str1 (copy)
					p1.onProceed(Str1)
				end)
			end
		end
	end, function()
		-- upvalues: Flag2 (ref), DelayedThread (ref), Flag1 (ref), p1 (copy), Flag (ref), setPhase (copy), finishCheck (copy), settle (copy)
		local FinishCheckResult: boolean = finishCheck()
		if FinishCheckResult then
			settle()
			if Flag then return end
			Flag = true
			local Str = "CheckFailed"
			task.spawn(function()
				-- upvalues: p1 (upval), Str (copy)
				p1.onProceed(Str)
			end)
		end
	end)
end