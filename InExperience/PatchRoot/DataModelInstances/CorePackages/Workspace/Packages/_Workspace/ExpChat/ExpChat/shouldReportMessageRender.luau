-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local T = {}

return function(p1): boolean
	-- upvalues: T (copy)
	if not p1.isHistorical then
		return true
	elseif T[p1.messageId] then
		return false
	else
		T[p1.messageId] = true
		
		return true
	end
end