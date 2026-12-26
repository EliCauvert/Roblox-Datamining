-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PurchasePromptDisplayOrder: number = if require(script.Parent.Parent.SharedFlags.FFlagCapturesGalleryAboveSideSheet) then 16 else 14

return {
	SideSheetDisplayOrder = 12,
	WindowBesideSideSheetDisplayOrder = 13,
	GalleryCarouselDisplayOrder = 14,
	GalleryCreationFlowDisplayOrder = 15,
	FriendsChatFrameDisplayOrder = 20,
	FriendsChatDisplayOrder = 30,
	FriendsChatOverlayDisplayOrder = 40,
	PurchasePromptDisplayOrder = PurchasePromptDisplayOrder,
	PurchasePromptTooltipDisplayOrder = PurchasePromptDisplayOrder + 1,
	IntegrationIds = {
		People = "people",
		InviteFriends = "invite_friends",
		ConnectDropdown = "connect_dropdown"
	}
}