local WholePixelsModule = require(script:FindFirstAncestor("AppComposition").Parent.LayoutCore.wholePixels)
local ActiveValueSetModule = require(script.Parent.ActiveValueSet)

return table.freeze({
	getBaseConfig = function(p1, p2)
		-- upvalues: ActiveValueSetModule (copy), WholePixelsModule (copy)
		local BaseConfig = ActiveValueSetModule.getBaseConfig(p1, p2)
		
		return {
			margin = WholePixelsModule(BaseConfig.margin),
			gutter = WholePixelsModule(BaseConfig.gutter),
			columns = BaseConfig.columns,
			carouselPeek = WholePixelsModule(BaseConfig.carouselPeek)
		}
	end
})