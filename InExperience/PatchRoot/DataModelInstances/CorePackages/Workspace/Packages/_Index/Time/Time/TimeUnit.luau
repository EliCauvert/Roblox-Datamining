-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Meta = setmetatable({}, {
	__index = function(_, p1)
		error(("Invalid TimeUnit \"%s\""):format((tostring(p1))), 2)
	end
})
Meta.Seconds = "Seconds"
Meta.Minutes = "Minutes"
Meta.Hours = "Hours"
Meta.Days = "Days"
Meta.Months = "Months"
Meta.Years = "Years"
Meta.Weeks = "Weeks"

return Meta