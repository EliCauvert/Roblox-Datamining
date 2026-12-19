local GetMainCollectionLayoutStoreModule = require(script.Parent.getMainCollectionLayoutStore)

return function(p1, p2)
	-- upvalues: GetMainCollectionLayoutStoreModule (copy)
	return p1 or ((if p2 then p2.layoutStore else nil) or GetMainCollectionLayoutStoreModule())
end