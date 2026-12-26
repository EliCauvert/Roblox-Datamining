-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(script.Parent.useFriendsAllowedToggleViewModel)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local Toggle = FoundationModule.Toggle
local IconSize = FoundationModule.Enums.IconSize

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), View (copy), Icon (copy), IconSize (copy), Text (copy), Toggle (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.PrivateServers.Label.LetAllFriendsJoin",
		description = "Feature.PrivateServers.Description.AnyFriendCanJoin",
		somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong"
	})
	local OnHeightChangedFunction = p1.onHeightChanged
	
	return ReactModule.createElement(View, {
		tag = "row size-full-0 auto-y padding-x-xxlarge",
		LayoutOrder = p1.layoutOrder,
		onAbsoluteSizeChanged = ReactModule.useCallback(function(Frame)
			-- upvalues: OnHeightChangedFunction (copy)
			OnHeightChangedFunction(Frame.AbsoluteSize.Y)
		end, { OnHeightChangedFunction })
	}, {
		Card = ReactModule.createElement(View, {
			tag = "row align-y-center gap-large size-full-0 auto-y padding-large radius-medium bg-surface-300"
		}, {
			Icon = ReactModule.createElement(Icon, {
				name = "two-people",
				LayoutOrder = 1,
				size = IconSize.Large
			}),
			Text = ReactModule.createElement(View, { tag = "col fill gap-xxsmall auto-y", LayoutOrder = 2 }, {
				Title = ReactModule.createElement(Text, {
					tag = "auto-xy text-title-medium content-emphasis",
					LayoutOrder = 1,
					Text = UseLocalizationResult.title
				}),
				Description = ReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					LayoutOrder = 2,
					Text = UseLocalizationResult.description
				}),
				Error = if p1.hasSaveFailed then ReactModule.createElement(Text, {
					testId = "--game-invite-text-friends-allowed-error",
					tag = "auto-xy text-body-medium content-system-alert",
					LayoutOrder = 3,
					Text = UseLocalizationResult.somethingWentWrong
				}) else nil
			}),
			Toggle = ReactModule.createElement(Toggle, {
				testId = "--game-invite-toggle-friends-allowed",
				label = "",
				LayoutOrder = 3,
				isChecked = p1.isChecked,
				isDisabled = p1.isDisabled,
				onActivated = p1.onActivated
			})
		})
	})
end