-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Dev = _G.__DEV__

return function(Index, Index1): boolean
	-- upvalues: Dev (copy)
	if Dev then
		assert(typeof(Index1) == "table", "Received a non-table as the second argument for instanceof")
	end
	if typeof(Index) ~= "table" then
		return false
	end
	local Success, Result = pcall(function(): boolean
		-- upvalues: Index1 (copy), Index (ref)
		return Index1.new ~= nil and Index.new == Index1.new
	end)
	
	if Success and Result then
		return true
	end
	local Map = { [Index] = true }
	while Index and typeof(Index) == "table" do
		Index = getmetatable(Index)
		
		if typeof(Index) == "table" then
			Index = Index.__index
			
			if Index == Index1 then
				return true
			end
		end
		if typeof(Index) ~= "table" then continue end
		if Map[Index] then
			return false
		end
		Map[Index] = true
	end
	return false
end