-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return table.freeze({
	MAX_MESSAGE_LENGTH = 256,
	Counters = table.freeze({
		Opened = "AvatarWorkshopOpened",
		Closed = "AvatarWorkshopClosed",
		ReachedCustomize = "AvatarWorkshopReachedCustomize",
		SaveAvatar = "AvatarWorkshopSaveAvatar",
		RespawnChoice = "AvatarWorkshopRespawnChoice",
		Respawn = "AvatarWorkshopRespawn"
	}),
	Stats = table.freeze({ SaveAvatarLatency = "AvatarWorkshopSaveAvatarLatency" }),
	Status = table.freeze({
		Request = "request",
		Success = "success",
		Error = "error",
		Unchanged = "unchanged"
	}),
	Views = table.freeze({ YourAvatars = "YourAvatars", Customize = "Customize" }),
	RespawnChoices = table.freeze({
		Respawn = "respawn",
		Later = "later",
		Dismissed = "dismissed"
	}),
	RespawnResults = table.freeze({
		Disabled = "disabled",
		DeveloperCallback = "developerCallback",
		Reset = "reset",
		NoCharacter = "noCharacter"
	})
})