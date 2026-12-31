local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local InlineScene3DViewModule = require(script.Parent.InlineScene3DView)
local _ = require(Parent.Types)
local UseInlineScene3DViewModelModule = require(script.Parent.useInlineScene3DViewModel)

return function(p1)
	-- upvalues: UseInlineScene3DViewModelModule (copy), ReactModule (copy), InlineScene3DViewModule (copy)
	local UseInlineScene3DViewModelModuleResult = UseInlineScene3DViewModelModule(p1.capture)
	
	return ReactModule.createElement(InlineScene3DViewModule, {
		holeRef = UseInlineScene3DViewModelModuleResult.holeRef,
		isBuilt = UseInlineScene3DViewModelModuleResult.isBuilt,
		thumbnail = p1.thumbnail,
		ZIndex = p1.ZIndex
	})
end