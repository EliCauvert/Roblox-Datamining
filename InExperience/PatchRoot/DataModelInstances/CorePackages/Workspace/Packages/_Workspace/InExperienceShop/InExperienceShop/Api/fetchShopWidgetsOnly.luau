-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local _ = require(InExperienceShop.Parent.Promise)
local _ = require(InExperienceShop.Types)
local FetchShopItemIdsModule = require(script.Parent.fetchShopItemIds)
local BuildShopDataFromWidgetsModule = require(script.Parent.buildShopDataFromWidgets)

return function()
	-- upvalues: HttpService (copy), FetchShopItemIdsModule (copy), BuildShopDataFromWidgetsModule (copy)
	return FetchShopItemIdsModule((HttpService:GenerateGUID(false))):andThen(function(Result)
		-- upvalues: BuildShopDataFromWidgetsModule (upval)
		return BuildShopDataFromWidgetsModule(Result, nil)
	end)
end