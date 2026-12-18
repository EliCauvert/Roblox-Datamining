local Parent = script:FindFirstAncestor("Squads").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AvatarSize = FoundationModule.Enums.AvatarSize

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), AvatarSize (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center gap-medium size-full-0 auto-y",
		testId = p1.testId
	}, {
		Avatar = ReactModule.createElement(FoundationModule.Avatar, {
			LayoutOrder = 1,
			userId = p1.userId,
			size = AvatarSize.Medium,
			testId = `{p1.testId}--avatar`
		}),
		TextColumn = ReactModule.createElement(FoundationModule.View, {
			tag = "col shrink gap-xxsmall size-full-0 auto-y",
			LayoutOrder = 2
		}, {
			PlayerName = if p1.playerName then ReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
				LayoutOrder = 1,
				Text = p1.playerName,
				testId = `{p1.testId}--player-name`
			}) else nil,
			PlayingRow = ReactModule.createElement(FoundationModule.View, {
				tag = "row align-y-center gap-xsmall size-full-0 auto-y",
				LayoutOrder = 2
			}, {
				IsPlaying = ReactModule.createElement(FoundationModule.Text, {
					tag = "auto-xy text-body-medium text-no-wrap content-default",
					LayoutOrder = 1,
					Text = p1.isPlayingText
				}),
				ExperienceName = ReactModule.createElement(FoundationModule.Text, {
					tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
					LayoutOrder = 2,
					Text = p1.experienceName,
					testId = `{p1.testId}--experience-name`
				})
			})
		})
	})
end