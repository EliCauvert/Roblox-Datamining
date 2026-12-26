-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MrRouterHeaders = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.Http).MrRouterHeaders

return function(Accept, p1)
	-- upvalues: MrRouterHeaders (copy)
	local Data = { Accept = Accept }
	
	if p1 ~= nil then
		Data["Content-Type"] = p1
	end
	return MrRouterHeaders.injectMrRouterHeaders(Data)
end