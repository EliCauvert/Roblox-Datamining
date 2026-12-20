local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return function(p1): string
	local Text: string = `[{p1.tag}] {p1.message}`
	local Context = p1.context
	
	if Context == nil then
		return Text
	end
	local List = {}
	
	for i in Context do
		table.insert(List, i)
	end
	if #List == 0 then
		return Text
	end
	table.sort(List)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, `{value}={tostring(Context[value])}`)
	end
	return `{Text} | {table.concat(List1, " ")}`
end