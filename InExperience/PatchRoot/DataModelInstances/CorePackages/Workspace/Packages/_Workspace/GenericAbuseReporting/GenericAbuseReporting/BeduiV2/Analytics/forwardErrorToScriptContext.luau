-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	task.spawn(function()
		-- upvalues: p2 (copy), p1 (copy)
		error(tostring(p1) .. "\n" .. (if p2 then p2 else ""), 0)
	end)
end