return function(List, List1)
	local List2 = {}
	
	for i, value in List do
		local Entry = List1[i]
		
		if Entry == nil then
			table.insert(List2, `{i}: ceiling {value} but the probe never rendered it (renamed? move the ceiling to the new name)`)
		elseif value < Entry then
			table.insert(List2, `{i}: {Entry} renders over the ceiling {value}`)
		end
	end
	for i1, value1 in List1 do
		if List[i1] == nil then
			table.insert(List2, `{i1}: rendered {value1} times with no ceiling (add lua-apps' count)`)
		end
	end
	if #List2 > 0 then
		table.sort(List2)
		error(`render ceilings do not match the probe:\n  {table.concat(List2, "\n  ")}`, 2)
	end
end