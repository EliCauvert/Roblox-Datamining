-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeTypeModule = require(GenericChallenges.Types.ChallengeType)
local _ = require(GenericChallenges.Types.TwoStepVerificationActionType)
local RenderChallengeModule = require(script.Parent.RenderChallenge)

return function(p1)
	-- upvalues: RenderChallengeModule (copy), ChallengeTypeModule (copy)
	local Callbacks = p1.callbacks
	local OnLoadFailed = Callbacks.onLoadFailed or Callbacks.onInvalidated
	local Flag = false
	
	local function settleOnce(): boolean --[[ Line: 37 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: Flag (ref)
		if Flag then
			return false
		else
			Flag = true
			
			return true
		end
	end
	
	;(p1.renderChallenge or RenderChallengeModule)({
		title = p1.title or "Authentication.Login.Label.TwoStepVerification",
		challengeType = ChallengeTypeModule.TwoStepVerification,
		challengeParameters = {
			actionType = p1.actionType,
			challengeId = p1.challengeId,
			userId = tostring(p1.userId),
			allowRememberDevice = p1.allowRememberDevice == true,
			clientSupports2svRecovery = p1.clientSupports2svRecovery == true
		},
		callbacks = {
			OnChallengeCompleted = function(p2)
				-- upvalues: Flag (ref), Callbacks (copy), settleOnce (copy)
				local SettleOnceResult: boolean = settleOnce()
				if not SettleOnceResult then return end
				local Data = if typeof(p2) == "table" then p2.data else nil
				local VerificationToken = if typeof(Data) == "table" then Data.verificationToken else nil
				
				if typeof(VerificationToken) == "string" and VerificationToken ~= "" then
					Callbacks.onVerified(VerificationToken, Data.rememberDevice == true)
				else
					Callbacks.onInvalidated()
				end
			end,
			OnChallengeAbandoned = function()
				-- upvalues: Flag (ref), Callbacks (copy), settleOnce (copy)
				local SettleOnceResult: boolean = settleOnce()
				if SettleOnceResult then
					Callbacks.onAbandoned()
				end
			end,
			OnChallengeInvalidated = function(_)
				-- upvalues: Flag (ref), Callbacks (copy), settleOnce (copy)
				local SettleOnceResult: boolean = settleOnce()
				if SettleOnceResult then
					Callbacks.onInvalidated()
				end
			end,
			OnChallengeLoadFailed = function(_)
				-- upvalues: Flag (ref), OnLoadFailed (copy), settleOnce (copy)
				local SettleOnceResult: boolean = settleOnce()
				if SettleOnceResult then
					OnLoadFailed()
				end
			end
		}
	})
end