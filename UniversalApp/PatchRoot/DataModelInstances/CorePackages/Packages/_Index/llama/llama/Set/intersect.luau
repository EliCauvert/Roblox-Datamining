-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(...)
	local T = {}
	local Selected = select("#", ...)
	local Flag = nil
	
	for i1, _ in pairs((select(1, ...))) do
		Flag = true
		
		for i = 2, Selected do
			if select(i, ...)[i1] ~= nil then
				continue
			end
			Flag = false
			break
		end
		if Flag then
			T[i1] = true
		end
	end
	return T
end