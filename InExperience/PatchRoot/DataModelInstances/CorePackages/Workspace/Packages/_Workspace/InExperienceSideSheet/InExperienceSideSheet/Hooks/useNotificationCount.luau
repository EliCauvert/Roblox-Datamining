-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local _ = require(Parent.Chrome)
local ReactModule = require(Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(not p1:isEmpty())
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(p1:get().value or 0)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UseBindingResult2 (copy)
		p1:connect(function(p2)
			-- upvalues: p1 (upval), UseStateResult2 (upval), UseBindingResult2 (upval)
			if p1:isEmpty() then
				UseStateResult2(false)
			else
				UseBindingResult2((math.min(p2.value, 99)))
				UseStateResult2(true)
			end
		end)
	end, { p1 })
	
	return UseStateResult, UseBindingResult
end