-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local RoduxModule = require(SocialContextToasts.Parent.Rodux)
local _ = require(SocialContextToasts.ToastRoot)

return RoduxModule.makeActionCreator(script.Name, function(ToastContent)
	return { toastContent = ToastContent }
end)