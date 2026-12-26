-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local DependenciesModule = require(CrossExperienceVoice.dependencies)
local React = DependenciesModule.React
local ReactOtter = DependenciesModule.ReactOtter
local _ = require(CrossExperienceVoice.Common.Types)

return function(p1)
	-- upvalues: React (copy), ReactOtter (copy)
	local UseRefResult = React.useRef(nil)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtter.useAnimatedBinding(p1, function()
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current then
			UseRefResult.current()
			UseRefResult.current = nil
		end
	end)
	
	return UseAnimatedBindingResult, (React.useCallback(function(p2, p3)
		-- upvalues: UseRefResult (copy), UseAnimatedBindingResult2 (copy), ReactOtter (upval)
		local function animateStep(p4, Current) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), UseAnimatedBindingResult2 (upval), ReactOtter (upval)
			UseRefResult.current = Current
			UseAnimatedBindingResult2(ReactOtter.ease(p4.value, {
				duration = p4.durationInMs / 1000,
				easingStyle = p4.easingStyle
			}))
		end
		
		local function animateImpl(p4, p5, Callback)
			-- upvalues: animateImpl (copy), UseRefResult (upval), UseAnimatedBindingResult2 (upval), ReactOtter (upval), animateStep (copy)
			local v1 = p4[p5]
			
			if v1 ~= nil then
				animateStep(v1, function()
					-- upvalues: Callback (copy), p5 (copy), animateImpl (upval), p4 (copy)
					if Callback then
						Callback(p5)
					end
					animateImpl(p4, p5 + 1, Callback)
				end)
			end
		end
		
		return animateImpl(p2, 1, p3)
	end, {}))
end