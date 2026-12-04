local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local DispatchPostOutcomeModule = require(script.Parent.dispatchPostOutcome)
local FindPostOutcomeRecordModule = require(script.Parent.findPostOutcomeRecord)
local SendrPostOutcomeToastModule = require(script.Parent.sendrPostOutcomeToast)
local MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = require(Parent.SharedFlags).FFlagMomentsHidePostOutcomeToast

return function()
	-- upvalues: UseMomentsTabIsVisibleModule (copy), ReactModule (copy), SendrPostOutcomeToastModule (copy), MomentsUpload (copy), GetLocalUserIdModule (copy), MomentsGetMomentsUserStoreModule (copy), FindPostOutcomeRecordModule (copy), DispatchPostOutcomeModule (copy), FFlagMomentsHidePostOutcomeToast (copy)
	local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
	ReactModule.useEffect(function()
		-- upvalues: UseMomentsTabIsVisibleModuleResult (copy), SendrPostOutcomeToastModule (upval), MomentsUpload (upval), GetLocalUserIdModule (upval), MomentsGetMomentsUserStoreModule (upval), FindPostOutcomeRecordModule (upval), DispatchPostOutcomeModule (upval), FFlagMomentsHidePostOutcomeToast (upval)
		return if UseMomentsTabIsVisibleModuleResult then SendrPostOutcomeToastModule.listen(function(p1)
			-- upvalues: SendrPostOutcomeToastModule (upval), MomentsUpload (upval), GetLocalUserIdModule (upval), MomentsGetMomentsUserStoreModule (upval), FindPostOutcomeRecordModule (upval), DispatchPostOutcomeModule (upval), FFlagMomentsHidePostOutcomeToast (upval)
			local ParseResult = SendrPostOutcomeToastModule.parse(p1)
			
			if ParseResult == nil then
				MomentsUpload:debug("event=post_outcome_toast decision=shown reason=no_outcome hasLifecycleData={}", (tostring(p1.lifecycleData ~= nil)))
				
				return
			end
			local LocalUserIdModule = GetLocalUserIdModule()
			local PostOutcomeRecordModule, PostOutcomeRecordModule2 = FindPostOutcomeRecordModule((if LocalUserIdModule == nil then nil else MomentsGetMomentsUserStoreModule(false).getPendingUserMoments(false)[LocalUserIdModule]) or {}, ParseResult.correlationId)
			
			if LocalUserIdModule == nil or PostOutcomeRecordModule == nil then
				MomentsUpload:debug("event=post_outcome_toast status={} decision=shown reason=unmatched correlationId={}", ParseResult.status, ParseResult.correlationId)
				
				return
			else
				DispatchPostOutcomeModule({
					outcome = ParseResult,
					record = PostOutcomeRecordModule,
					userId = LocalUserIdModule,
					matchedByCorrelationId = PostOutcomeRecordModule2,
					hideToast = function()
						-- upvalues: FFlagMomentsHidePostOutcomeToast (upval), SendrPostOutcomeToastModule (upval), p1 (copy)
						return if FFlagMomentsHidePostOutcomeToast then SendrPostOutcomeToastModule.dismiss(p1) else false
					end
				})
			end
		end) else nil
	end, { UseMomentsTabIsVisibleModuleResult })
end