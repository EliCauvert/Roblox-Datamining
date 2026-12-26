-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NetworkRequests = script.networkRequests
local CreateGetCurrentlyWearingModule = require(NetworkRequests.createGetCurrentlyWearing)
local CreateGetItemDetailsModule = require(NetworkRequests.createGetItemDetails)

return {
	config = function(p1)
		-- upvalues: CreateGetCurrentlyWearingModule (copy), CreateGetItemDetailsModule (copy)
		return {
			GetCurrentlyWearing = CreateGetCurrentlyWearingModule(p1),
			GetItemDetails = CreateGetItemDetailsModule(p1)
		}
	end
}