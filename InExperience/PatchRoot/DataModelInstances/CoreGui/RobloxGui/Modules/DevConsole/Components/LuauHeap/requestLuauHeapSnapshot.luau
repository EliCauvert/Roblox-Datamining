-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")

return function(p1)
	-- upvalues: HeapProfilerService (copy), Players (copy)
	if p1 then
		return HeapProfilerService:ClientRequestDataAsync(Players.LocalPlayer)
	else
		return HeapProfilerService:ServerRequestDataAsync()
	end
end