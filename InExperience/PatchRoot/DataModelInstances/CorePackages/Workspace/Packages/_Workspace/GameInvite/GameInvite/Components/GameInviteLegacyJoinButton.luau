-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local LocalizationHelper = require(Parent.NotificationsCommon).LocalizationHelper
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local IsInOtherServerOfThisExperienceModule = require(GameInvite.utils.isInOtherServerOfThisExperience)
local Button = UIBloxModule.App.Button.Button
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local StandardButtonSize = UIBloxModule.App.Button.Enum.StandardButtonSize
local GetLocalizedStringsFunction = LocalizationHelper.getLocalizedStrings
local Flags = { skipFetch = true }
local Config = { join = "Feature.Profile.Action.JoinGame" }

return function(p1)
	-- upvalues: UseGetPresenceByUserIdFunction (copy), Flags (copy), GetLocalizedStringsFunction (copy), Config (copy), IsInOtherServerOfThisExperienceModule (copy), ReactModule (copy), Button (copy), ButtonType (copy), StandardButtonSize (copy)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1.userId, Flags)
	local LocalizedStrings = GetLocalizedStringsFunction(Config)
	
	if IsInOtherServerOfThisExperienceModule(UseGetPresenceByUserIdResult, p1.universeId, p1.jobId) then
		return ReactModule.createElement(Button, {
			isDisabled = false,
			isLoading = false,
			fitContent = true,
			buttonType = ButtonType.Secondary,
			onActivated = function()
				-- upvalues: p1 (copy)
				p1.onJoin(p1.userId)
			end,
			standardSize = StandardButtonSize.XSmall,
			text = LocalizedStrings.join,
			layoutOrder = p1.layoutOrder
		})
	else
		return nil
	end
end