-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(Current)
	-- upvalues: UseTokensModule (copy), UsePreferencesModule (copy), ReactModule (copy), ReactOtterModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(Current, (ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})))
	local UseRefResult = ReactModule.useRef(Current)
	
	if UseRefResult.current ~= Current then
		UseRefResult.current = Current
		
		if not UsePreferencesModuleResult.reducedMotion then
			UseStateResult2(true)
		end
	end
	ReactModule.useEffect(function()
		-- upvalues: UsePreferencesModuleResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Current (copy), UseStateResult2 (copy), UseTokensModuleResult (copy)
		if UsePreferencesModuleResult.reducedMotion then
			UseAnimatedBindingResult2((ReactOtterModule.instant(Current)))
			UseStateResult2(false)
		else
			UseAnimatedBindingResult2(ReactOtterModule.ease(Current, {
				duration = UseTokensModuleResult.Time.Time_200,
				easingStyle = UseTokensModuleResult.Ease.StandardOut
			}))
		end
	end, {
		Current,
		UsePreferencesModuleResult.reducedMotion,
		UseTokensModuleResult.Ease.StandardOut,
		UseTokensModuleResult.Time.Time_200
	})
	
	return UseAnimatedBindingResult, UseStateResult
end