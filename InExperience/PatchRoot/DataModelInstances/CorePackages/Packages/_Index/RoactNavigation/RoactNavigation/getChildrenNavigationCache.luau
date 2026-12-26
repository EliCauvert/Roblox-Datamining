-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	if not p1 then
		return {}
	end
	if not p1._childrenNavigation then
		p1._childrenNavigation = {}
	end
	local ChildrenNavigation = p1._childrenNavigation
	local T = {}
	
	for i, Value in p1.state.routes or {} do
		T[Value.key] = true
	end
	if not p1.state.isTransitioning then
		for i, _ in ChildrenNavigation do
			if not T[i] then
				ChildrenNavigation[i] = nil
			end
		end
	end
	return p1._childrenNavigation
end