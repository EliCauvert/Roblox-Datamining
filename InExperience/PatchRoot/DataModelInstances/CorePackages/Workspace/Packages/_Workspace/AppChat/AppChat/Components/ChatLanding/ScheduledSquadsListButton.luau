-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SquadExternalContractProviderModule = require(Parent.SquadsCore.SquadExternalContractProvider)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local ScheduledSquadActionEnum = require(Parent.Squads.Enums).ScheduledSquadActionEnum
local EventNamesModule = require(Parent.SquadsCore.EventNames)
local SquadExternalContractContext = SquadExternalContractProviderModule.SquadExternalContractContext
local UseCurrentSquadIdFunction = require(Parent.SquadsCore.Hooks).useCurrentSquadId
local IconButton = FoundationModule.IconButton
local ScheduledSquadsListSheet = require(Parent.Squads.Components).ScheduledSquadsListSheet

return function(p1)
	-- upvalues: UseCurrentSquadIdFunction (copy), ReactModule (copy), SquadExternalContractContext (copy), EventNamesModule (copy), ScheduledSquadActionEnum (copy), IconButton (copy), FoundationModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), ScheduledSquadsListSheet (copy)
	local UseCurrentSquadIdResult = UseCurrentSquadIdFunction()
	local UseContextResult = ReactModule.useContext(SquadExternalContractContext)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseContextResult (copy), EventNamesModule (upval), ScheduledSquadActionEnum (upval), p1 (copy), UseCurrentSquadIdResult (copy), UseStateResult2 (copy)
		UseContextResult.fireSquadAnalytics(EventNamesModule.ScheduledSquadAction, {
			actionType = ScheduledSquadActionEnum.ViewSubscribedScheduledSquadsList,
			source = p1.source,
			squadId = UseCurrentSquadIdResult,
			squadLocation = UseContextResult.squadLocation
		})
		UseStateResult2(true)
	end, {
		UseCurrentSquadIdResult,
		UseStateResult2,
		UseContextResult.fireSquadAnalytics,
		UseContextResult.squadLocation
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, { UseStateResult2 })
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		ScheduledSquadsListButton = ReactModule.createElement(IconButton, {
			icon = FoundationModule.Enums.IconName.Calendar,
			LayoutOrder = p1.layoutOrder,
			onActivated = UseResult,
			testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatLandingTopBarIconButton("scheduledSquads") else nil
		}),
		ScheduledSquadsListSheet = ReactModule.createElement(ScheduledSquadsListSheet, { isOpen = UseStateResult, onClose = UseResult1 })
	})
end