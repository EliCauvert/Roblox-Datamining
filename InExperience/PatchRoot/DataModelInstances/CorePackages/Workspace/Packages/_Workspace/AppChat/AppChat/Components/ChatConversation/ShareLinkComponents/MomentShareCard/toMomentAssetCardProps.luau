-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.React)
local AssetCardTypesModule = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
local _ = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)
local MomentDetailsStatusModule = require(script.Parent.MomentDetailsStatus)
local _ = require(script.Parent.MomentShareCardView)
local IconName = FoundationModule.Enums.IconName
local Status = AssetCardTypesModule.Status
local Map = {
	[MomentDetailsStatusModule.Loading] = Status.Loading,
	[MomentDetailsStatusModule.Ready] = Status.Ready,
	[MomentDetailsStatusModule.Unavailable] = Status.Error,
	[MomentDetailsStatusModule.Locked] = Status.Error,
	[MomentDetailsStatusModule.Error] = Status.Error
}

return function(p1, p2)
	-- upvalues: Map (copy), Status (copy), MomentDetailsStatusModule (copy), IconName (copy)
	local Entry = Map[p1.status] or Status.Loading
	
	return {
		status = Entry,
		errorText = if Entry == Status.Error then if p1.status == MomentDetailsStatusModule.Error then p2.errorText else p2.unavailableText else nil,
		groupShape = p2.groupShape,
		mediaRef = p2.mediaRef,
		media = {
			aspectRatio = 1,
			image = if p1.hasMedia then p1.posterContent else nil,
			isLoading = not p1.isPosterLoaded,
			overlayIcon = if p1.isVideo then IconName.PlayLarge else nil,
			onActivated = p1.onActivated,
			isSelectable = p1.selectable
		},
		footer = {
			titleText = p1.username,
			isTitleLoading = p1.isUsernameLoading,
			subtitleText = p1.metadataText,
			subtitleIcon = if p2.showMomentsGlyph then IconName.Moments else nil,
			isSubtitleLoading = p1.isMetadataLoading,
			onActivated = p1.onActivated
		}
	}
end