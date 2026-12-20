return function(p1, Callback)
	local Tbl = {}
	local Tbl1 = {}
	
	for _, value in p1.bar do
		if Tbl[value.route] == nil then
			Tbl[value.route] = value
		end
	end
	for i, container in p1.containers do
		for _, subtab in container.subtabs do
			if Callback == nil or Callback(subtab.route) then
				Tbl1[subtab.route] = i
			end
		end
	end
	return table.freeze({
		bar = table.freeze(Tbl),
		viewContainers = table.freeze(Tbl1)
	})
end