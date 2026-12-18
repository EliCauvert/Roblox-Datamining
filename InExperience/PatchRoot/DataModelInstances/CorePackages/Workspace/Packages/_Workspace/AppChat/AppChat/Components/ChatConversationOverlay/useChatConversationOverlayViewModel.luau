local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local SocialCommonModule = require(Parent.SocialCommon)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local LoggerModule = require(AppChat.Logger)
local EnteredChatFromEntryPointModule = require(AppChat.Actions.EnteredChatFromEntryPoint)
local NavigateIntoChatModule = require(AppChat.Conversations.Thunks.NavigateIntoChat)
local CreateConversationModule = require(AppChat.Conversations.Thunks.createConversation)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), CreateConversationModule (copy), LoggerModule (copy), NavigateIntoChatModule (copy), EnteredChatFromEntryPointModule (copy), SocialCommonModule (copy), UserInputService (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), UseDispatchResult (copy), CreateConversationModule (upval), p1 (copy), LoggerModule (upval)
		local Flag = false
		UseStateResult2(nil)
		UseStateResult2_1(false)
		UseDispatchResult(CreateConversationModule("one_to_one", { p1.userId })):andThen(function(Result)
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if not Flag then
				UseStateResult2(Result.id)
			end
		end):catch(function(Err)
			-- upvalues: LoggerModule (upval), Flag (ref), UseStateResult2_1 (upval)
			LoggerModule:warning("Error creating one to one conversation for overlay. error: {}", (tostring(Err)))
			
			if not Flag then
				UseStateResult2_1(true)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { UseDispatchResult, p1.userId })
	local OnCloseFunction = p1.onClose
	
	return {
		conversationId = UseStateResult,
		hasError = UseStateResult1,
		title = UseStateResult3,
		updateConversationTitle = UseStateResult2_2,
		onClose = OnCloseFunction,
		onOpenInChatTab = ReactModule.useCallback(function()
			-- upvalues: UseStateResult (copy), UseDispatchResult (copy), NavigateIntoChatModule (upval), EnteredChatFromEntryPointModule (upval), SocialCommonModule (upval), OnCloseFunction (copy)
			if UseStateResult ~= nil then
				UseDispatchResult(NavigateIntoChatModule({ conversationId = UseStateResult }, true))
				UseDispatchResult(EnteredChatFromEntryPointModule(SocialCommonModule.Enums.ChatEntryPointNames.ProfilePeekView))
				OnCloseFunction()
				
				return
			end
		end, { UseDispatchResult, UseStateResult, OnCloseFunction }),
		onDismissKeyboard = ReactModule.useCallback(function()
			-- upvalues: UserInputService (upval)
			local FocusedTextBox = UserInputService:GetFocusedTextBox()
			
			if FocusedTextBox then
				FocusedTextBox:ReleaseFocus()
			end
		end, {})
	}
end