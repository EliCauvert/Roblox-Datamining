-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay

return function(UniverseId, GameName, Price, ProductId, SellerId, PageFilter)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	return function(p1)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), UniverseId (copy), GameName (copy), Price (copy), ProductId (copy), SellerId (copy), PageFilter (copy)
		p1:dispatch(SetCentralOverlayFunction(CentralOverlayType.PurchaseGame, {
			universeId = UniverseId,
			gameName = GameName,
			price = Price,
			productId = ProductId,
			sellerId = SellerId,
			pageFilter = PageFilter
		}))
	end
end