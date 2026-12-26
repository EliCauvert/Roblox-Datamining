-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local UseEffectFunction = ReactModule.useEffect
local UseStateFunction = ReactModule.useState
local _ = require(Parent.cache)
local Metatable = { __value = "nil placeholder" }

return {
	useReactiveVar = function(Callback)
		-- upvalues: UseStateFunction (copy), UseEffectFunction (copy), Metatable (copy)
		local CallbackResult = Callback()
		local _, UseStateResult2 = UseStateFunction(CallbackResult)
		UseEffectFunction(function()
			-- upvalues: Callback (copy), CallbackResult (copy), UseStateResult2 (copy)
			local CallbackResult1 = Callback()
			
			if CallbackResult == CallbackResult1 then
				return Callback:onNextChange(UseStateResult2)
			else
				UseStateResult2(CallbackResult1)
			end
		end, { CallbackResult or Metatable })
		
		return CallbackResult
	end
}