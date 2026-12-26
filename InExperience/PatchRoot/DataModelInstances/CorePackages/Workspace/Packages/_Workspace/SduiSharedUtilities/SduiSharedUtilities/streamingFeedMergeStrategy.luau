-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script:FindFirstAncestor("SduiSharedUtilities").SduiIntegrationTypes)

return function(Entry, _, _)
	return if #Entry == 1 and (Entry[1] == "entry_map" or Entry[1] == "entry_order") then "merge" else nil
end