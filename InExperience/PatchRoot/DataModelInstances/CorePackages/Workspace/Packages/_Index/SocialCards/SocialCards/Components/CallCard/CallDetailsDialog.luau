-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("SocialCards").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfilesModule = require(Parent.UserProfiles)
local AccessoryType = FoundationModule.Enums.AccessoryType
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Dialog = FoundationModule.Dialog
local List = FoundationModule.List
local Orientation = FoundationModule.Enums.Orientation
local UserProfileStore = UserProfilesModule.Stores.UserProfileStore

return function(p1)
	-- upvalues: ReactModule (copy), UserProfileStore (copy), SignalsModule (copy), SignalsReactModule (copy), List (copy), AccessoryType (copy), Dialog (copy), Orientation (copy), ButtonVariant (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UserProfileStore (upval), p1 (copy), SignalsModule (upval)
		local NamesByUserIds = UserProfileStore.get().fetchNamesByUserIds(p1.participantIds)
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: NamesByUserIds (copy)
			local CombinedNames = {}
			
			for _, Entry in NamesByUserIds(p2).data do
				CombinedNames[Entry.userId] = Entry.names.getCombinedName(p2)
			end
			return CombinedNames
		end)
	end, { p1.participantIds })))
	local Elements = {}
	
	for LayoutOrder, ParticipantId in p1.participantIds do
		Elements[ParticipantId] = ReactModule.createElement(List.Item, {
			LayoutOrder = LayoutOrder,
			leading = {
				type = AccessoryType.Avatar,
				userId = tonumber(ParticipantId)
			},
			title = UseSignalStateResult[ParticipantId]
		})
	end
	local UseSignalStateResultEntry = UseSignalStateResult[p1.participantIds[1]]
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		onClose = p1.onClose
	}, {
		Title = ReactModule.createElement(Dialog.Title, {
			text = if p1.isIncoming and UseSignalStateResultEntry ~= nil then `{UseSignalStateResultEntry} is calling you` else "Call details"
		}),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Participants = ReactModule.createElement(List.Root, {
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false }
			}, Elements)
		}),
		Actions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			orientation = Orientation.Vertical,
			actions = if p1.isIncoming then {
				{
					text = "Accept",
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onAccept
				},
				{
					text = "Decline",
					variant = ButtonVariant.Standard,
					onActivated = p1.onDecline
				}
			} else {
				{
					text = "Call",
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onCall
				}
			}
		})
	})
end