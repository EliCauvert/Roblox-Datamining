local Groups = script:FindFirstAncestor("Groups")
local ReactModule = require(Groups.Parent.React)
local GroupPageFrameContextModule = require(Groups.Contexts.GroupPageFrameContext)
local GroupPageFrameViewModule = require(script.Parent.GroupPageFrameView)
local UseGroupPageFrameViewModelModule = require(script.Parent.useGroupPageFrameViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseGroupPageFrameViewModelModule (copy), ReactModule (copy), GroupPageFrameContextModule (copy), GroupPageFrameViewModule (copy)
	local UseGroupPageFrameViewModelModuleResult = UseGroupPageFrameViewModelModule(p1)
	
	return ReactModule.createElement(GroupPageFrameContextModule.Provider, {
		value = UseGroupPageFrameViewModelModuleResult.frameContext
	}, {
		Frame = ReactModule.createElement(GroupPageFrameViewModule, UseGroupPageFrameViewModelModuleResult.view)
	})
end)