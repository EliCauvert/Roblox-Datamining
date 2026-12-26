-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled = game:DefineFastFlag("EnableStickyShortcutBarOnAllPlatformsIxpEnabled", false),
	FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer = game:DefineFastString("EnableStickyShortcutBarOnAllPlatformsIxpLayer", require(script:FindFirstAncestor("AppShortcutBar").Parent.ExperimentLayers).AppUserLayers.UnifyShortcutBarExposureLayer),
	FFlagStickyShortcutBarTvRemoteWithGamepad = game:DefineFastFlag("StickyShortcutBarTvRemoteWithGamepad", false),
	FFlagShortcutBarPlatformGamepadIcons = game:DefineFastFlag("ShortcutBarPlatformGamepadIcons", false),
	FFlagUnifyShortcutBarExposureTelemetry = game:DefineFastFlag("UnifyShortcutBarExposureTelemetry", false)
}