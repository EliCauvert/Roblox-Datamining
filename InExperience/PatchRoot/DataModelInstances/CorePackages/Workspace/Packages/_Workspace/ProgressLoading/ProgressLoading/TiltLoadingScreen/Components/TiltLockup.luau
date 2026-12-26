-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local TiltKeyartModule = require(TiltLoadingScreen.Components.TiltKeyart)
local VerifiedBadgeModule = require(Parent1.VerifiedBadges.VerifiedBadge)
local ConstantsModule = require(TiltLoadingScreen.Constants)
local FFlagLoadingScreenMilestones = require(Parent1.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenCompactLandscapeKeyartModule = require(Parent.Flags.FFlagTiltLoadingScreenCompactLandscapeKeyart)
local _ = require(TiltLoadingScreen.Types)
local TiltDegrees = ConstantsModule.KEYART.TILT_DEGREES
local Data = {
	keyart = {
		rotation = ReactModule.createBinding(TiltDegrees),
		sizeScale = ReactModule.createBinding(1),
		coverTransparency = ReactModule.createBinding(1)
	},
	frame = {
		rotation = ReactModule.createBinding(-TiltDegrees),
		sizeScale = ReactModule.createBinding(1),
		groupTransparency = ReactModule.createBinding(0)
	},
	title = {
		reveal = ReactModule.createBinding(1),
		slide = ReactModule.createBinding(UDim.new(0, 0))
	},
	creator = {
		reveal = ReactModule.createBinding(1),
		slide = ReactModule.createBinding(UDim.new(0, 0))
	},
	verified = { reveal = ReactModule.createBinding(1) }
}

local function clamp01(Value: number): number --[[ Line: 51 | Recovered 4 calls inlined by the compiler ]]
	return (math.clamp(Value, 0, 1))
end

local function clipWindowHeight(BodyMedium): number --[[ Line: 55 | Recovered 2 calls inlined by the compiler ]]
	return (math.ceil(BodyMedium.FontSize * BodyMedium.LineHeight))
end

local function clippingFromReveal(p1)
	return p1:map(function(A: number): boolean
		return A < 0.999
	end)
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), Data (copy), FFlagLoadingScreenMilestones (copy), ReactModule (copy), View (copy), TiltKeyartModule (copy), FFlagTiltLoadingScreenCompactLandscapeKeyartModule (copy), Text (copy), VerifiedBadgeModule (copy), clipWindowHeight (copy), clamp01 (copy)
	local UseTokensResult = UseTokensFunction()
	local Animation = p1.animation or Data
	local EmphasisColor3 = UseTokensResult.Color.Content.Emphasis.Color3
	local DefaultColor3 = UseTokensResult.Color.Content.Default.Color3
	local EmphasisColor3_1 = UseTokensResult.Color.System.Emphasis.Color3
	local HeadingLarge = UseTokensResult.Typography.HeadingLarge
	local ClipWindowHeightResult: number = clipWindowHeight(HeadingLarge)
	local BodyMedium = UseTokensResult.Typography.BodyMedium
	local ClipWindowHeightResult1: number = clipWindowHeight(BodyMedium)
	local MapResult = Animation.title.reveal:map(function(A: number): boolean
		return A < 0.999
	end)
	local MapResult1 = Animation.creator.reveal:map(function(A: number): boolean
		return A < 0.999
	end)
	local MapResult2 = Animation.title.reveal:map(function(A: number)
		-- upvalues: EmphasisColor3 (copy), clamp01 (upval)
		return { Color3 = EmphasisColor3, Transparency = 1 - clamp01(A) }
	end)
	local MapResult3 = Animation.creator.reveal:map(function(A: number)
		-- upvalues: DefaultColor3 (copy), clamp01 (upval)
		return {
			Color3 = DefaultColor3,
			Transparency = 1 - clamp01(A) * 0.6
		}
	end)
	local MapResult4 = Animation.verified.reveal:map(function(A: number)
		-- upvalues: EmphasisColor3_1 (copy), clamp01 (upval)
		return { Color3 = EmphasisColor3_1, Transparency = 1 - clamp01(A) }
	end)
	local MapResult5 = Animation.verified.reveal:map(function(A: number)
		-- upvalues: UseTokensResult (copy), clamp01 (upval)
		return {
			Color3 = UseTokensResult.Color.Content.Emphasis.Color3,
			Transparency = 1 - clamp01(A)
		}
	end)
	local ThumbnailUrl = p1.thumbnailUrl or ""
	
	return ReactModule.createElement(View, {
		tag = "col align-x-center gap-large size-full-0 auto-y",
		testId = "tilt-lockup"
	}, {
		ArtTitle = ReactModule.createElement(View, {
			tag = "col align-x-center gap-small size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Card = ReactModule.createElement(TiltKeyartModule, {
				key = if FFlagLoadingScreenMilestones then "Card_" .. ThumbnailUrl else "Card",
				thumbnailUrl = ThumbnailUrl,
				onThumbnailLoaded = p1.onThumbnailLoaded,
				keyart = Animation.keyart,
				frame = Animation.frame,
				compact = if FFlagTiltLoadingScreenCompactLandscapeKeyartModule then p1.compactKeyart else nil
			}),
			TitleCreator = ReactModule.createElement(View, {
				tag = "col align-x-center gap-xsmall auto-y padding-y-xsmall",
				LayoutOrder = 2,
				Size = UDim2.new(p1.textWidthScale or 0.8, 0, 0, 0)
			}, {
				TitleWrap = ReactModule.createElement(View, {
					LayoutOrder = 1,
					ClipsDescendants = MapResult,
					Size = UDim2.new(1, 0, 0, ClipWindowHeightResult),
					padding = { top = Animation.title.slide }
				}, {
					Title = ReactModule.createElement(Text, {
						tag = "size-full text-heading-large text-no-wrap text-align-x-center text-align-y-center text-truncate-end",
						Text = p1.gameName or "",
						textStyle = MapResult2
					})
				}),
				SubWrap = ReactModule.createElement(View, {
					tag = "col align-x-center align-y-center",
					LayoutOrder = 2,
					ClipsDescendants = MapResult1,
					Size = UDim2.new(1, 0, 0, ClipWindowHeightResult1),
					padding = { top = Animation.creator.slide }
				}, {
					Row = ReactModule.createElement(View, {
						tag = "row align-x-center align-y-center gap-xsmall size-full-0 auto-y"
					}, {
						Author = ReactModule.createElement(Text, {
							tag = "shrink auto-xy text-body-medium text-no-wrap text-truncate-end",
							LayoutOrder = 1,
							Text = p1.creatorName or "",
							textStyle = MapResult3
						}),
						Verified = if p1.isCreatorVerified then ReactModule.createElement(VerifiedBadgeModule, {
							LayoutOrder = 2,
							testId = "tilt-verified-badge",
							backplateStyle = MapResult4,
							checkStyle = MapResult5
						}) else nil
					})
				})
			})
		})
	})
end)