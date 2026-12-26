-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local T = {}

return function(Text: string)
	-- upvalues: T (copy)
	local Entry = T[Text]
	
	if Entry == nil then
		local Parts = string.split(Text, ".")
		table.freeze(Parts)
		T[Text] = Parts
		
		return Parts
	else
		return Entry
	end
end