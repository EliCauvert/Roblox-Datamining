local Parent = script:FindFirstAncestor("AppSdui").Parent
local SduiTypeRegistrationsModule = require(Parent.AppSdui.Generated.SduiTypeRegistrations)
local SduiComponentRegistrationsModule = require(Parent.AppSdui.Generated.SduiComponentRegistrations)
local SduiComponentViewsModule = require(Parent.AppSdui.Generated.View.React.SduiComponentViews)

return function()
	-- upvalues: SduiTypeRegistrationsModule (copy), SduiComponentRegistrationsModule (copy), SduiComponentViewsModule (copy)
	SduiTypeRegistrationsModule()
	SduiComponentRegistrationsModule()
	SduiComponentViewsModule()
end