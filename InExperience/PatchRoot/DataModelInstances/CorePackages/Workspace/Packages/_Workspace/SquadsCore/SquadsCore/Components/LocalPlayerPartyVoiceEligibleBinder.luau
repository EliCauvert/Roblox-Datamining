-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SquadsCore").Parent
local ReactModule = require(Parent.React)
local CrossExperienceVoiceModule = require(Parent.CrossExperienceVoice)
local UseIsLocalPlayerPartyVoiceEligibleModule = require(script.Parent.Parent.Hooks.useIsLocalPlayerPartyVoiceEligible)
local UseIsBackgroundDMActiveFunction = CrossExperienceVoiceModule.Hooks.useIsBackgroundDMActive

return function(p1)
	-- upvalues: UseIsLocalPlayerPartyVoiceEligibleModule (copy), UseIsBackgroundDMActiveFunction (copy), ReactModule (copy)
	local UseIsLocalPlayerPartyVoiceEligibleModuleResult = UseIsLocalPlayerPartyVoiceEligibleModule()
	local UseIsBackgroundDMActiveResult = UseIsBackgroundDMActiveFunction()
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseIsLocalPlayerPartyVoiceEligibleModuleResult (copy), UseIsBackgroundDMActiveResult (copy)
		p1.onChange(UseIsLocalPlayerPartyVoiceEligibleModuleResult and UseIsBackgroundDMActiveResult)
	end, {
		UseIsLocalPlayerPartyVoiceEligibleModuleResult,
		UseIsBackgroundDMActiveResult
	})
	
	return nil
end