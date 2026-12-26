-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local ReactModule = require(AvatarExperienceCatalog.Parent.React)
local CheckoutPageModule = require(AvatarExperienceCatalog.Components.Checkout.CheckoutPage)
local UseCheckoutPageViewModelModule = require(AvatarExperienceCatalog.Components.Checkout.useCheckoutPageViewModel)

return function(p1)
	-- upvalues: UseCheckoutPageViewModelModule (copy), ReactModule (copy), CheckoutPageModule (copy)
	return ReactModule.createElement(CheckoutPageModule, (UseCheckoutPageViewModelModule(p1)))
end