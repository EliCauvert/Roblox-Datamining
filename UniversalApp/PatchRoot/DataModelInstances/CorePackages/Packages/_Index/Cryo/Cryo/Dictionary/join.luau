-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local NoneModule = require(script.Parent.Parent.None)

return function(...)
	-- upvalues: NoneModule (copy)
	local Selected = select("#", ...)
	
	if Selected == 0 then
		return {}
	end
	if Selected == 1 then
		local Copy = table.clone(...)
		setmetatable(Copy, nil)
		
		return Copy
	end
	local Copy = table.clone(select(1, ...))
	setmetatable(Copy, nil)
	
	for i = 2, Selected do
		for i1, Value in pairs((select(i, ...))) do
			if Value == NoneModule then
				Copy[i1] = nil
			else
				Copy[i1] = Value
			end
		end
	end
	return Copy
end