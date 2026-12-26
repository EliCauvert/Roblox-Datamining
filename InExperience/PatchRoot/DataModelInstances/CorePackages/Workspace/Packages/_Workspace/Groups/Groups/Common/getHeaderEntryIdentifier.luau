-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local _ = require(Groups.Parent.Signals)
local GetSavedEntryIdentifierModule = require(Groups.Common.getSavedEntryIdentifier)

return function(p1, p2)
	-- upvalues: GetSavedEntryIdentifierModule (copy)
	return GetSavedEntryIdentifierModule(p1, "groupHeader", p2)
end