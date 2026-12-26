-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local DetailsPageTemplateModule = require(script.Parent.DetailsPageTemplate)
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local ReactModule = require(Parent.React)
local Map = {
	[DeviceType.Console] = require(script.Parent.DetailsPageTenfootTemplate),
	[DeviceType.Phone] = DetailsPageTemplateModule,
	[DeviceType.Desktop] = DetailsPageTemplateModule,
	[DeviceType.Unknown] = DetailsPageTemplateModule,
	[DeviceType.Tablet] = DetailsPageTemplateModule,
	[DeviceType.VR] = DetailsPageTemplateModule
}

return function(p1)
	-- upvalues: Map (copy), DetailsPageTemplateModule (copy), ReactModule (copy)
	return ReactModule.createElement(Map[p1.deviceType] or DetailsPageTemplateModule, p1.detailsPageProps)
end