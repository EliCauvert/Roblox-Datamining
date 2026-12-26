-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UseSelectorFunction = require(script:FindFirstAncestor("AppChat").Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(p1)
	-- upvalues: UseSelectorFunction (copy)
	local UseSelectorResult = UseSelectorFunction(function(p2): number
		return (tonumber(p2.LocalUserId))
	end)
	local Numbers = {}
	
	for _, Value in p1 and p1.participants or {} do
		local Number: number? = tonumber(Value)
		
		if Number and Number ~= UseSelectorResult then
			table.insert(Numbers, Number)
		end
	end
	return Numbers
end