-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TFActionsEnumModule = require(TrustedContacts.TrustedFriendActions.TFActionsEnum)
local UseGetTFActionsCallbacksModule = require(script.Parent.useGetTFActionsCallbacks)
local FFlagTrustedFriendsLinkVPCModule = require(TrustedContacts.Flags.FFlagTrustedFriendsLinkVPC)

return function(p1, _, p2, p3)
	-- upvalues: UseGetTFActionsCallbacksModule (copy), UseLocalizationFunction (copy), ReactModule (copy), TFActionsEnumModule (copy), FoundationModule (copy), FFlagTrustedFriendsLinkVPCModule (copy)
	local UseGetTFActionsCallbacksModuleResult = UseGetTFActionsCallbacksModule(p1, p3)
	local UseLocalizationResult = UseLocalizationFunction({
		cancel = "CommonUI.Controls.Action.Cancel",
		add = "Feature.Friends.Action.Add",
		addViaLink = "Feature.Friends.Button.AddViaLink",
		ok = "CommonUI.Controls.Action.OK",
		accept = "CommonUI.Controls.Action.Accept"
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseLocalizationResult (copy), UseGetTFActionsCallbacksModuleResult (copy), TFActionsEnumModule (upval), FoundationModule (upval), FFlagTrustedFriendsLinkVPCModule (upval)
		local Data = {
			icon = nil,
			isLoading = false,
			text = UseLocalizationResult.cancel,
			onActivated = UseGetTFActionsCallbacksModuleResult.onCancelButtonPress
		}
		
		return {
			[TFActionsEnumModule.RemoveTrustedConnection] = {
				{
					text = UseLocalizationResult.ok,
					onActivated = UseGetTFActionsCallbacksModuleResult.onOkButtonPress
				}
			},
			[TFActionsEnumModule.AddTrustedConnectionViaLink] = {
				{
					text = UseLocalizationResult.addViaLink,
					onActivated = UseGetTFActionsCallbacksModuleResult.onAddViaLinkButtonPress
				},
				Data
			},
			[TFActionsEnumModule.AddTrustedFriendDoubleOptin] = {
				{
					text = UseLocalizationResult.add,
					onActivated = UseGetTFActionsCallbacksModuleResult.onSendTrustedConnectionRequest
				},
				Data
			},
			[TFActionsEnumModule.AddTrustedFriendWithVpc] = {
				{
					text = UseLocalizationResult.add,
					icon = FoundationModule.Enums.IconName.LockClosed,
					onActivated = UseGetTFActionsCallbacksModuleResult.onOpenVPCProloguePress
				},
				Data
			},
			[TFActionsEnumModule.AcceptTrustedFriendWithVpcRecipient] = {
				{
					text = UseLocalizationResult.accept,
					icon = FoundationModule.Enums.IconName.LockClosed,
					onActivated = UseGetTFActionsCallbacksModuleResult.onOpenVPCProloguePress
				},
				Data
			},
			[TFActionsEnumModule.AcceptTrustedFriendViaLink] = {
				{
					text = UseLocalizationResult.accept,
					onActivated = UseGetTFActionsCallbacksModuleResult.onAddTrustedFriendFromLink
				},
				Data
			},
			[TFActionsEnumModule.AcceptTrustedFriend] = {
				{
					text = UseLocalizationResult.accept,
					onActivated = UseGetTFActionsCallbacksModuleResult.onAcceptRequestReceived
				},
				Data
			},
			[TFActionsEnumModule.AcceptTrustedFriendViaLinkWithVpcRecipient] = if FFlagTrustedFriendsLinkVPCModule then {
				{
					text = UseLocalizationResult.accept,
					icon = FoundationModule.Enums.IconName.LockClosed,
					onActivated = UseGetTFActionsCallbacksModuleResult.onAddTrustedFriendFromLinkWithVPC
				},
				Data
			} else nil,
			[TFActionsEnumModule.AcceptTrustedFriendInvalid] = {
				{
					isDisabled = true,
					text = UseLocalizationResult.accept,
					onActivated = function() end
				},
				Data
			},
			[TFActionsEnumModule.PendingTrustedConnection] = {
				{
					isDisabled = true,
					text = UseLocalizationResult.add,
					onActivated = function() end
				},
				Data
			},
			[TFActionsEnumModule.PendingIncomingTrustedConnection] = {
				{
					isDisabled = true,
					text = UseLocalizationResult.accept,
					onActivated = function() end
				},
				Data
			}
		}
	end, {
		p2,
		UseLocalizationResult,
		UseGetTFActionsCallbacksModuleResult
	})
	
	return if p2 then UseMemoResult[p2] else nil
end