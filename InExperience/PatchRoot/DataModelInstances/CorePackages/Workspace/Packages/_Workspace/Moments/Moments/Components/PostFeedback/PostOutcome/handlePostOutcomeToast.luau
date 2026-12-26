-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local DispatchPostOutcomeModule = require(script.Parent.dispatchPostOutcome)
local FindPostOutcomeRecordModule = require(script.Parent.findPostOutcomeRecord)
local SendrPostOutcomeToastModule = require(script.Parent.sendrPostOutcomeToast)
local MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = SharedFlagsModule.FFlagMomentsHidePostOutcomeToast

return function(p1, Callback)
	-- upvalues: SendrPostOutcomeToastModule (copy), MomentsUpload (copy), GetLocalUserIdModule (copy), MomentsGetMomentsUserStoreModule (copy), FindPostOutcomeRecordModule (copy), DispatchPostOutcomeModule (copy), SharedFlagsModule (copy), FFlagMomentsHidePostOutcomeToast (copy)
	local ParseResult = SendrPostOutcomeToastModule.parse(p1)
	
	if ParseResult == nil then
		MomentsUpload:debug("event=post_outcome_toast decision=shown reason=no_outcome hasLifecycleData={}", (tostring(p1.lifecycleData ~= nil)))
		
		return
	end
	local LocalUserIdModule = GetLocalUserIdModule()
	local PostOutcomeRecordModule, PostOutcomeRecordModule2 = FindPostOutcomeRecordModule((if LocalUserIdModule == nil then nil else MomentsGetMomentsUserStoreModule(false).getPendingUserMoments(false)[LocalUserIdModule]) or {}, ParseResult.correlationId)
	
	if LocalUserIdModule == nil or PostOutcomeRecordModule == nil then
		MomentsUpload:debug("event=post_outcome_toast status={} decision=shown reason=unmatched correlationId={}", ParseResult.status, ParseResult.correlationId)
	else
		DispatchPostOutcomeModule({
			outcome = ParseResult,
			record = PostOutcomeRecordModule,
			userId = LocalUserIdModule,
			matchedByCorrelationId = PostOutcomeRecordModule2,
			shownElsewhere = if SharedFlagsModule.FFlagMomentsPostFeedbackListener then Callback ~= nil and Callback() ~= nil else nil,
			hideToast = function()
				-- upvalues: FFlagMomentsHidePostOutcomeToast (upval), Callback (copy), SendrPostOutcomeToastModule (upval), p1 (copy)
				if not FFlagMomentsHidePostOutcomeToast then
					return false, "hide_flag_off"
				end
				local CallbackResult = if Callback == nil then nil else Callback()
				
				if CallbackResult ~= nil then
					return false, CallbackResult
				elseif SendrPostOutcomeToastModule.dismiss(p1) then
					return true, nil
				else
					return false, "no_notification_id"
				end
			end
		})
	end
end