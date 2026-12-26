-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return {
	deprecate = function(Callback, p1, p2)
		return function(...)
			-- upvalues: p1 (copy), p2 (copy), Callback (copy)
			if p1 then
				warn(("[http] %s deprecated in version %s. See documentation at http://requests.paric.xyz/"):format(p2, p1 or "Function"))
			else
				warn(("[http] %s deprecated. See documentation at http://requests.paric.xyz/"):format(p2 or "Function"))
			end
			return Callback(...)
		end
	end
}