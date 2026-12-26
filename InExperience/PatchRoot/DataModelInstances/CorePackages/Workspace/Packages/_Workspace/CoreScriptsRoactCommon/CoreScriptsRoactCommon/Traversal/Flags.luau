-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UseLocalTraversalHistory699v1 = game:DefineFastFlag("UseLocalTraversalHistory699v1", false)
local UseTeleportTraversalHistory699v1 = game:DefineFastFlag("UseTeleportTraversalHistory699v1", false)
local UseLocalTraversalHistory699v1_1 = UseLocalTraversalHistory699v1 or UseTeleportTraversalHistory699v1

return {
	FFlagAddTraversalBackButton = game:DefineFastFlag("AddTraversalBackButton699v1", false) and UseLocalTraversalHistory699v1_1,
	FFlagAddTraversalBackButtonAnimation = game:DefineFastFlag("AddTraversalBackButtonAnimation699v1", false) and UseLocalTraversalHistory699v1_1,
	FFlagAddTraversalHistory = game:DefineFastFlag("AddTraversalHistory699v1", false) and UseLocalTraversalHistory699v1_1,
	FFlagUseLocalTraversalHistory = UseLocalTraversalHistory699v1,
	FFlagUseTeleportTraversalHistory = UseTeleportTraversalHistory699v1,
	FIntMaximumTraversalHistoryItemsFetch = game:DefineFastInt("MaximumTraversalHistoryItemsFetch", 20),
	FFlagTraversalExpPagePaddingFixes = game:DefineFastFlag("TraversalExpPagePaddingFixes709", false)
}