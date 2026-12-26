-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppPage = require(script:FindFirstAncestor("AppStartup").Parent.RobloxAppEnums).AppPage

return function(p1, Callback: (any) -> ())
	-- upvalues: AppPage (copy)
	if p1 then
		Callback(AppPage.SingleSignOnContainer)
	else
		Callback(AppPage.Startup)
	end
end