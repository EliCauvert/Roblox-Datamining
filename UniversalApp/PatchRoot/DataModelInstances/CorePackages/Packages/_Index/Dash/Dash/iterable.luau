-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.Types)

return function(p1)
	local Index = 1
	local Flag = true
	local NextEntry = nil
	
	return function()
		-- upvalues: Flag (ref), p1 (copy), Index (ref), NextEntry (ref)
		if Flag then
			local v1 = p1[Index]
			
			if v1 ~= nil then
				local Index1: number = Index
				Index += 1
				
				return Index1, v1
			end
			Flag = false
		end
		while true do
			NextEntry = next(p1, NextEntry)
			if typeof(NextEntry) == "number" and NextEntry > 0 and NextEntry < Index and NextEntry % 1 == 0 then
				continue
		end
		if NextEntry == nil then
			return nil
		else
			return NextEntry, p1[NextEntry]
		end
	end
end