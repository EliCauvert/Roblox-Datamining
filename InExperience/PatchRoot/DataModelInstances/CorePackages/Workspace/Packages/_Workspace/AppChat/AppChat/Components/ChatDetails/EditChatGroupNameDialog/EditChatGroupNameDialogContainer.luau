-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SocialLibrariesModule = require(AppChat.SocialLibraries)
local MemoFunction = ReactModule.memo
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseStateFunction = ReactModule.useState
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(Parent.ReactFocusNavigation)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ResponseStatus = AppChatNetworkingModule.Constants.ResponseStatus
local ResponseIndicator = SocialLibrariesModule.Components.ResponseIndicator
local EditChatGroupNameDialogModule = require(script.Parent.EditChatGroupNameDialog)
local InputDialogContainerModule = require(AppChat.Components.Common.InputDialog.InputDialogContainer)
local FFlagAppChatFoundationGroupNameDialogModule = require(AppChat.Flags.FFlagAppChatFoundationGroupNameDialog)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local LoggerModule = require(AppChat.Logger)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtilsModule.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local InputHandlersModule = require(Parent.InputHandlers)

local function logRenameError(Str) --[[ Line: 42 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagAppChatFoundationGroupNameDialogModule (copy), LoggerModule (copy)
	if FFlagAppChatFoundationGroupNameDialogModule then
		LoggerModule:error(Str)
	else
		LoggerModule.error(Str)
	end
end

local Methods = {
	Success = function()
		return { visible = false, isLoading = false, warningTextKey = nil }
	end,
	Moderated = function()
		-- upvalues: GetFFlagIsSquadEnabledFunction (copy)
		return {
			visible = true,
			isLoading = false,
			warningTextKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Response.ChatNameFullyModerated.V2" else "Feature.Chat.Response.ChatNameFullyModerated"
		}
	end,
	Default = function(InputText, InputBox)
		-- upvalues: GetFFlagIsSquadEnabledFunction (copy)
		return {
			visible = true,
			isLoading = false,
			warningTextKey = {
				if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Message.FailedToRenameConversation.V2" else "Feature.Chat.Message.FailedToRenameConversation",
				EXISTING_NAME = InputText,
				NEW_NAME = InputBox
			}
		}
	end,
	Waiting = function()
		return { visible = true, isLoading = true }
	end
}
local Data = {
	cancelTitleKey = "Feature.Chat.Action.Cancel",
	confirmationTitleKey = "Feature.Chat.Action.Save",
	onModalClose = function() end,
	titleKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Label.GroupName" else "Feature.Chat.Label.ChatGroupName",
	placeholderTextKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Description.NameGroup" else "Feature.Chat.Description.NameGroupChat"
}

function EditChatGroupNameDialogContainer(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseStateFunction (copy), UseDispatchFunction (copy), UseCallbackFunction (copy), AppChatNetworkingModule (copy), UseSelectorFunction (copy), FFlagAppChatFoundationGroupNameDialogModule (copy), LoggerModule (copy), Methods (copy), ResponseStatus (copy), GetFFlagIsSquadEnabledFunction (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseLocalizationFunction (copy), InputDialogContainerModule (copy), ResponseIndicator (copy), EditChatGroupNameDialogModule (copy), AppFocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), logRenameError (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseStateResult, UseStateResult2 = UseStateFunction({ visible = true, isLoading = false })
	local UseDispatchResult = UseDispatchFunction()
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseDispatchResult (copy), AppChatNetworkingModule (upval)
		return UseDispatchResult(AppChatNetworkingModule.rodux.UpdateConversationTitle.API(p2, p3))
	end, { UseDispatchResult })
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: JoinResult (copy)
		local Conversation = p2.ChatAppReducer.Conversations[JoinResult.conversationId]
		
		return if Conversation and not Conversation.isDefaultTitle then Conversation.title else ""
	end)
	local UseCallbackResult1 = UseCallbackFunction(function(p2): boolean
		-- upvalues: JoinResult (copy), UseStateResult2 (copy), UseCallbackResult (copy), FFlagAppChatFoundationGroupNameDialogModule (upval), LoggerModule (upval), Methods (upval), UseSelectorResult (copy), ResponseStatus (upval), GetFFlagIsSquadEnabledFunction (upval), logRenameError (upval)
		if JoinResult.conversationId then
			UseStateResult2({ visible = true, isLoading = true })
			UseCallbackResult(JoinResult.conversationId, p2.InputBox):andThen(function(Result)
				-- upvalues: FFlagAppChatFoundationGroupNameDialogModule (upval), LoggerModule (upval), UseStateResult2 (upval), Methods (upval), UseSelectorResult (upval), p2 (copy), ResponseStatus (upval), JoinResult (upval), GetFFlagIsSquadEnabledFunction (upval), logRenameError (upval)
				if Result and Result.responseBody and Result.responseBody.conversations and Result.responseBody.conversations[1] then
					if Result.responseBody.conversations[1].status == ResponseStatus.SUCCESS then
						UseStateResult2({ visible = false, isLoading = false, warningTextKey = nil })
						JoinResult.onModalClose()
						
						return
					end
					if Result.responseBody and Result.responseBody.conversations[1].status == ResponseStatus.MODERATED then
						logRenameError("Conversation rename was moderated.")
						UseStateResult2({
							visible = true,
							isLoading = false,
							warningTextKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Response.ChatNameFullyModerated.V2" else "Feature.Chat.Response.ChatNameFullyModerated"
						})
					else
						logRenameError("Conversation rename request failed.")
						UseStateResult2((Methods.Default(UseSelectorResult, p2.InputBox)))
					end
				else
					logRenameError("Conversation rename response is invalid.")
					UseStateResult2((Methods.Default(UseSelectorResult, p2.InputBox)))
				end
			end):catch(function(_)
				-- upvalues: UseStateResult2 (upval), Methods (upval), UseSelectorResult (upval), p2 (copy)
				UseStateResult2((Methods.Default(UseSelectorResult, p2.InputBox)))
			end)
		end
		return true
	end, { JoinResult.conversationId, UseSelectorResult })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), JoinResult (copy)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p2)
					-- upvalues: JoinResult (upval)
					JoinResult.onModalClose()
					p2:cancel()
				end)
			}
		}
	end, { JoinResult.onModalClose })
	local UseLocalizationResult = UseLocalizationFunction({
		titleText = JoinResult.titleKey,
		placeholderText = JoinResult.placeholderTextKey,
		cancelText = JoinResult.cancelTitleKey,
		confirmText = JoinResult.confirmationTitleKey,
		warningText = UseStateResult.warningTextKey
	})
	
	if not FFlagAppChatFoundationGroupNameDialogModule then
		local Element = ReactModule.createElement(ReactModule.Fragment, nil, {
			responseIndicator = UseStateResult.isLoading and ReactModule.createElement(ResponseIndicator, {
				soakAreaTransparency = 0.8,
				soakAreaColor3 = Color3.fromRGB(25, 25, 25)
			}),
			dialog = UseStateResult.visible and ReactModule.createElement(EditChatGroupNameDialogModule, CryoModule.Dictionary.join(JoinResult, UseLocalizationResult, {
				onActivated = UseCallbackResult1,
				inputText = UseSelectorResult,
				conversationTitle = UseSelectorResult
			}))
		})
		
		return ReactModule.createElement(AppFocusRoot, {
			isIsolated = true,
			isAutoFocusRoot = true,
			isFocusable = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			customEventHandlers = UseMemoResult
		}, Element)
	elseif UseStateResult.visible then
		return ReactModule.createElement(InputDialogContainerModule, {
			maxCharacters = 150,
			maxUtf16Units = 300,
			titleText = UseLocalizationResult.titleText,
			placeholderText = UseLocalizationResult.placeholderText,
			cancelText = UseLocalizationResult.cancelText,
			confirmText = UseLocalizationResult.confirmText,
			warningText = UseLocalizationResult.warningText,
			inputText = UseSelectorResult,
			isLoading = UseStateResult.isLoading,
			onActivated = UseCallbackResult1,
			onModalClose = JoinResult.onModalClose
		})
	else
		return nil
	end
end

return MemoFunction(EditChatGroupNameDialogContainer)