-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RefreshOwnMomentsAfterPublishModule = require(script.Parent.refreshOwnMomentsAfterPublish)

return function(p1, p2, p3)
	-- upvalues: RefreshOwnMomentsAfterPublishModule (copy)
	local RefreshOwnMomentsAfterPublishModuleResult = RefreshOwnMomentsAfterPublishModule(p1, p3)
	
	if RefreshOwnMomentsAfterPublishModuleResult == nil then
		p2.setSuccess(p1)
	else
		p2.setSuccess(RefreshOwnMomentsAfterPublishModuleResult)
	end
end