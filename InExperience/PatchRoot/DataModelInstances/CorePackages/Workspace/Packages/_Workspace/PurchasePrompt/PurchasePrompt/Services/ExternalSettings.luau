-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local IsTenFootInterfaceFunction = require(Parent.Parent.AppCommonLib).isTenFootInterface
local GetFFlagDisableRobuxUpsellModule = require(Parent.Flags.GetFFlagDisableRobuxUpsell)

return {
	new = function()
		-- upvalues: UserInputService (copy), RunService (copy), IsTenFootInterfaceFunction (copy), GetFFlagDisableRobuxUpsellModule (copy)
		local T = {}
		setmetatable(T, {
			__tostring = function(): string
				return "Service(ExternalSettings)"
			end
		})
		
		function T.getPlatform()
			-- upvalues: UserInputService (upval)
			return UserInputService:GetPlatform()
		end
		
		function T.isStudio()
			-- upvalues: RunService (upval)
			return RunService:IsStudio()
		end
		
		function T.isThirdPartyPurchaseAllowed(): boolean
			local IsThirdPartyPurchaseAllowed = true
			pcall(function()
				-- upvalues: IsThirdPartyPurchaseAllowed (ref)
				IsThirdPartyPurchaseAllowed = game:GetService("PermissionsService"):GetIsThirdPartyPurchaseAllowed()
			end)
			
			return IsThirdPartyPurchaseAllowed
		end
		
		function T.getLuaUseThirdPartyPermissions(): boolean
			return true
		end
		
		function T.getFlagBypassThirdPartySettingForRobloxPurchase(): boolean
			return true
		end
		
		function T.getFlagRestrictSales2()
			return settings():GetFFlag("RestrictSales2")
		end
		
		function T.getFlagOrder66()
			return settings():GetFFlag("Order66")
		end
		
		function T.isTenFootInterface()
			-- upvalues: IsTenFootInterfaceFunction (upval)
			return IsTenFootInterfaceFunction()
		end
		
		function T.getFFlagDisableRobuxUpsell()
			-- upvalues: GetFFlagDisableRobuxUpsellModule (upval)
			return GetFFlagDisableRobuxUpsellModule()
		end
		
		return T
	end
}