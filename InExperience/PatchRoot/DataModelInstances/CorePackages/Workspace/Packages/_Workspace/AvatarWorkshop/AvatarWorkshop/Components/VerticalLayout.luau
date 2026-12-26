-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return (ReactModule.createElement(FoundationModule.View, { tag = "col size-full-full" }, {
		Header = ReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y", LayoutOrder = 1 }, { HeaderSlot = p1.headerSlot }),
		Content = ReactModule.createElement(FoundationModule.View, { tag = "col fill size-full-0", LayoutOrder = 2 }, {
			TopItemContainer = ReactModule.createElement(FoundationModule.View, { Size = UDim2.fromScale(1, 0.4) }, { TopItem = p1.topItemSlot }),
			Divider = ReactModule.createElement(FoundationModule.Divider, { ZIndex = 2, Position = UDim2.fromScale(0, 0.4) }),
			BottomItemContainer = ReactModule.createElement(FoundationModule.View, {
				tag = "position-bottom-left anchor-bottom-left",
				Size = UDim2.fromScale(1, 0.6)
			}, { BottomItem = p1.bottomItemSlot })
		}),
		Footer = if p1.footerSlot then ReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y", LayoutOrder = 3 }, { FooterSlot = p1.footerSlot }) else nil
	}))
end