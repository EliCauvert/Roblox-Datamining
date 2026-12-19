local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local StringFieldModule = require(DiscoverySdui.stringField)
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local AiOverviewFeedbackTelemetryModule = require(DiscoverySdui.Generated.AiOverviewFeedbackTelemetry)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _(p1): string
	return if type(p1) == "table" then `{p1.responseCode}: {p1.errorMessage}` else tostring(p1)
end

local _ = function(p1, p2)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
		name = SduiActionTypeModule.AiOverviewFeedback,
		message = if type(p2) == "table" then `{p2.responseCode}: {p2.errorMessage}` else tostring(p2)
	}, p1.appPage)
end

return {
	handle = function(p1, p2, p3, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), StringFieldModule (copy), FindAnalyticsFieldInAncestorsModule (copy), Parent (copy), GetRuntimeHostFunction (copy), AiOverviewFeedbackTelemetryModule (copy)
		local Sentiment = p1.sentiment
		
		if Sentiment ~= "thumbs_up" and Sentiment ~= "thumbs_down" then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "sentiment",
				name = SduiActionTypeModule.AiOverviewFeedback,
				message = `Invalid or missing sentiment: {Sentiment}`
			}, p3.appPage)
			
			return
		end
		local StringFieldModuleResult = StringFieldModule(FindAnalyticsFieldInAncestorsModule("searchSessionId", p2)) or ""
		local StringFieldModuleResult1 = StringFieldModule(FindAnalyticsFieldInAncestorsModule("searchQuery", p2)) or ""
		local StringFieldModuleResult2 = StringFieldModule(FindAnalyticsFieldInAncestorsModule("universeIds", p2))
		local AppPage = p3.appPage
		
		local function _(SignalType, Payload)
			-- upvalues: Parent (upval), StringFieldModuleResult (copy), p3 (copy), SduiErrorType (upval), SduiActionTypeModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: Parent (upval), StringFieldModuleResult (upval), SignalType (copy), Payload (copy), p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
				require(Parent.GameTile.postUserSignal)({
					productSurface = "Unknown",
					searchSessionId = StringFieldModuleResult,
					signalType = SignalType,
					payload = Payload
				}):catch(function(Err)
					-- upvalues: p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
					p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
						name = SduiActionTypeModule.AiOverviewFeedback,
						message = if type(Err) == "table" then `{Err.responseCode}: {Err.errorMessage}` else tostring(Err)
					}, p3.appPage)
				end)
			end)
			
			if not Success then
				p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
					name = SduiActionTypeModule.AiOverviewFeedback,
					message = if type(Result) == "table" then `{Result.responseCode}: {Result.errorMessage}` else tostring(Result)
				}, p3.appPage)
			end
		end
		
		local Payload = {
			sentiment = Sentiment,
			query = StringFieldModuleResult1,
			universe_ids = StringFieldModuleResult2
		}
		local SignalType = "AiOverviewSentiment"
		local Success, Result = pcall(function()
			-- upvalues: Parent (upval), StringFieldModuleResult (copy), SignalType (copy), Payload (copy), p3 (copy), SduiErrorType (upval), SduiActionTypeModule (upval)
			require(Parent.GameTile.postUserSignal)({
				productSurface = "Unknown",
				searchSessionId = StringFieldModuleResult,
				signalType = SignalType,
				payload = Payload
			}):catch(function(Err)
				-- upvalues: p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
				p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
					name = SduiActionTypeModule.AiOverviewFeedback,
					message = if type(Err) == "table" then `{Err.responseCode}: {Err.errorMessage}` else tostring(Err)
				}, p3.appPage)
			end)
		end)
		
		if not Success then
			p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
				name = SduiActionTypeModule.AiOverviewFeedback,
				message = if type(Result) == "table" then `{Result.responseCode}: {Result.errorMessage}` else tostring(Result)
			}, p3.appPage)
		end
		local Flag = false
		GetRuntimeHostFunction().showDialogRoute(require(Parent.GameTile.Generated.GameTileSheetRoutes).TextFeedbackFormDialog, nil, {
			onDismissed = function(p4)
				-- upvalues: Flag (ref), Sentiment (copy), StringFieldModuleResult1 (copy), Parent (upval), StringFieldModuleResult (copy), p3 (copy), SduiErrorType (upval), SduiActionTypeModule (upval), AiOverviewFeedbackTelemetryModule (upval), AppPage (copy)
				if Flag or p4 ~= "user" then return end
				Flag = true
				local Payload = {
					feedback_text = "",
					sentiment = Sentiment,
					query = StringFieldModuleResult1
				}
				local SignalType = "AiOverviewExplicitFeedback"
				local Success, Result = pcall(function()
					-- upvalues: Parent (upval), StringFieldModuleResult (upval), SignalType (copy), Payload (copy), p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
					require(Parent.GameTile.postUserSignal)({
						productSurface = "Unknown",
						searchSessionId = StringFieldModuleResult,
						signalType = SignalType,
						payload = Payload
					}):catch(function(Err)
						-- upvalues: p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
						p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
							name = SduiActionTypeModule.AiOverviewFeedback,
							message = if type(Err) == "table" then `{Err.responseCode}: {Err.errorMessage}` else tostring(Err)
						}, p3.appPage)
					end)
				end)
				
				if not Success then
					p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
						name = SduiActionTypeModule.AiOverviewFeedback,
						message = if type(Result) == "table" then `{Result.responseCode}: {Result.errorMessage}` else tostring(Result)
					}, p3.appPage)
				end
				AiOverviewFeedbackTelemetryModule.sendAiOverviewExplicitFeedback(AppPage, {
					didSubmit = false,
					sentiment = Sentiment,
					searchSessionId = StringFieldModuleResult,
					query = StringFieldModuleResult1
				})
			end
		}, {
			dialogTitle = p1.dialogTitle or "",
			dialogText = p1.dialogText,
			placeholderText = p1.placeholderText,
			onSubmit = function(FeedbackText)
				-- upvalues: Flag (ref), Sentiment (copy), StringFieldModuleResult1 (copy), Parent (upval), StringFieldModuleResult (copy), p3 (copy), SduiErrorType (upval), SduiActionTypeModule (upval), AiOverviewFeedbackTelemetryModule (upval), AppPage (copy)
				Flag = true
				local Payload = {
					sentiment = Sentiment,
					feedback_text = FeedbackText,
					query = StringFieldModuleResult1
				}
				local SignalType = "AiOverviewExplicitFeedback"
				local Success, Result = pcall(function()
					-- upvalues: Parent (upval), StringFieldModuleResult (upval), SignalType (copy), Payload (copy), p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
					require(Parent.GameTile.postUserSignal)({
						productSurface = "Unknown",
						searchSessionId = StringFieldModuleResult,
						signalType = SignalType,
						payload = Payload
					}):catch(function(Err)
						-- upvalues: p3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
						p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
							name = SduiActionTypeModule.AiOverviewFeedback,
							message = if type(Err) == "table" then `{Err.responseCode}: {Err.errorMessage}` else tostring(Err)
						}, p3.appPage)
					end)
				end)
				
				if not Success then
					p3.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
						name = SduiActionTypeModule.AiOverviewFeedback,
						message = if type(Result) == "table" then `{Result.responseCode}: {Result.errorMessage}` else tostring(Result)
					}, p3.appPage)
				end
				AiOverviewFeedbackTelemetryModule.sendAiOverviewExplicitFeedback(AppPage, {
					didSubmit = true,
					sentiment = Sentiment,
					searchSessionId = StringFieldModuleResult,
					query = StringFieldModuleResult1,
					feedbackText = FeedbackText
				})
			end
		})
		AiOverviewFeedbackTelemetryModule.sendAiOverviewSentiment(AppPage, {
			sentiment = Sentiment,
			searchSessionId = StringFieldModuleResult,
			query = StringFieldModuleResult1,
			universeIds = StringFieldModuleResult2
		})
	end
}