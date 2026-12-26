-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local RoactModule = require(game:GetService("CorePackages").Packages.Roact)
local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local InfoBannerModule = require(Components.InfoBanner)
local VirtualListModule = require(Components.VirtualList)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSectionModule = require(script.Parent.CollapsibleSection)
local MainViewRemoteOperationsPanelModule = require(script.Parent.MainViewRemoteOperationsPanel)
local VoiceDebugViewerRoleModule = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccessModule = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleLabelsModule = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRowModule = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local Map = {
	[VoiceDebugRoleConstantsModule.EventName.VoiceSetupFailed] = true
}

return function(p1)
	-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), MainViewRemoteOperationsPanelModule (copy), VoiceDebugRoleAccessModule (copy), VoiceDebugViewerRoleModule (copy), VoiceDebugRoleLabelsModule (copy), VoiceDebugRoleConstantsModule (copy), RoactModule (copy), CollapsibleSectionModule (copy), InfoBannerModule (copy), VirtualListModule (copy), VoiceDebugRoleLogRowModule (copy), Map (copy), ConstantsModule (copy)
	if not ShouldShowVoiceDebugRoleViewsModule() then
		return nil
	end
	local RemoteOperations = p1.remoteOperations or {}
	local ViewerRole = p1.viewerRole
	local MergeChronologicallyResult = MainViewRemoteOperationsPanelModule._mergeChronologically(RemoteOperations.sent or {}, RemoteOperations.received or {})
	local Items = {}
	local Names = {}
	
	for i = #MergeChronologicallyResult, 1, -1 do
		local MergeChronologicallyResultEntry = MergeChronologicallyResult[i]
		Names[#Names + 1] = MergeChronologicallyResultEntry.name
		
		if VoiceDebugRoleAccessModule.canSeeEvent(ViewerRole, MergeChronologicallyResultEntry.name) then
			Items[#Items + 1] = MergeChronologicallyResultEntry
		end
	end
	local IsReconnecting = ViewerRole == VoiceDebugViewerRoleModule.Player and VoiceDebugRoleLabelsModule.isReconnecting(Names)
	local IsNotReceivedCaptureEnabled: boolean = RemoteOperations.sent ~= nil and RemoteOperations.receivedCaptureEnabled ~= true
	local MessageCaptureOffBanner = if IsNotReceivedCaptureEnabled then VoiceDebugRoleConstantsModule.Text.MessageCaptureOffBanner elseif IsReconnecting then VoiceDebugRoleConstantsModule.Text.ReconnectingBanner else nil
	local LogRowHeight = VoiceDebugRoleConstantsModule.LOG_ROW_HEIGHT
	
	return RoactModule.createElement(CollapsibleSectionModule, {
		title = VoiceDebugRoleConstantsModule.Text.MessageLogTitle,
		layoutOrder = p1.layoutOrder
	}, {
		Banner = if MessageCaptureOffBanner then RoactModule.createElement(InfoBannerModule, { layoutOrder = 1, text = MessageCaptureOffBanner }) else nil,
		List = RoactModule.createElement(VirtualListModule, {
			layoutOrder = 2,
			items = Items,
			rowHeight = LogRowHeight,
			renderItem = function(p2, LayoutOrder)
				-- upvalues: RoactModule (upval), VoiceDebugRoleLogRowModule (upval), VoiceDebugRoleLabelsModule (upval), ViewerRole (copy), Map (upval), ConstantsModule (upval)
				return RoactModule.createElement(VoiceDebugRoleLogRowModule, {
					text = VoiceDebugRoleLabelsModule.labelForEvent(ViewerRole, p2.name),
					textColor = if Map[p2.name] then ConstantsModule.Color.ErrorRed else nil,
					layoutOrder = LayoutOrder
				})
			end,
			size = UDim2.new(1, 0, 0, if #Items > 0 then math.min(#Items * LogRowHeight, VoiceDebugRoleConstantsModule.MAX_MESSAGE_LOG_HEIGHT) else LogRowHeight * VoiceDebugRoleConstantsModule.EMPTY_LIST_ROW_COUNT),
			emptyText = VoiceDebugRoleConstantsModule.Text.NoMessagesYet
		})
	})
end