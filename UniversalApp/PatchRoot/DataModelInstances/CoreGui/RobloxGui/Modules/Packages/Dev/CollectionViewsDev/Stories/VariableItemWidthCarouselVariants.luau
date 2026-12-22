local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local OverflowMenuSampleModule = require(Parent.Dev.OverflowMenuDev.OverflowMenuSample)
local SectionHeaderSampleModule = require(Parent.Dev.SectionHeaderDev.SectionHeaderSample)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return {
	WithHeaderMenu = function(p1)
		-- upvalues: OverflowMenuSampleModule (copy), ConstantGetterModule (copy), SectionHeaderSampleModule (copy)
		local OverflowMenuSampleModuleResult = OverflowMenuSampleModule()
		OverflowMenuSampleModuleResult.isOpen = ConstantGetterModule(false)
		OverflowMenuSampleModuleResult.buttonTag = ConstantGetterModule("auto-xy")
		OverflowMenuSampleModuleResult.anchorPoint = ConstantGetterModule((Vector2.new(0, 0.5)))
		OverflowMenuSampleModuleResult.menuItems = ConstantGetterModule({
			{
				id = "fixture",
				text = "Fixture menu item",
				onActivated = function() end
			}
		})
		p1.header = ConstantGetterModule(SectionHeaderSampleModule())
		p1.headerMenu = ConstantGetterModule(OverflowMenuSampleModuleResult)
	end
}