-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastString("ExperienceDetailsLayer", "PlayerApp.GameDetailsPage")
game:DefineFastString("NotificationsOptInImprovementsFieldName", "enable_edp_notifications_opt_in")

return {
	getNotificationsVariantFieldName = game:GetFastString("NotificationsOptInImprovementsFieldName")
}