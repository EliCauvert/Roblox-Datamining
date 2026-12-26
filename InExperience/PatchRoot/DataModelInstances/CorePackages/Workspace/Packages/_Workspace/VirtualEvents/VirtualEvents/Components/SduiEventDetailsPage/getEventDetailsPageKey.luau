-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppPage = require(script:FindFirstAncestor("VirtualEvents").Parent.RobloxAppEnums).AppPage

return function(Text): string
	-- upvalues: AppPage (copy)
	return if Text == nil then AppPage.EventDetails .. "-Unknown" else AppPage.EventDetails .. "-" .. Text
end