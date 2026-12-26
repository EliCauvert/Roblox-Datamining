-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	ModalOpened = { Type = "pageLoad", Args = {} },
	SendInvite = {
		Type = "formInteraction",
		Args = { btn = "inviteFriend", aType = "click" }
	},
	CancelInvite = {
		Type = "formInteraction",
		Args = { btn = "cancelInvite", aType = "click" }
	},
	ErrorShown = {
		Type = "formInteraction",
		Args = { field = "inviteFailed", aType = "shown" }
	},
	CustomTextShown = {
		Type = "formInteraction",
		Args = { field = "customText", aType = "shown" }
	}
}