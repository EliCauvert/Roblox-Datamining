-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local InsertFunction = table.insert

return function(Text: string, p1)
	-- upvalues: InsertFunction (copy)
	local T = {}
	local T1 = {}
	local A = 1
	
	if p1 then
		local StartIndex, EndIndex = Text:find(p1, A)
		while StartIndex do
			InsertFunction(T1, Text:sub(StartIndex, EndIndex))
			InsertFunction(T, Text:sub(A, StartIndex - 1))
			A = EndIndex + 1
			StartIndex, EndIndex = Text:find(p1, A)
		end
		InsertFunction(T, Text:sub(A))
		
		return T, T1
	else
		for i = 1, #Text do
			InsertFunction(T, Text:sub(i, i))
		end
		return T
	end
end