-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local Module = {
	getHeaderText = function()
		-- upvalues: GetFFlagIsSquadEnabledFunction (copy)
		return {
			shouldLocalize = true,
			raw = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Label.Details" else "Feature.Chat.Label.ChatDetails"
		}
	end,
	getIsRooted = function(Navigation)
		return Navigation and Navigation.getParam and Navigation.getParam("isRooted", false) or false
	end
}

function Module.getNavigationOptions(p1, p2)
	-- upvalues: Module (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy), CryoModule (copy)
	return CryoModule.Dictionary.join({
		backButtonEnabled = true,
		headerText = Module.getHeaderText(),
		backButtonTestId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatDetailsTopBarActionButton("back") else nil,
		isRoot = Module.getIsRooted(p1 and p1.navigation)
	}, p2 or {})
end

function Module.getTopBarConfig(p1)
	-- upvalues: Module (copy)
	return {
		backButtonEnabled = true,
		headerText = Module.getHeaderText(),
		isRoot = Module.getIsRooted(p1)
	}
end

return Module