-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").UniversalMessage.Types)
local Module = {
	quickWordsGroup = {
		categoryGroupId = "quick-words",
		name = "Quick Words",
		categories = {
			{
				categoryId = "general",
				name = "General",
				items = {
					{
						content = {
							kind = "preset",
							presetId = "good-game",
							text = "Good game"
						}
					},
					{
						content = {
							kind = "preset",
							presetId = "good-luck",
							text = "Good luck"
						}
					},
					{
						content = {
							kind = "preset",
							presetId = "play-again",
							text = "Play again"
						}
					}
				}
			},
			{
				categoryId = "play-together",
				name = "Play together",
				items = {
					{
						content = {
							kind = "preset",
							presetId = "want-to-play",
							text = "Want to play?"
						}
					},
					{
						content = { kind = "preset", presetId = "join-me", text = "Join me" }
					}
				}
			}
		}
	},
	emojisGroup = {
		categoryGroupId = "emojis",
		name = "Emojis",
		categories = {
			{
				categoryId = "top-picks",
				name = "Top picks",
				items = {
					{
						content = {
							kind = "emoji",
							emojiId = "grinning-face",
							unicode = "😀",
							name = "grinning-face"
						}
					},
					{
						content = {
							kind = "emoji",
							emojiId = "waving-hand",
							unicode = "👋",
							name = "waving-hand"
						}
					},
					{
						content = {
							kind = "emoji",
							emojiId = "thumbs-up",
							unicode = "👍",
							name = "thumbs-up"
						}
					},
					{
						content = {
							kind = "emoji",
							emojiId = "party-popper",
							unicode = "🎉",
							name = "party-popper"
						}
					}
				}
			}
		}
	}
}
Module.enabledCatalog = {
	status = "enabled",
	categoryGroups = { Module.quickWordsGroup, Module.emojisGroup }
}
Module.disabledCatalog = { status = "disabled", categoryGroups = {} }
Module.quickWordsOnlyCatalog = {
	status = "enabled",
	categoryGroups = { Module.quickWordsGroup }
}
Module.emojisOnlyCatalog = {
	status = "enabled",
	categoryGroups = { Module.emojisGroup }
}

return Module