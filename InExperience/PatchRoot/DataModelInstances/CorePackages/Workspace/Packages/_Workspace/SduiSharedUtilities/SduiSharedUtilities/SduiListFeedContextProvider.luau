local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local AppPageShellModule = require(Parent.AppPageShell)
local SduiFeedContextModule = require(SduiSharedUtilities.SduiFeedContext)

return function(p1)
	-- upvalues: ReactModule (copy), AppPageShellModule (copy), SduiFeedContextModule (copy)
	return ReactModule.createElement(SduiFeedContextModule.Provider, {
		value = ReactModule.useContext(AppPageShellModule.PageContext)
	}, p1.children)
end