-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local Config = { dampingRatio = 1, frequency = 3 }

return function(p1)
	-- upvalues: UsePreferencesFunction (copy), ReactModule (copy), ReactOtterModule (copy), Config (copy)
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseRefResult = ReactModule.useRef(nil)
	
	local function finishHiding() --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy)
		local CurrentFunction: () -> () = UseRefResult.current
		UseRefResult.current = nil
		
		if CurrentFunction ~= nil then
			CurrentFunction()
		end
	end
	
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, (ReactModule.useCallback(function(A: number)
		-- upvalues: UseRefResult (copy), finishHiding (copy)
		if A <= 0 then
			finishHiding()
		end
	end, {})))
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), p1 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), ReducedMotion (copy), Config (upval), finishHiding (copy)
		finishHiding()
		if p1 == nil then
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
			
			return
		end
		if ReducedMotion then
			UseAnimatedBindingResult2(ReactOtterModule.instant(1))
		else
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, Config))
		end
	end, { p1, ReducedMotion })
	ReactModule.useEffect(function()
		-- upvalues: finishHiding (copy)
		return finishHiding
	end, {})
	
	return {
		shown = UseAnimatedBindingResult,
		hide = ReactModule.useCallback(function(Callback: () -> ())
			-- upvalues: ReducedMotion (copy), UseRefResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
			if ReducedMotion then
				Callback()
			else
				UseRefResult.current = Callback
				UseAnimatedBindingResult2(ReactOtterModule.spring(0, Config))
			end
		end, { ReducedMotion, UseAnimatedBindingResult2 })
	}
end