-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.CoreScriptsRoactCommon)

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy), SignalsModule (upval)
		UseStateResult2(p1)
		
		return SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (upval), UseStateResult2 (upval)
			p1.getCount(p2)
			UseStateResult2(p1)
		end)
	end, { p1 })
	
	return UseStateResult
end