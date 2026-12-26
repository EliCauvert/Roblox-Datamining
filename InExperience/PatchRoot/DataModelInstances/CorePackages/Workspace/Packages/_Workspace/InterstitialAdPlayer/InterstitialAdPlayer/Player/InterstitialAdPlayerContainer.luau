-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local ReactModule = require(InterstitialAdPlayer.Parent.React)
local InterstitialAdPlayerViewModule = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local UseInterstitialAdPlayerViewModelModule = require(InterstitialAdPlayer.Player.useInterstitialAdPlayerViewModel)

return function(p1)
	-- upvalues: UseInterstitialAdPlayerViewModelModule (copy), ReactModule (copy), InterstitialAdPlayerViewModule (copy)
	return ReactModule.createElement(InterstitialAdPlayerViewModule, (UseInterstitialAdPlayerViewModelModule(p1)))
end