-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local CreateEffectFunction = require(Parent.Signals).createEffect

return function(Callback)
	-- upvalues: ReactModule (copy), CreateEffectFunction (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Callback(false))
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseBindingResult2 (copy), Callback (copy), CreateEffectFunction (upval)
		UseBindingResult2(Callback(false))
		
		return CreateEffectFunction(function(p1)
			-- upvalues: UseBindingResult2 (upval), Callback (upval)
			UseBindingResult2(Callback(p1))
		end)
	end, { Callback })
	
	return UseBindingResult
end