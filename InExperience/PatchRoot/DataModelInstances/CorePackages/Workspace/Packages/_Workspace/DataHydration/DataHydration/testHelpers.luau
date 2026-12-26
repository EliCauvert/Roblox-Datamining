-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local DataStatus = require(script:FindFirstAncestor("DataHydration").DataHydrationTypes).DataStatus

return {
	jsonOk = function(Input)
		-- upvalues: HttpService (copy)
		return {
			statusCode = 200,
			responseBody = HttpService:JSONEncode(Input)
		}
	end,
	awaitReady = function(p1, p2)
		-- upvalues: DataStatus (copy)
		local NewClockTime = os.clock() + (p2 or 3)
		while p1.status(false) == DataStatus.NotReady and not (NewClockTime < os.clock()) do
			task.wait()
		end
	end
}