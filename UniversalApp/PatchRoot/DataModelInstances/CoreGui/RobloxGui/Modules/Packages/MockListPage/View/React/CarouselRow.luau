local Parent = script:FindFirstAncestor("MockListPage").Parent
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RenderCarouselCellModule = require(script.Parent.renderCarouselCell)
local RowFrameModule = require(script.Parent.RowFrame)

return TypedReactModule.memo(function(p1)
	-- upvalues: CollectionCarouselModule (copy), TypedReactModule (copy), RowFrameModule (copy), RenderCarouselCellModule (copy)
	local Item = p1.item
	
	if Item.kind == "carousel" then
		local View = Item.view
		
		return TypedReactModule.createElement(RowFrameModule, {
			impressions = View.impressions,
			testId = `MockListPageRow_{p1.item.key}`,
			children = TypedReactModule.createElement(CollectionCarouselModule.react(), {
				viewModel = View.carousel,
				renderItem = RenderCarouselCellModule
			})
		})
	else
		return nil
	end
end)