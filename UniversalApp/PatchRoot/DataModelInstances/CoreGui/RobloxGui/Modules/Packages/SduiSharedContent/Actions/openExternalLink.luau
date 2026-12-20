local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _(_) end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetRuntimeHostFunction (copy)
		local Url = p1.url
		
		if typeof(Url) ~= "string" or Url == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "url",
				name = SduiActionTypeModule.OpenExternalLink,
				message = `Invalid or missing url: {Url}`
			}, p2.appPage)
			
			return
		end
		if p1.skipLeaveConfirmation ~= true then
			local OnContinue = p1.onContinue
			local Callback = nil
			
			local function closeDialog()
				-- upvalues: Callback (ref)
				if Callback ~= nil then
					Callback()
				end
			end
			
			Callback = GetRuntimeHostFunction().showDialog({
				title = "Feature.GameDetails.Message.LeavingRobloxTitle",
				body = "Feature.GameDetails.Message.ExternalLinkWarning",
				showCloseButton = true,
				actions = {
					{
						text = "Feature.GamePage.LabelCancelField",
						variant = "Standard",
						onActivated = closeDialog
					},
					{
						text = "Feature.GameDetails.Action.Continue",
						variant = "Emphasis",
						onActivated = function()
							-- upvalues: Url (copy), Callback (ref), OnContinue (copy), p2 (copy), SduiErrorType (upval), SduiActionTypeModule (upval)
							if Callback ~= nil then
								Callback()
							end
							if typeof(OnContinue) == "function" then
								local Success, Result = pcall(OnContinue)
								
								if not Success then
									p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
										name = SduiActionTypeModule.OpenExternalLink,
										message = `onContinue failed: {tostring(Result)}`
									}, p2.appPage)
								end
							end
						end
					}
				},
				onDismiss = closeDialog
			})
			
			return
		end
	end
}