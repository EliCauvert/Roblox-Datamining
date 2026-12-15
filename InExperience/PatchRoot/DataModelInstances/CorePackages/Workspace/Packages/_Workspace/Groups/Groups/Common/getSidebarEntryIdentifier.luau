local Groups = script:FindFirstAncestor("Groups")
local _ = require(Groups.Parent.Signals)
local GetSavedEntryIdentifierModule = require(Groups.Common.getSavedEntryIdentifier)

return function(p1, p2)
	-- upvalues: GetSavedEntryIdentifierModule (copy)
	return GetSavedEntryIdentifierModule(p1, "groupSidebar", p2)
end