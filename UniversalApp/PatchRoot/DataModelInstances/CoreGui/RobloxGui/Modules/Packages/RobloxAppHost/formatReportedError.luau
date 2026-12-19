local _ = script:FindFirstAncestor("RobloxAppHost").Parent
local list = { "page", "componentType", "name", "message" }

return function(p1, p2): string
	-- upvalues: list (copy)
	local Text = tostring(p1)
	
	if p2 == nil then
		return Text
	end
	for _, value in list do
		local v1 = p2[value]
		
		if v1 ~= nil then
			Text ..= ` | {value}={tostring(v1)}`
		end
	end
	local Stack = p2.stack
	
	if Stack ~= nil then
		Text ..= `\n{tostring(Stack)}`
	end
	return Text
end