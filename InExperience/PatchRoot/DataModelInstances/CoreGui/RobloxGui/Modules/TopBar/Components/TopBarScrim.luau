-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local SignalsModule = require(CorePackages.Packages.Signals)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local CoreScriptsRoactCommonModule = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local CoreGuiCommonModule = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local ExpChatModule = require(CorePackages.Workspace.Packages.ExpChat)
local GamepadConnectorModule = require(script.Parent.GamepadConnector)
local Scrim = CoreScriptsRoactCommonModule.Scrim
local FFlagEnableUISelector = CoreGuiCommonModule.Flags.FFlagEnableUISelector
local GetUiSelectorSignalStore = if FFlagEnableUISelector then CoreGuiCommonModule.Stores.GetUiSelectorSignalStore else nil

local function createComputedScrimVisible()
	-- upvalues: SignalsModule (copy), GamepadConnectorModule (copy), ExpChatModule (copy), FFlagEnableUISelector (copy), GetUiSelectorSignalStore (copy)
	return SignalsModule.createComputed(function(p1)
		-- upvalues: GamepadConnectorModule (upval), ExpChatModule (upval), FFlagEnableUISelector (upval), GetUiSelectorSignalStore (upval)
		local PBarFocused = GamepadConnectorModule:topBarFocused(p1)
		local ChatInputBarFocused = ExpChatModule.Stores.GetFocusNavigationStore(p1).getChatInputBarFocused(p1)
		local Visibility = FFlagEnableUISelector and GetUiSelectorSignalStore(p1).getVisibility(p1)
		
		return PBarFocused or (ChatInputBarFocused or Visibility)
	end)
end

return ReactModule.memo(function()
	-- upvalues: SignalsReactModule (copy), createComputedScrimVisible (copy), ReactModule (copy), Scrim (copy)
	return ReactModule.createElement(Scrim, {
		Visible = SignalsReactModule.useSignalBinding(createComputedScrimVisible())
	})
end)