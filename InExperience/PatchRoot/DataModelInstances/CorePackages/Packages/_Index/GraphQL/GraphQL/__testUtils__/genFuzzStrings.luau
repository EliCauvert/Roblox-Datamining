-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return {
	genFuzzStrings = function(p1)
		return coroutine.wrap(function()
			-- upvalues: p1 (copy)
			local AllowedChars = p1.allowedChars
			local CountAllowedChars = #AllowedChars
			local Total = 0
			
			for i = 1, p1.maxLength do
				Total += CountAllowedChars ^ i
			end
			coroutine.yield("")
			
			for i = 0, Total - 1 do
				local Str = ""
				local i1: number = i
				while i1 >= 0 do
					local IRemainder = i1 % CountAllowedChars
					Str = AllowedChars[IRemainder + 1] .. Str
					i1 = (i1 - IRemainder) / CountAllowedChars - 1
				end
				coroutine.yield(Str)
			end
		end)
	end
}