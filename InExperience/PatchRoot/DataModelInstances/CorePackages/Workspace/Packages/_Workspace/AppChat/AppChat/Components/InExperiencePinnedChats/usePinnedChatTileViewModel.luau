local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SocialCommonModule = require(Parent.SocialCommon)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local CreateConversationModule = require(AppChat.Conversations.Thunks.createConversation)
local UseUserDataModule = require(AppChat.Hooks.useUserData)
local LoggerModule = require(AppChat.Logger)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseUserDataModule (copy), ReactModule (copy), CreateConversationModule (copy), SocialCommonModule (copy), LoggerModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseUserDataModuleResult = UseUserDataModule(p1.userId)
	local NavigateToChatFunction = p1.navigateToChat
	local OnOpenedFunction = p1.onOpened
	local UserId = p1.userId
	
	return {
		name = ReactModule.useMemo(function()
			-- upvalues: UseUserDataModuleResult (copy)
			return UseUserDataModuleResult.displayName:map(function(p2)
				return if p2 == "" then "..." else p2
			end)
		end, { UseUserDataModuleResult.displayName }),
		onActivated = ReactModule.useCallback(function()
			-- upvalues: OnOpenedFunction (copy), UseDispatchResult (copy), CreateConversationModule (upval), UserId (copy), NavigateToChatFunction (copy), SocialCommonModule (upval), LoggerModule (upval)
			OnOpenedFunction()
			UseDispatchResult(CreateConversationModule("one_to_one", { UserId })):andThen(function(Result)
				-- upvalues: NavigateToChatFunction (upval), SocialCommonModule (upval)
				NavigateToChatFunction(Result.id, SocialCommonModule.Enums.ChatEntryPointNames.ProfilePeekView)
			end):catch(function(Err)
				-- upvalues: LoggerModule (upval), UserId (upval)
				LoggerModule:warning("Error opening pinned chat for user {}. error: {}", UserId, (tostring(Err)))
			end)
		end, {
			UseDispatchResult,
			UserId,
			NavigateToChatFunction,
			OnOpenedFunction
		})
	}
end