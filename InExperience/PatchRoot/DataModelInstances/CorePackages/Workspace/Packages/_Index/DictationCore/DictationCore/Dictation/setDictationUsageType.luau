-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, p2, p3)
	return (pcall(function()
		-- upvalues: p1 (copy), p3 (copy), p2 (copy)
		p1.UsageType = p3 or (if p2 then "continuous" else "dictation")
	end))
end