-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local _ = require(InExperienceShop.Parent.Promise)
local MockShopDataModule = require(InExperienceShop.Mocks.MockShopData)
local _ = require(InExperienceShop.Types)

return function()
	-- upvalues: MockShopDataModule (copy)
	return MockShopDataModule.getShopData()
end