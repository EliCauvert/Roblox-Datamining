-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local SurfaceModule = require(OnPlatformSurveys.Enums.Surface)
local SurveyModalModule = require(OnPlatformSurveys.Components.SurveyModal)

return ReactModule.memo(function(p1)
	-- upvalues: SurfaceModule (copy), ReactModule (copy), SurveyModalModule (copy), View (copy)
	if p1.surface == SurfaceModule.Modal then
		return ReactModule.createElement(SurveyModalModule, {
			isOpen = p1.isOpen,
			onClose = p1.onClose,
			title = p1.title,
			footer = p1.footer,
			children = p1.children
		})
	else
		return ReactModule.createElement(View, { tag = "size-full-0 auto-y" }, p1.children)
	end
end)