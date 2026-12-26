-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

return function(p1): string
	local Traceback: string = debug.traceback()
	local v1: number? = nil
	local A = 1
	
	for _ = 1, 1 + (p1 or 5) do
		local _, EndIndex = Traceback:find("\n", A, true)
		
		if not EndIndex then
			return Traceback:sub(v1 or 1)
		end
		A = EndIndex + 1
		
		if not v1 then
			v1 = A
		end
	end
	return Traceback:sub(v1 or 1, A - 1)
end