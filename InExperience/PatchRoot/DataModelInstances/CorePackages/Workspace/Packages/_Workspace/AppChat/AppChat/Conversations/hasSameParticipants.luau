-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Llama = require(script:FindFirstAncestor("AppChat").Parent.LuaSocialLibrariesDeps).llama

return function(p1)
	-- upvalues: Llama (copy)
	if #p1.existing == #p1.new then
		local SortResult = Llama.List.sort(p1.existing)
		
		return Llama.List.equals(SortResult, (Llama.List.sort(p1.new)))
	else
		return false
	end
end