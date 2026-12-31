local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local BodyShapePageViewModule = require(script.Parent.BodyShapePageView)
local UseBodyShapePageViewModelModule = require(script.Parent.useBodyShapePageViewModel)

return function()
	-- upvalues: UseBodyShapePageViewModelModule (copy), ReactModule (copy), BodyShapePageViewModule (copy)
	return ReactModule.createElement(BodyShapePageViewModule, (UseBodyShapePageViewModelModule()))
end