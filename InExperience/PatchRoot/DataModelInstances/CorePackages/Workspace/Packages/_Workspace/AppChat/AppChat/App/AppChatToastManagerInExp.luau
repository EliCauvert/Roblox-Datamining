-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatToastEventReceiverModule = require(AppChat.Components.EventReceivers.AppChatToastEventReceiver)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction = require(Parent.SharedFlags).GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local FriendsSurfaceVisibility = require(Parent.ExpChatShared).FriendsSurfaceVisibility
local Flags = { hideAllChatToasts = false, isAppChatVisible = false }

function AppChatToastManagerInExp(p1)
	-- upvalues: CryoModule (copy), Flags (copy), SignalsReactModule (copy), FriendsSurfaceVisibility (copy), ReactModule (copy), AppChatToastEventReceiverModule (copy), GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction (copy)
	local JoinResult = CryoModule.Dictionary.join(Flags, p1)
	
	return ReactModule.createElement(AppChatToastEventReceiverModule, {
		isInExperience = true,
		navigateToChat = ReactModule.useCallback(function(p2)
			-- upvalues: JoinResult (copy)
			JoinResult.navigateToChat(p2)
		end, { JoinResult.navigateToChat }),
		hideAllChatToasts = if GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction() then nil else JoinResult.hideAllChatToasts,
		isAppChatVisible = if GetFFlagAppChatInExpToastSnoozeMenuDismissFixFunction() then JoinResult.isAppChatVisible else nil,
		visibleFriendsConversationId = SignalsReactModule.useSignalState(FriendsSurfaceVisibility.getVisibleConversationId)
	})
end

return AppChatToastManagerInExp