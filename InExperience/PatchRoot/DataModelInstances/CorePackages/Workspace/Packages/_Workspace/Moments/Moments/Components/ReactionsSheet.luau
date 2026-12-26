-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local FFlagMomentsUseSharedReactionsModule = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local LocalizationService = game:GetService("LocalizationService")
local LocalizationModule = require(Parent.Localization)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local AbbreviateCountFunction = LocalizationModule.abbreviateCount
local ReactionModule = if FFlagMomentsUseSharedReactionsModule then require(Parent.Reactions.Reaction) else MomentsCommonModule.Components.Reaction
local ReactionSize = MomentsCommonModule.Enums.ReactionSize
local UseConfigurationModule = require(Moments.Hooks.useConfiguration)
local Config = { title = "Feature.Moments.Label.Reactions" }

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), UseConfigurationModule (copy), ReactModule (copy), View (copy), ReactionModule (copy), ReactionSize (copy), Text (copy), AbbreviateCountFunction (copy), LocalizationService (copy), Sheet (copy), FoundationModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local AndroidTvEnabled = UseConfigurationModule("android_tv_enabled", false)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), View (upval), ReactionModule (upval), ReactionSize (upval), Text (upval), AbbreviateCountFunction (upval), LocalizationService (upval)
		local Elements = {}
		
		for LayoutOrder, ReactionCount in ipairs(p1.reactionCounts) do
			if ReactionCount.count <= 0 then continue end
			Elements[ReactionCount.reaction] = ReactModule.createElement(View, {
				tag = "row align-y-center gap-xsmall auto-xy padding-xsmall",
				LayoutOrder = LayoutOrder
			}, {
				Icon = ReactModule.createElement(ReactionModule, {
					layoutOrder = 1,
					reactionType = ReactionCount.reaction,
					size = ReactionSize.XSmall
				}),
				Count = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "auto-xy text-body-medium content-emphasis",
					Text = AbbreviateCountFunction(ReactionCount.count, LocalizationService.RobloxLocaleId)
				})
			})
		end
		return Elements
	end, { p1.reactionCounts })
	
	return ReactModule.createElement(Sheet.Root, {
		isOpen = true,
		preferCenterSheet = true,
		onClose = p1.onClose,
		size = FoundationModule.Enums.DialogSize.Large
	}, {
		Header = ReactModule.createElement(Sheet.Header, nil, {
			Title = ReactModule.createElement(Text, {
				tag = "auto-xy text-heading-small content-emphasis",
				Text = UseLocalizationResult.title
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, if AndroidTvEnabled then { Selectable = false } else nil, {
			ReactionsContainer = ReactModule.createElement(View, {
				tag = "row wrap align-y-center gap-small size-full-0 auto-y padding-bottom-large"
			}, UseMemoResult)
		})
	})
end