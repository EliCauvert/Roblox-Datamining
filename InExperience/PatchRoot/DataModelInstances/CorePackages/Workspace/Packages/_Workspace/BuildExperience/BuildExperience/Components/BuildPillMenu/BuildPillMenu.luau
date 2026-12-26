-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local BuildOverflowMenuButtonModule = require(script.Parent.BuildOverflowMenuButton)
local StopPlaytestButtonModule = require(script.Parent.StopPlaytestButton)
local GetBuildOverflowMenuStoreModule = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)
local PublishStatusModule = require(BuildExperience.Chat.PublishStatus)
local LeaveExperienceModule = require(BuildExperience.utils.leaveExperience)
local FFlagBuildExperienceMenuImprovementsModule = require(BuildExperience.Flags.FFlagBuildExperienceMenuImprovements)
local FFlagBuildExperienceInExperienceEntryTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local GetInExperienceEventIdsModule = require(BuildExperience.Telemetry.getInExperienceEventIds)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(p1)
	-- upvalues: GetBuildOverflowMenuStoreModule (copy), PublishStatusModule (copy), ReactModule (copy), View (copy), FFlagBuildExperienceMenuImprovementsModule (copy), StopPlaytestButtonModule (copy), FFlagBuildExperienceInExperienceEntryTelemetryModule (copy), SendBuildExperienceEventModule (copy), GetInExperienceEventIdsModule (copy), LeaveExperienceModule (copy), BuildOverflowMenuButtonModule (copy), IconName (copy)
	local Store = p1.store or GetBuildOverflowMenuStoreModule()
	local UsePublishStatusResult = PublishStatusModule.usePublishStatus(p1.target)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy)
		if p2.type == "openPage" then
			if p1.onOpenPage then
				p1.onOpenPage(p2.page)
			end
		elseif p2.type == "openInvitePicker" then
			if p1.onOpenInvitePicker then
				p1.onOpenInvitePicker()
			end
		elseif p2.type == "openInviteManagement" then
			if p1.onOpenPlaytestManagement then
				p1.onOpenPlaytestManagement()
			end
		elseif p1.onAction then
			p1.onAction(p2)
		end
	end, {
		p1.onAction,
		p1.onOpenPage,
		p1.onOpenInvitePicker,
		p1.onOpenPlaytestManagement
	})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Pill = ReactModule.createElement(View, {
			tag = "row align-y-center gap-xsmall size-0-1100 auto-x padding-x-xsmall radius-circle clip bg-over-media-0",
			Position = p1.position,
			AnchorPoint = p1.anchorPoint,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, {
			StopPlaytest = if FFlagBuildExperienceMenuImprovementsModule then ReactModule.createElement(StopPlaytestButtonModule, {
				layoutOrder = 0,
				onActivated = function()
					-- upvalues: FFlagBuildExperienceInExperienceEntryTelemetryModule (upval), SendBuildExperienceEventModule (upval), p1 (copy), GetInExperienceEventIdsModule (upval), LeaveExperienceModule (upval)
					if FFlagBuildExperienceInExperienceEntryTelemetryModule then
						SendBuildExperienceEventModule("PLAYTEST_STOP_CLICK", {
							universeId = p1.target.universeId,
							placeId = p1.target.placeId,
							conversationId = p1.target.sessionId or GetInExperienceEventIdsModule().conversationId
						}, { context = "in_experience_pill" })
					end
					LeaveExperienceModule()
				end
			}) else nil,
			Overflow = ReactModule.createElement(BuildOverflowMenuButtonModule, {
				layoutOrder = 3,
				icon = IconName.ThreeDotsHorizontal,
				store = Store,
				target = p1.target,
				hasPublishedTurn = UsePublishStatusResult.hasPublishedTurn,
				hasPublishedVersion = UsePublishStatusResult.hasPublishedVersion,
				onAction = UseResult,
				onOpenCreatorCreditPage = p1.onOpenCreatorCreditPage
			})
		})
	})
end