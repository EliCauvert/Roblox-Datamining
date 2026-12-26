-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius

return function(Frame)
	-- upvalues: ReactModule (copy), View (copy), Skeleton (copy), Radius (copy)
	if Frame.isLoading then
		return ReactModule.createElement(View, {
			tag = "size-full-0 auto-y padding-xxsmall",
			LayoutOrder = Frame.LayoutOrder or 2
		}, {
			LoadingSkeleton = ReactModule.createElement(Skeleton, {
				Name = "CartPricingLoadingSkeleton",
				Size = UDim2.new(1, 0, 0, 44),
				radius = Radius.Circle
			})
		})
	else
		return nil
	end
end