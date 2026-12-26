-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local MusicNote = BuilderIconsModule.Icon.MusicNote
local UseMusicInfoModule = require(MomentsCreationFlow.Hooks.useMusicInfo)

return function(p1)
	-- upvalues: UseMusicInfoModule (copy), ReactModule (copy), View (copy), Icon (copy), MusicNote (copy), FoundationModule (copy), Text (copy)
	local UseMusicInfoModuleResult = UseMusicInfoModule(p1.musicAssetId)
	
	return ReactModule.createElement(View, {
		tag = "align-x-center align-y-center auto-x bg-over-media-0 gap-medium padding-x-medium padding-y-xsmall radius-circle row size-0-800",
		LayoutOrder = 1,
		onActivated = p1.onActivated
	}, {
		Icon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = MusicNote,
			size = FoundationModule.Enums.IconSize.Small
		}),
		MusicTitle = ReactModule.createElement(Text, {
			tag = "auto-xy content-action-standard text-align-x-left text-align-y-center text-caption-medium text-truncate-split",
			LayoutOrder = 2,
			sizeConstraint = { MaxSize = Vector2.new(100, math.huge) },
			Text = UseMusicInfoModuleResult.Title
		})
	})
end