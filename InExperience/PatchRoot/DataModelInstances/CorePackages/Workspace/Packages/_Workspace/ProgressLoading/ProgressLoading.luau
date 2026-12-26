-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CreateLazyComponentFunction = require(script.Parent.RoactUtils).Components.createLazyComponent
local _ = require(script.TiltLoadingScreen.Types)

return {
	Components = {
		Footer = CreateLazyComponentFunction(function()
			return require(script.Components.Footer)
		end),
		TiltKeyart = CreateLazyComponentFunction(function()
			return require(script.TiltLoadingScreen.Components.TiltKeyart)
		end),
		TiltLockup = CreateLazyComponentFunction(function()
			return require(script.TiltLoadingScreen.Components.TiltLockup)
		end)
	},
	ProgressLoadingAssetsScreenGui = CreateLazyComponentFunction(function()
		return require(script.ProgressLoadingAssetsScreenGui)
	end),
	PreGameLoadingScreen = CreateLazyComponentFunction(function()
		return require(script.PreGameLoadingScreen)
	end),
	GetDeferredAssetStore = require(script.Stores.GetDeferredAssetStore),
	PregameOverride = require(script.Stores.PregameOverride),
	PregameSwitchBlockers = require(script.Stores.PregameSwitchBlockers),
	TiltLoadingScreen = CreateLazyComponentFunction(function()
		return require(script.TiltLoadingScreen)
	end),
	useLoadingScreenAnimation = require(script.TiltLoadingScreen.Hooks.useLoadingScreenAnimation),
	isTiltLoadingScreenEnabled = require(script.TiltLoadingScreen.isTiltLoadingScreenEnabled),
	LoadingScreenView = CreateLazyComponentFunction(function()
		return require(script.LoadingScreenView)
	end),
	AutoTranslateBadge = CreateLazyComponentFunction(function()
		return require(script.Components.AutoTranslateBadge)
	end),
	PolicyContainer = CreateLazyComponentFunction(function()
		return require(script.Components.PolicyContainer)
	end),
	ServerStatus = CreateLazyComponentFunction(function()
		return require(script.Components.ServerStatus)
	end),
	ServerStatusWithCountdown = CreateLazyComponentFunction(function()
		return require(script.Components.ServerStatusWithCountdown)
	end),
	PlaceLauncherState = require(script.Enums.PlaceLauncherState),
	createNetworking = require(script.createNetworking),
	["jest.config"] = script["jest.config"]
}