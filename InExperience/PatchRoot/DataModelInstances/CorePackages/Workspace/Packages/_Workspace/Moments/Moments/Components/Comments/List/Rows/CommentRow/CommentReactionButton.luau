-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FFlagMomentsCommentHeartReactionsModule = require(Moments.Flags.FFlagMomentsCommentHeartReactions)
local FFlagMomentsCommentRowRedesignModule = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local GetColorStyleWithTransparencyModule = require(Moments.Utils.getColorStyleWithTransparency)
local FFlagMomentsUseSharedReactionsModule = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconSize = FoundationModule.Enums.IconSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ReactionModule = if FFlagMomentsUseSharedReactionsModule then require(Parent.Reactions.Reaction) else MomentsCommonModule.Components.Reaction
local ReactionAssets = MomentsCommonModule.Components.ReactionAssets
local ReactionSize = MomentsCommonModule.Enums.ReactionSize
local ReactionType = MomentsCommonModule.Enums.ReactionType
local Properties = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }
local Config = { frequency = 5, dampingRatio = 0.5 }
local Config1 = { frequency = 6, dampingRatio = 1 }

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactOtterModule (copy), ReactModule (copy), Config (copy), Config1 (copy), FFlagMomentsCommentRowRedesignModule (copy), GetColorStyleWithTransparencyModule (copy), Properties (copy), ReactionAssets (copy), ReactionSize (copy), FFlagMomentsUseSharedReactionsModule (copy), View (copy), Icon (copy), FFlagMomentsCommentHeartReactionsModule (copy), BuilderIconsModule (copy), IconSize (copy), ReactionModule (copy), ReactionType (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local ReactionName: string = `moments-comment-reaction-button-{Frame.commentId}`
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if Frame.isReactionSelected then 1 else 0)
	local UseRefResult = ReactModule.useRef({
		commentId = Frame.commentId,
		isReactionSelected = Frame.isReactionSelected
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), Frame (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval), Config1 (upval)
		local Current = UseRefResult.current
		UseRefResult.current = {
			commentId = Frame.commentId,
			isReactionSelected = Frame.isReactionSelected
		}
		local A: number = if Frame.isReactionSelected then 1 else 0
		
		if Current.commentId ~= Frame.commentId then
			UseAnimatedBindingResult2((ReactOtterModule.instant(A)))
			
			return
		end
		if Current.isReactionSelected ~= Frame.isReactionSelected then
			UseAnimatedBindingResult2(ReactOtterModule.spring(A, if Frame.isReactionSelected then Config else Config1))
		end
	end, { Frame.commentId, Frame.isReactionSelected })
	local Emphasis = if FFlagMomentsCommentRowRedesignModule then UseTokensResult.Color.Content.Emphasis else UseTokensResult.Color.Content.Default
	local MapResult = UseAnimatedBindingResult:map(function(Value: number)
		-- upvalues: GetColorStyleWithTransparencyModule (upval), Emphasis (copy)
		return GetColorStyleWithTransparencyModule(Emphasis, (math.clamp(Value, 0, 1)))
	end)
	local MapResult1 = UseAnimatedBindingResult:map(function(Value: number): number
		return (math.lerp(1, 0.6, (math.clamp(Value, 0, 1))))
	end)
	local MapResult2 = UseAnimatedBindingResult:map(function(Value: number)
		-- upvalues: GetColorStyleWithTransparencyModule (upval), Properties (upval)
		return GetColorStyleWithTransparencyModule(Properties, 1 - math.clamp(Value, 0, 1))
	end)
	local SizeRatio = if FFlagMomentsCommentRowRedesignModule then UseTokensResult.Size.Size_400 / ReactionAssets.getSizePixels(ReactionSize.XSmall) else 1
	
	if FFlagMomentsUseSharedReactionsModule and FFlagMomentsCommentRowRedesignModule then
		SizeRatio = UseTokensResult.Size.Size_400 / UseTokensResult.Size.Size_500
	end
	local MapResult3 = UseAnimatedBindingResult:map(function(Alpha: number)
		-- upvalues: SizeRatio (ref)
		return math.lerp(0.6, 1, Alpha) * SizeRatio
	end)
	local Small = UseTokensResult.Padding.Small
	local RightInset = Frame.rightInset or Small
	local SmallDelta = if FFlagMomentsCommentRowRedesignModule then Small - (UseTokensResult.Size.Size_600 - UseTokensResult.Size.Size_400) / 2 else Small
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensResult (copy)
		return {
			offset = 0,
			radius = UDim.new(0, UseTokensResult.Radius.Medium),
			borderWidth = UseTokensResult.Stroke.Thicker
		}
	end, { UseTokensResult })
	
	return ReactModule.createElement(View, {
		tag = {
			["size-0-600 auto-x"] = FFlagMomentsCommentRowRedesignModule,
			["auto-xy"] = not FFlagMomentsCommentRowRedesignModule
		},
		LayoutOrder = Frame.LayoutOrder,
		testId = `moments-comment-reaction-{Frame.commentId}`
	}, {
		PaddedContent = ReactModule.createElement(View, {
			tag = "auto-xy",
			AnchorPoint = if FFlagMomentsCommentRowRedesignModule then Vector2.new(0, 0.5) else nil,
			Position = if FFlagMomentsCommentRowRedesignModule then UDim2.new(0, 0, 0.5, -1) else nil,
			padding = {
				right = UDim.new(0, RightInset),
				bottom = if FFlagMomentsCommentRowRedesignModule then nil else UDim.new(0, Small)
			}
		}, {
			Content = ReactModule.createElement(View, {
				tag = "row align-y-center gap-xsmall auto-xy",
				testId = `moments-comment-reaction-content-{Frame.commentId}`,
				GroupTransparency = if Frame.isReactionDisabled then 0.5 else nil
			}, {
				IconSlot = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = {
						["size-400-400"] = FFlagMomentsCommentRowRedesignModule,
						["size-500-500"] = not FFlagMomentsCommentRowRedesignModule
					},
					testId = `moments-comment-reaction-icon-slot-{Frame.commentId}`
				}, {
					Thumb = ReactModule.createElement(View, {
						tag = "position-center-center anchor-center-center size-full",
						scale = MapResult1
					}, {
						Icon = ReactModule.createElement(Icon, {
							name = if FFlagMomentsCommentHeartReactionsModule then BuilderIconsModule.Icon.Heart else BuilderIconsModule.Icon.ThumbUp,
							size = if FFlagMomentsCommentRowRedesignModule then IconSize.Small else IconSize.Medium,
							style = MapResult,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5),
							testId = `{ReactionName}--icon`
						})
					}),
					Reacted = ReactModule.createElement(ReactionModule, {
						reactionType = if FFlagMomentsCommentHeartReactionsModule then ReactionType.Heart else ReactionType.ThumbsUp,
						size = ReactionSize.XSmall,
						imageStyle = MapResult2,
						scale = MapResult3,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						testId = `{ReactionName}--image`
					})
				}),
				Count = if Frame.isReactionCountHidden then nil else ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = {
						["auto-xy"] = true,
						["text-label-small content-emphasis"] = FFlagMomentsCommentRowRedesignModule,
						["text-title-small content-emphasis"] = not FFlagMomentsCommentRowRedesignModule and Frame.isReactionSelected,
						["text-body-small content-default"] = not FFlagMomentsCommentRowRedesignModule and not Frame.isReactionSelected
					},
					Text = Frame.reactionCountLabel,
					testId = `moments-comment-reaction-count-{Frame.commentId}`
				})
			})
		}),
		HitArea = ReactModule.createElement(View, {
			tag = "radius-medium",
			ZIndex = 2,
			Position = UDim2.fromOffset(-Small, -SmallDelta),
			Size = if FFlagMomentsCommentRowRedesignModule then UDim2.new(1, Small, 1, 2 * SmallDelta) else UDim2.new(1, Small, 1, Small),
			cursor = UseMemoResult,
			isDisabled = Frame.isReactionDisabled,
			onActivated = if Frame.isReactionDisabled then nil else Frame.onReactionActivated,
			selection = { Selectable = not Frame.isReactionDisabled },
			testId = ReactionName
		})
	})
end)