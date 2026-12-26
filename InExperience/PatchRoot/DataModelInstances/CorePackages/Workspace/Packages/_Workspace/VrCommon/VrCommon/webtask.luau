-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local v1 = script
local WebTaskPageModule = require(v1.WebTaskPage)
local IsAvailableModule = require(v1.isAvailable)
local OpenWebTaskModule = require(v1.openWebTask)

return {
	Page = { AccountInfo = WebTaskPageModule.AccountInfo },
	isAvailable = IsAvailableModule,
	openWebTask = function(p1, p2)
		-- upvalues: OpenWebTaskModule (copy)
		return OpenWebTaskModule(p1, p2)
	end
}