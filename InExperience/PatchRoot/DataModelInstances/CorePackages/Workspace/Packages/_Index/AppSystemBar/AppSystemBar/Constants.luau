-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	TOP_BAR_SIZE = 64,
	GAMEPAD_BOTTOM_BAR_SIZE = 72,
	BOTTOM_BAR_SIZE = if require(script:FindFirstAncestor("AppSystemBar").Parent.SharedFlags).FFlagShrinkAppNavBar then 52 else 64
}