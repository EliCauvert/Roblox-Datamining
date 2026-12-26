-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes)

return function(p1)
	return if type(p1) == "table" and (type(p1.creatorEnabled) == "boolean" and type(p1.viewerCanRead) == "boolean" and type(p1.viewerCanWrite) == "boolean") then {
		count = if type(p1.count) == "number" then p1.count else nil,
		countIsCapped = if type(p1.countIsCapped) == "boolean" then p1.countIsCapped else nil,
		creatorEnabled = p1.creatorEnabled,
		viewerCanRead = p1.viewerCanRead,
		viewerCanWrite = p1.viewerCanWrite
	} else nil
end