local Parent = script:FindFirstAncestor("CollectionViews").Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local LayoutValueSetModule = require(Parent.AppComposition.LayoutValueSet)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ResolveCollectionLayoutStoreModule = require(Parent.CollectionLayout.resolveCollectionLayoutStore)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)

return {
	containerWidth = function(p1, p2, p3)
		-- upvalues: ResolveCollectionLayoutStoreModule (copy)
		if p2 == nil and p1 then
			local ContentWidthResult: number = p1.contentWidth(p3)
			
			if ContentWidthResult > 0 then
				return ContentWidthResult
			end
		end
		return ResolveCollectionLayoutStoreModule(p2, p1).getContainerWidth(p3)
	end,
	itemsWidth = function(p1, p2, p3)
		-- upvalues: ResolveCollectionLayoutStoreModule (copy)
		local ContainerWidth = nil
		repeat
			if p2 == nil and p1 then
				local ContentWidthResult: number = p1.contentWidth(p3)
				
				if ContentWidthResult > 0 then
					ContainerWidth = ContentWidthResult
					break
				end
			end
			ContainerWidth = ResolveCollectionLayoutStoreModule(p2, p1).getContainerWidth(p3)
		until true
		return if p2 == nil and p1 and p1.contentWidth(p3) > 0 then ContainerWidth + p1.canvasPadding(p3) else ContainerWidth
	end,
	itemsPerRow = function(p1, p2, p3, p4, p5)
		-- upvalues: GetRuntimeHostFunction (copy), ResolveItemsPerRowModule (copy), LayoutValueSetModule (copy), ResolveCollectionLayoutStoreModule (copy), CollectionItemSizeModule (copy)
		if p3 then
			return p3
		end
		local PlatformScale = GetRuntimeHostFunction().getDisplayStore().getPlatformScale(p5)
		local ContainerWidth = nil
		repeat
			if p2 == nil and p1 then
				local ContentWidthResult: number = p1.contentWidth(p5)
				
				if ContentWidthResult > 0 then
					ContainerWidth = ContentWidthResult
					break
				end
			end
			ContainerWidth = ResolveCollectionLayoutStoreModule(p2, p1).getContainerWidth(p5)
		until true
		return ResolveItemsPerRowModule(LayoutValueSetModule, (if p2 == nil and p1 and p1.contentWidth(p5) > 0 then ContainerWidth + p1.canvasPadding(p5) else ContainerWidth) / PlatformScale, p4 or CollectionItemSizeModule.Small)
	end
}