-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)

return function(p1, p2): number
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), UseStateResult2 (copy)
		if p2.Y < p1.Y then
			UseStateResult2(true)
		else
			UseStateResult2(false)
		end
	end, { p1, p2 })
	
	return if UseStateResult then 16 else 0
end