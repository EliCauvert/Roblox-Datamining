-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local PromiseModule = require(Parent.Promise)
local ProductTypeEnum = require(Parent.types).ProductTypeEnum
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(Parent.Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local Map = { [ProductTypeEnum.VIPServer] = true }

return function(p1, p2, p3, p4)
	-- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (copy), PromiseModule (copy), Map (copy), Players (copy), PurchaseErrorModule (copy)
	if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow and p4 then
		return PromiseModule.resolve(false)
	elseif Map[p3] then
		return PromiseModule.resolve(false)
	else
		return p1.getPlayerOwns(Players.LocalPlayer, p2, p3):catch(function(_)
			-- upvalues: PromiseModule (upval), PurchaseErrorModule (upval)
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end)
	end
end