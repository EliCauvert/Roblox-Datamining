-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local GetFFlagUseCommunitiesTranslationFunction = require(Parent.SharedFlags).GetFFlagUseCommunitiesTranslation
local NavigateDownModule = require(NavigationRodux.Thunks.NavigateDown)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UrlBuilderModule = require(Parent.UrlBuilder)
local TModule = require(Parent.t)
local AppPage = RobloxAppEnumsModule.AppPage
local UrlBuilder = UrlBuilderModule.UrlBuilder

return function(OnClose)
	-- upvalues: TModule (copy), NavigateDownModule (copy), AppPage (copy), UrlBuilder (copy), GetFFlagUseCommunitiesTranslationFunction (copy)
	assert(TModule.callback(OnClose) or TModule.none(OnClose), "")
	
	return NavigateDownModule({
		name = AppPage.GenericWebPage,
		detail = UrlBuilder.static.groups(),
		extraProps = {
			titleKey = if GetFFlagUseCommunitiesTranslationFunction() then "CommonUI.Features.Label.Groups" else "CommonUI.Features.Label.sGroups",
			onClose = OnClose
		}
	})
end