local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")

return function(p1)
	-- upvalues: HeapProfilerService (copy), Players (copy)
	return if p1 then HeapProfilerService:ClientRequestDataAsync(Players.LocalPlayer) else HeapProfilerService:ServerRequestDataAsync()
end