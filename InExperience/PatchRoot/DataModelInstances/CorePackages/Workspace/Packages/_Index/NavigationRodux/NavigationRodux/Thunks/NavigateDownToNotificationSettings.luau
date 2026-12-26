-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ArgCheckModule = require(Parent.ArgCheck)
local NavigateDownModule = require(NavigationRodux.Thunks.NavigateDown)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UrlBuilderModule = require(Parent.UrlBuilder)
local AppPage = RobloxAppEnumsModule.AppPage
local UrlBuilder = UrlBuilderModule.UrlBuilder

return function(OnClose)
	-- upvalues: ArgCheckModule (copy), NavigateDownModule (copy), AppPage (copy), UrlBuilder (copy)
	ArgCheckModule.isTypeOrNil(OnClose, "function", "onClose")
	
	return NavigateDownModule({
		name = AppPage.SettingsSubPage,
		detail = UrlBuilder.static.settings.notifications(),
		extraProps = {
			titleKey = "Feature.AccountSettings.Heading.Tab.Notifications",
			onClose = OnClose
		}
	})
end