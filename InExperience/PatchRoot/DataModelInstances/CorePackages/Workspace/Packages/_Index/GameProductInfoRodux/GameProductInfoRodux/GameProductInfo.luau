-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ResultModule = require(script:FindFirstAncestor("GameProductInfoRodux").Parent.Result)
local Module = {
	new = function()
		return {}
	end
}

function Module.mock(UniverseId)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule.universeId = UniverseId
	NewModule.isForSale = true
	NewModule.productId = 12345
	NewModule.price = 5
	NewModule.sellerId = 6789
	
	return NewModule
end

function Module.fromJsonData(p1)
	-- upvalues: ResultModule (copy), Module (copy)
	local IsNumber: boolean = type(p1.universeId) == "number" and (type(p1.isForSale) == "boolean" and (type(p1.productId) == "number" and type(p1.price) == "number")) and type(p1.sellerId) == "number"
	local IsBoolean: boolean = p1.fiatPurchaseData ~= nil and (type(p1.universeId) == "number" and type(p1.isForSale) == "boolean")
	
	if not IsNumber and not IsBoolean then
		return ResultModule.error("invalid data type")
	end
	local NewModule = Module.new()
	NewModule.universeId = tostring(p1.universeId)
	NewModule.isForSale = p1.isForSale
	NewModule.productId = p1.productId
	NewModule.price = p1.price
	NewModule.sellerId = p1.sellerId
	
	if p1.fiatPurchaseData then
		NewModule.localizedFiatPrice = p1.fiatPurchaseData.localizedFiatPrice
		NewModule.fiatBasePriceId = p1.fiatPurchaseData.basePriceId
	end
	return ResultModule.success(NewModule)
end

return Module