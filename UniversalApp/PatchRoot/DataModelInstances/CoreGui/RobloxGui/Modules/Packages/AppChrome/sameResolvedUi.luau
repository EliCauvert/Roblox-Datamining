return function(p1, p2): boolean
	if p1.variant ~= p2.variant or p1.regions.navigation ~= p2.regions.navigation or p1.regions.content ~= p2.regions.content or p1.regions.support ~= p2.regions.support or #p1.affixed ~= #p2.affixed or #p1.ignoredRequests ~= #p2.ignoredRequests then
		return false
	end
	for i, value in p1.affixed do
		if value.id ~= p2.affixed[i].id or value.expressed ~= p2.affixed[i].expressed then
			return false
		end
	end
	for i1, ignoredRequest in p1.ignoredRequests do
		if ignoredRequest ~= p2.ignoredRequests[i1] then
			return false
		end
	end
	return true
end