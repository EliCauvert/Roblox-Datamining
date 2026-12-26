-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Parent.Parent.Parent.ES7Types)

return function(Tbl, Callback, p1)
	local Buffer = nil
	if not Callback then
		Buffer = table.clone(Tbl)
		
		return Buffer
	end
	local CountTbl = #Tbl
	Buffer = table.create(CountTbl)
	
	for i = 1, CountTbl do
		if p1 == nil then
			Buffer[i] = Callback(Tbl[i], i)
		else
			Buffer[i] = Callback(p1, Tbl[i], i)
		end
	end
	return Buffer
end