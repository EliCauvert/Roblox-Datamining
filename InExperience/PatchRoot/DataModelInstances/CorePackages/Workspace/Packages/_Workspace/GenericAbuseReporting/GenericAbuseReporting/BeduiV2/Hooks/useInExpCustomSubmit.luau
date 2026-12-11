local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local ComputeImpactedUserCountModule = require(GenericAbuseReporting.BeduiV2.Utils.computeImpactedUserCount)
local _ = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local ReportHelperModule = require(GenericAbuseReporting.BeduiV2.Utils.reportHelper)
local UseVoiceSnapshotFunction = require(GenericAbuseReporting.BeduiV2.Hooks.Enrichment.useVoiceSnapshot).useVoiceSnapshot
local _ = require(GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags)
local SubmitVoiceReportFunction = ReportHelperModule.submitVoiceReport
local SubmitChatReportFunction = ReportHelperModule.submitChatReport
local SubmitChatReportWithoutMessageFunction = ReportHelperModule.submitChatReportWithoutMessage
local SubmitAvatarReportFunction = ReportHelperModule.submitAvatarReport
local SubmitPlaceReportFunction = ReportHelperModule.submitPlaceReport

return {
	REPORT_MESSAGE_NOT_SHOWN_ITEM_ID = "__MSG_NOT_SHOWN_ID",
	useInExpClientActionHandlers = function(p1)
		-- upvalues: UseVoiceSnapshotFunction (copy), ReactModule (copy), ComputeImpactedUserCountModule (copy), SubmitVoiceReportFunction (copy), PromiseModule (copy), SubmitChatReportWithoutMessageFunction (copy), SubmitChatReportFunction (copy), SubmitAvatarReportFunction (copy), SubmitPlaceReportFunction (copy)
		local UseVoiceSnapshotResult = UseVoiceSnapshotFunction(p1.voiceChatServiceManager)
		local UseResult = ReactModule.useCallback(function(p2)
			-- upvalues: UseVoiceSnapshotResult (copy), ComputeImpactedUserCountModule (upval), p1 (copy), SubmitVoiceReportFunction (upval)
			local Current = UseVoiceSnapshotResult.current
			
			return SubmitVoiceReportFunction(p2, {
				sortedPlayerListUserIds = Current.sortedPlayerListUserIds,
				channelId = Current.channelId,
				voiceUserCount = Current.voiceUserCount,
				voiceImpactedUserCount = ComputeImpactedUserCountModule(p1.voiceChatServiceManager, p2.data.targetIdStr),
				menuOpenedUnixMilli = p1.menuOpenTimeRef.current
			})
		end, { p1.voiceChatServiceManager, p1.menuOpenTimeRef })
		local UseResult1 = ReactModule.useCallback(function(p2)
			-- upvalues: p1 (copy), PromiseModule (upval), SubmitChatReportWithoutMessageFunction (upval), SubmitChatReportFunction (upval)
			local InExpChatMessagesLoader = p1.inExpChatMessagesLoader
			
			if InExpChatMessagesLoader then
				local TextChatMessageId = p2.data.custom and p2.data.custom.textChatMessageId
				
				return if TextChatMessageId == "__MSG_NOT_SHOWN_ID" then SubmitChatReportWithoutMessageFunction(p2) else InExpChatMessagesLoader.fetch({}):andThen(function(Result)
					-- upvalues: TextChatMessageId (copy), SubmitChatReportFunction (upval), p2 (copy)
					local EligibleMessages = {}
					local TargetMessages = {}
					local Iterator = ipairs
					local Result1 = Result or {}
					for _, value in Iterator(Result1) do
						local Iterator1 = ipairs
						local Items = value.items or {}
						for _, value1 in Iterator1(Items) do
							table.insert(EligibleMessages, { channel = value1.meta.textChannel, messageId = value1.id })
							
							if value1.id == TextChatMessageId then
								table.insert(TargetMessages, {
									channel = value1.meta.textChannel,
									messageId = value1.id,
									presetId = value1.meta.presetId,
									presetChatVersion = value1.meta.presetChatVersion
								})
							end
						end
					end
					return SubmitChatReportFunction(p2, {
						eligibleMessages = EligibleMessages,
						targetMessages = TargetMessages
					})
				end)
			else
				return PromiseModule.reject("inExpChatMessagesLoader is required for chat reports")
			end
		end, { p1.inExpChatMessagesLoader })
		local UseResult2 = ReactModule.useCallback(function(p3)
			-- upvalues: SubmitAvatarReportFunction (upval), p1 (copy)
			return SubmitAvatarReportFunction(p3, p1.reportAnythingSnapshotRef and p1.reportAnythingSnapshotRef.current)
		end, { p1.reportAnythingSnapshotRef })
		local UseResult3 = ReactModule.useCallback(function(p3)
			-- upvalues: SubmitPlaceReportFunction (upval), p1 (copy)
			return SubmitPlaceReportFunction(p3, p1.reportAnythingSnapshotRef and p1.reportAnythingSnapshotRef.current)
		end, { p1.reportAnythingSnapshotRef })
		local UseResult4 = ReactModule.useCallback(function(p3)
			-- upvalues: SubmitChatReportWithoutMessageFunction (upval)
			return SubmitChatReportWithoutMessageFunction(p3)
		end, {})
		local UseResult5 = ReactModule.useCallback(function(_)
			-- upvalues: p1 (copy), PromiseModule (upval)
			local OpenInAppBugReportFunction: () -> () = p1.openInAppBugReport
			
			if OpenInAppBugReportFunction then
				OpenInAppBugReportFunction()
				
				return PromiseModule.resolve({ responseBody = {} })
			else
				return PromiseModule.reject("openInAppBugReport is required for in-app bug reports")
			end
		end, { p1.openInAppBugReport })
		
		return (ReactModule.useMemo(function()
			-- upvalues: UseResult (copy), UseResult1 (copy), UseResult2 (copy), UseResult3 (copy), UseResult4 (copy), UseResult5 (copy)
			return {
				voice = UseResult,
				chat = UseResult1,
				avatar = UseResult2,
				place = UseResult3,
				legacyChat = UseResult4,
				inAppBugReport = UseResult5
			}
		end, {
			UseResult, UseResult1, UseResult2, UseResult3, UseResult4, UseResult5
		}))
	end
}