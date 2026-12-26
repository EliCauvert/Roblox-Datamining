-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Observable = require(script.Parent.Observable).Observable

return {
	fixObservableSubclass = function(Observables)
		-- upvalues: Observable (copy)
		local function set(Key)
			-- upvalues: Observables (copy), Observable (upval)
			Observables[Key] = Observable
		end
		
		Observables["@@species"] = Observable
		
		return Observables
	end
}