-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local UiModeStyleProvider = require(CorePackages.Workspace.Packages.Style).UiModeStyleProvider
local Parent = script.Parent
local Connection = Parent.Components.Connection
local PlayerListAppModule = require(Parent.Components.Presentation.PlayerListApp)
local PlayerListAppModule1 = require(Parent.Components.PresentationMobile.PlayerListApp)
local Provider = require(Connection.LayoutValues).Provider
local CreateLayoutValuesModule = require(Parent.CreateLayoutValues)
local SetPlayerListVisibilityModule = require(Parent.Actions.SetPlayerListVisibility)
local PlayerListInitialVisibleStateModule = require(Parent.PlayerListInitialVisibleState)
local FFlagPlayerListTwoTabsOnLegacy = PlayerListModule.Flags.FFlagPlayerListTwoTabsOnLegacy
local FFlagPlayerListKeepModalHiddenOnRemountModule = require(Parent.Flags.FFlagPlayerListKeepModalHiddenOnRemount)
local PlatformLeaderboardContainer = PlayerListModule.Container.PlatformLeaderboardContainer
local PlayerListSwitcher = RoactModule.PureComponent:extend("PlayerListSwitcher")

function PlayerListSwitcher.didMount(p1)
	-- upvalues: FFlagPlayerListKeepModalHiddenOnRemountModule (copy), PlayerListInitialVisibleStateModule (copy)
	if FFlagPlayerListKeepModalHiddenOnRemountModule and p1.props.isSmallTouchDevice then
		p1.props.setPlayerListVisible(false)
	else
		p1.props.setPlayerListVisible(PlayerListInitialVisibleStateModule())
	end
end

function PlayerListSwitcher.wrapWithUiModeStyleProvider(p1, p2)
	-- upvalues: RoactModule (copy), UiModeStyleProvider (copy)
	return {
		ThemeProvider = RoactModule.createElement(UiModeStyleProvider, {
			style = {
				themeName = p1.props.appStyleForUiModeStyleProvider.themeName,
				fontName = p1.props.appStyleForUiModeStyleProvider.fontName
			}
		}, p2)
	}
end

function PlayerListSwitcher.render(p1)
	-- upvalues: RoactModule (copy), Provider (copy), CreateLayoutValuesModule (copy), PlayerListAppModule1 (copy), PlayerListAppModule (copy), FFlagPlayerListTwoTabsOnLegacy (copy), PlatformLeaderboardContainer (copy)
	local Element = RoactModule.createElement(Provider, { layoutValues = CreateLayoutValuesModule(false) }, p1:wrapWithUiModeStyleProvider({
		PlayerListApp = p1.props.isSmallTouchDevice and RoactModule.createElement(PlayerListAppModule1, {
			setLayerCollectorEnabled = p1.props.setLayerCollectorEnabled
		}) or RoactModule.createElement(PlayerListAppModule, {
			setLayerCollectorEnabled = p1.props.setLayerCollectorEnabled
		})
	}))
	
	if FFlagPlayerListTwoTabsOnLegacy then
		return RoactModule.createElement(PlatformLeaderboardContainer, {}, Element)
	else
		return Element
	end
end

function PlayerListSwitcher.didUpdate(p1)
	p1.props.setPlayerListVisible(not p1.props.isSmallTouchDevice)
end

return RoactRoduxModule.connect(function(p1)
	return {
		isSmallTouchDevice = p1.displayOptions.isSmallTouchDevice
	}
end, function(Callback)
	-- upvalues: SetPlayerListVisibilityModule (copy)
	return {
		setPlayerListVisible = function(p1)
			-- upvalues: Callback (copy), SetPlayerListVisibilityModule (upval)
			return Callback(SetPlayerListVisibilityModule(p1))
		end
	}
end)(PlayerListSwitcher)