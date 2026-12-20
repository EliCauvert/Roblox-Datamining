local ResolveSduiCacheEntryModule = require(script:FindFirstAncestor("SduiPage").Parent.SduiBuilder.Response.resolveSduiCacheEntry)

return function(p1, p2, p3)
	-- upvalues: ResolveSduiCacheEntryModule (copy)
	return ResolveSduiCacheEntryModule(if p2 then p2.entries else nil, p3, if p1 then `{p3}_{p1}` else nil)
end