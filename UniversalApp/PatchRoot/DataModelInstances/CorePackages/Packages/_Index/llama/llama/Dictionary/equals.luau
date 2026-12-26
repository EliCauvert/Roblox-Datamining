-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local EqualObjectsModule = require(script.Parent.Parent.equalObjects)

return function(...): boolean
	-- upvalues: EqualObjectsModule (copy)
	if EqualObjectsModule(...) then
		return true
	end
	local Selected = select("#", ...)
	
	for i = 1, Selected do
		local Selected1 = select(i, ...)
		
		for i1 = 1, Selected do
			if i1 ~= i then
				local Selected2 = select(i1, ...)
				
				for i2, Value in pairs(Selected1) do
					if Value ~= Selected2[i2] then
						return false
					end
				end
			end
		end
	end
	return true
end