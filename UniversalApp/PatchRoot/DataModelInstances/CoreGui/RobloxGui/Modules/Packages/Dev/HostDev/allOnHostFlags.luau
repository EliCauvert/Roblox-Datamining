local _ = script:FindFirstAncestor("HostDev").Parent.Parent
local t = {}

for _, value in require(script.Parent.hostConstants) do
	t[value] = true
end
return function(Tbl)
	-- upvalues: t (copy)
	local Copy = table.clone(Tbl)
	
	for i, value in Copy do
		if type(value) == "boolean" and not t[i] then
			Copy[i] = true
		end
	end
	return Copy
end