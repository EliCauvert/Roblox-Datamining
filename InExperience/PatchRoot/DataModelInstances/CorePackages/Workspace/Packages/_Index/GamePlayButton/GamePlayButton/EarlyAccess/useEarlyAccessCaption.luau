-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local UseCountdownTextModule = require(GamePlayButton.EarlyAccess.useCountdownText)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization

return function(p1)
	-- upvalues: UseCountdownTextModule (copy), UseLocalizationFunction (copy)
	local UseCountdownTextModuleResult = UseCountdownTextModule(if p1 then p1.unlockTimestamp else nil)
	local UseLocalizationResult = UseLocalizationFunction({
		joinIn = {
			"Feature.RobloxSubscription.Action.JoinIn",
			time = UseCountdownTextModuleResult
		}
	})
	
	return if UseCountdownTextModuleResult == "" then nil else UseLocalizationResult.joinIn
end