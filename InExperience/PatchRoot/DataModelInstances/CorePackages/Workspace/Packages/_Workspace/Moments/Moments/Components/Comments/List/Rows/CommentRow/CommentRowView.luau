local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local FFlagMomentsCommentRowRedesign = SharedFlagsModule.FFlagMomentsCommentRowRedesign
local FFlagMomentsCommentRowTrailingReaction = SharedFlagsModule.FFlagMomentsCommentRowTrailingReaction
local FFlagMomentsCommentsAttachSheetScroller = SharedFlagsModule.FFlagMomentsCommentsAttachSheetScroller
local FFlagMomentsEngagementToasts = SharedFlagsModule.FFlagMomentsEngagementToasts
local ImageWithSkeletonModule = require(Moments.Components.ImageWithSkeleton)
local CommentActionsMenuModule = require(script.Parent.CommentActionsMenu)
local CommentDeleteConfirmationDialogModule = require(script.Parent.CommentDeleteConfirmationDialog)
local CommentReactionButtonModule = require(script.Parent.CommentReactionButton)
local CommentRowHighlightModule = require(script.Parent.CommentRowHighlight)
local CommentTranslationToggleModule = require(script.Parent.CommentTranslationToggle)
local GetLineHeightsModule = require(script.Parent.Parent.getLineHeights)
local Radius = FoundationModule.Enums.Radius
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local UseComposedRefFunction = ReactUtilsModule.useComposedRef
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function noop() end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), CommentTranslationToggleModule (copy), FFlagMomentsCommentRowRedesign (copy), UseComposedRefFunction (copy), FFlagMomentsEngagementToasts (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), GetLineHeightsModule (copy), FFlagMomentsCommentRowTrailingReaction (copy), FFlagMomentsCommentsAttachSheetScroller (copy), FoundationModule (copy), CommentRowHighlightModule (copy), noop (copy), StateLayerAffordance (copy), ImageWithSkeletonModule (copy), Radius (copy), CommentReactionButtonModule (copy), CommentActionsMenuModule (copy), CommentDeleteConfirmationDialogModule (copy)
	local UseTokensResult = UseTokensFunction()
	local ActionsMenu = Frame.actionsMenu
	local DeleteConfirmation = Frame.deleteConfirmation
	local TranslationToggle = Frame.translationToggle
	local Element = if TranslationToggle == nil then nil else ReactModule.createElement(CommentTranslationToggleModule, {
		commentId = Frame.commentId,
		isShowingTranslation = TranslationToggle.isShowingTranslation,
		onToggle = TranslationToggle.onToggle,
		LayoutOrder = if FFlagMomentsCommentRowRedesign then 3 else 5
	})
	local HasAnchorRef: boolean = ActionsMenu ~= nil and ActionsMenu.anchorRef ~= nil
	local NoHasAnchorRef: boolean = ActionsMenu ~= nil and not HasAnchorRef
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseComposedRefResult = UseComposedRefFunction(Frame.gestureRef, UseStateResult2)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy)
		return { current = UseStateResult }
	end, { UseStateResult })
	local Active = if ActionsMenu == nil or not HasAnchorRef then nil elseif ActionsMenu.isOpen then "Active" elseif Frame.isLongPressCharging then "Charging" else "Idle"
	local IsIsPinned: boolean = FFlagMomentsEngagementToasts and Frame.isPinned == true
	
	if IsIsPinned and Active == nil then
		Active = "Idle"
	end
	local RbxThumb = if Frame.avatarUserId == nil then nil else GetRbxThumbFunction(ThumbnailType.AvatarHeadShot, Frame.avatarUserId, ThumbnailSize.Medium)
	local LineHeightsModule = GetLineHeightsModule(if FFlagMomentsCommentRowRedesign then UseTokensResult.Typography.TitleMedium else UseTokensResult.Typography.TitleSmall)
	local NoHasAnchorRef1: boolean = FFlagMomentsCommentRowTrailingReaction and (NoHasAnchorRef or Frame.showReactionControl == true)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.X)
	end, {})
	local Size: UDim2? = nil
	
	if FFlagMomentsCommentsAttachSheetScroller then
		local NewMedium = (if FFlagMomentsCommentRowRedesign then UseTokensResult.Size.Size_800 else UseTokensResult.Size.Size_700) + UseTokensResult.Gap.Medium
		
		if FFlagMomentsCommentRowTrailingReaction then
			if NoHasAnchorRef1 then
				NewMedium += UseStateResult1 + UseTokensResult.Gap.Medium
			end
		elseif ActionsMenu ~= nil and not HasAnchorRef then
			NewMedium += UseTokensResult.Size.Size_600 + UseTokensResult.Gap.Medium
		end
		Size = UDim2.new(1, -NewMedium, 0, 0)
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		GroupTransparency = Frame.GroupTransparency,
		testId = `moments-comment-row-{Frame.commentId}`
	}, {
		Highlight = if Active == nil then nil else ReactModule.createElement(CommentRowHighlightModule, {
			commentId = Frame.commentId,
			phase = Active,
			restStyle = if IsIsPinned then UseTokensResult.Color.Shift.Shift_100 else nil
		}),
		Content = ReactModule.createElement(FoundationModule.View, {
			tag = {
				["row gap-medium size-full-0 auto-y padding-x-small padding-top-small"] = true,
				["padding-bottom-small"] = FFlagMomentsCommentRowRedesign or not Frame.showReactionControl
			},
			ref = UseComposedRefResult,
			onActivated = if Frame.isGestureSurfaceActive then noop else nil,
			onStateChanged = if Frame.isGestureSurfaceActive then Frame.onContentStateChanged else nil,
			stateLayer = if Frame.isGestureSurfaceActive then { affordance = StateLayerAffordance.None } else nil,
			selection = { Selectable = false },
			testId = `moments-comment-row-content-{Frame.commentId}`
		}, {
			Avatar = ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 1,
				tag = {
					["size-800-800"] = FFlagMomentsCommentRowRedesign,
					["size-700-700"] = not FFlagMomentsCommentRowRedesign
				},
				testId = if Frame.avatarUserId == nil then `moments-comment-avatar-fallback-{Frame.commentId}` else `moments-comment-avatar-{Frame.commentId}`
			}, {
				Image = ReactModule.createElement(ImageWithSkeletonModule, {
					Image = RbxThumb,
					Size = UDim2.fromScale(1, 1),
					radius = Radius.Circle,
					backgroundStyle = Frame.avatarBackgroundStyle
				})
			}),
			TextColumn = ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				tag = {
					["col auto-y"] = true,
					fill = not FFlagMomentsCommentsAttachSheetScroller,
					["gap-xsmall"] = FFlagMomentsCommentRowRedesign,
					["gap-small"] = not FFlagMomentsCommentRowRedesign
				},
				Size = Size,
				testId = `moments-comment-content-{Frame.commentId}`
			}, {
				MainContent = ReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 1,
					tag = {
						["col size-full-0 auto-y"] = true,
						["gap-xxsmall"] = FFlagMomentsCommentRowRedesign,
						["gap-xsmall"] = not FFlagMomentsCommentRowRedesign
					},
					testId = `moments-comment-main-content-{Frame.commentId}`
				}, {
					Header = ReactModule.createElement(FoundationModule.View, {
						tag = "row align-y-center gap-xsmall size-full-0 auto-y clip",
						LayoutOrder = 1,
						testId = `moments-comment-metadata-{Frame.commentId}`
					}, {
						Author = if Frame.isAuthorLoading then ReactModule.createElement(FoundationModule.View, {
							tag = "row align-y-center",
							LayoutOrder = 1,
							Size = UDim2.fromOffset(UseTokensResult.Size.Size_2000, LineHeightsModule)
						}, {
							Bar = ReactModule.createElement(FoundationModule.Skeleton, {
								Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_300),
								radius = Radius.Medium,
								testId = `moments-comment-author-loading-{Frame.commentId}`
							})
						}) else ReactModule.createElement(FoundationModule.Text, {
							LayoutOrder = 1,
							tag = {
								["shrink auto-xy text-truncate-end"] = true,
								["text-title-medium content-emphasis"] = FFlagMomentsCommentRowRedesign,
								["text-title-small content-default"] = not FFlagMomentsCommentRowRedesign
							},
							Text = Frame.authorLabel,
							testId = `moments-comment-author-{Frame.commentId}`
						}),
						Separator = if FFlagMomentsCommentRowRedesign or Frame.metadataLabel == nil then nil else ReactModule.createElement(FoundationModule.Text, {
							tag = "auto-xy text-body-small content-muted",
							LayoutOrder = 2,
							Text = "·"
						}),
						Timestamp = if FFlagMomentsCommentRowRedesign then nil else ReactModule.createElement(FoundationModule.Text, {
							tag = "auto-xy text-body-small text-truncate-end content-muted",
							LayoutOrder = 3,
							Text = Frame.metadataLabel or "",
							testId = `moments-comment-timestamp-{Frame.commentId}`
						}),
						HeaderAction = if FFlagMomentsCommentRowRedesign or Frame.headerAction == nil then nil else ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 4 }, { Action = Frame.headerAction }),
						TranslationToggle = if FFlagMomentsCommentRowRedesign then nil else Element
					}),
					Body = ReactModule.createElement(FoundationModule.Text, {
						tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
						LayoutOrder = 2,
						Text = Frame.bodyText or Frame.text,
						RichText = Frame.bodyText ~= nil,
						textStyle = Frame.bodyTextStyle or (if FFlagMomentsCommentRowRedesign then UseTokensResult.Color.Content.Default else UseTokensResult.Color.Content.Emphasis),
						ref = Frame.bodyRef,
						onAbsoluteSizeChanged = Frame.onBodyAbsoluteSizeChanged,
						testId = `moments-comment-body-{Frame.commentId}`
					}),
					BodyMeasure = if Frame.bodyMeasureRef == nil then nil else ReactModule.createElement(FoundationModule.Text, {
						tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
						LayoutOrder = 3,
						RichText = true,
						Visible = false,
						ref = Frame.bodyMeasureRef,
						testId = `moments-comment-body-measure-{Frame.commentId}`
					})
				}),
				Reaction = if FFlagMomentsCommentRowRedesign or not Frame.showReactionControl then nil else ReactModule.createElement(CommentReactionButtonModule, {
					LayoutOrder = 2,
					commentId = Frame.commentId,
					isReactionSelected = Frame.isReactionSelected == true,
					isReactionDisabled = Frame.isReactionDisabled == true,
					reactionCountLabel = Frame.reactionCountLabel or "0",
					isReactionCountHidden = Frame.isReactionCountHidden,
					onReactionActivated = Frame.onReactionActivated or noop
				}),
				Footer = if FFlagMomentsCommentRowRedesign and (Frame.metadataLabel ~= nil or Frame.headerAction ~= nil or Frame.showReactionControl or TranslationToggle ~= nil) then ReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 2,
					tag = {
						["row align-y-center gap-small"] = true,
						["size-full-0 auto-y"] = not FFlagMomentsCommentRowTrailingReaction,
						["size-full-600"] = FFlagMomentsCommentRowTrailingReaction
					},
					testId = `moments-comment-footer-{Frame.commentId}`
				}, {
					Metadata = ReactModule.createElement(FoundationModule.View, {
						LayoutOrder = 1,
						tag = {
							["row align-y-center fill gap-small auto-y clip"] = true,
							wrap = TranslationToggle ~= nil
						},
						testId = `moments-comment-footer-metadata-{Frame.commentId}`
					}, {
						Timestamp = if Frame.metadataLabel == nil then nil else ReactModule.createElement(FoundationModule.Text, {
							tag = "auto-xy text-body-small text-truncate-end content-muted",
							LayoutOrder = 1,
							Text = Frame.metadataLabel,
							testId = `moments-comment-timestamp-{Frame.commentId}`
						}),
						HeaderAction = if Frame.headerAction == nil then nil else ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, { Action = Frame.headerAction }),
						TranslationToggle = Element
					}),
					Reaction = if FFlagMomentsCommentRowTrailingReaction or not Frame.showReactionControl then nil else ReactModule.createElement(CommentReactionButtonModule, {
						LayoutOrder = 2,
						commentId = Frame.commentId,
						isReactionSelected = Frame.isReactionSelected == true,
						isReactionDisabled = Frame.isReactionDisabled == true,
						reactionCountLabel = Frame.reactionCountLabel or "0",
						isReactionCountHidden = Frame.isReactionCountHidden,
						onReactionActivated = Frame.onReactionActivated or noop
					})
				}) else nil
			}),
			ActionsMenu = if FFlagMomentsCommentRowTrailingReaction or ActionsMenu == nil or HasAnchorRef then nil else ReactModule.createElement(CommentActionsMenuModule, {
				LayoutOrder = 3,
				commentId = Frame.commentId,
				items = ActionsMenu.items,
				isOpen = ActionsMenu.isOpen,
				onButtonActivated = ActionsMenu.onButtonActivated,
				onClose = ActionsMenu.onClose
			}),
			Trailing = if NoHasAnchorRef1 then ReactModule.createElement(FoundationModule.View, {
				tag = "col align-x-right self-stretch auto-x",
				LayoutOrder = 3,
				onAbsoluteSizeChanged = if FFlagMomentsCommentsAttachSheetScroller then UseResult else nil,
				testId = `moments-comment-trailing-{Frame.commentId}`
			}, {
				ActionsMenu = if ActionsMenu == nil or HasAnchorRef then nil else ReactModule.createElement(CommentActionsMenuModule, {
					LayoutOrder = 1,
					commentId = Frame.commentId,
					items = ActionsMenu.items,
					isOpen = ActionsMenu.isOpen,
					onButtonActivated = ActionsMenu.onButtonActivated,
					onClose = ActionsMenu.onClose
				}),
				ReactionTopSpacer = if Frame.showReactionControl then ReactModule.createElement(FoundationModule.View, {
					tag = "grow",
					LayoutOrder = 2,
					Size = UDim2.fromOffset(0, if NoHasAnchorRef then UseTokensResult.Gap.XSmall else 0)
				}) else nil,
				Reaction = if Frame.showReactionControl then ReactModule.createElement(CommentReactionButtonModule, {
					LayoutOrder = 3,
					commentId = Frame.commentId,
					isReactionSelected = Frame.isReactionSelected == true,
					isReactionDisabled = Frame.isReactionDisabled == true,
					reactionCountLabel = Frame.reactionCountLabel or "0",
					isReactionCountHidden = Frame.isReactionCountHidden,
					onReactionActivated = Frame.onReactionActivated or noop,
					rightInset = (UseTokensResult.Size.Size_600 - UseTokensResult.Size.Size_400) / 2
				}) else nil,
				ReactionBottomSpacer = if Frame.showReactionControl then ReactModule.createElement(FoundationModule.View, {
					tag = "fill",
					LayoutOrder = 4,
					Size = UDim2.fromOffset(0, if NoHasAnchorRef then UseTokensResult.Size.Size_600 + UseTokensResult.Gap.XSmall else 0)
				}) else nil
			}) else nil
		}),
		RowActionsMenu = if ActionsMenu == nil or not HasAnchorRef or UseStateResult == nil then nil else ReactModule.createElement(CommentActionsMenuModule, {
			commentId = Frame.commentId,
			items = ActionsMenu.items,
			isOpen = ActionsMenu.isOpen,
			anchorRef = UseMemoResult,
			onButtonActivated = ActionsMenu.onButtonActivated,
			onClose = ActionsMenu.onClose
		}),
		DeleteConfirmation = if DeleteConfirmation == nil then nil else ReactModule.createElement(CommentDeleteConfirmationDialogModule, {
			commentId = Frame.commentId,
			onConfirm = DeleteConfirmation.onConfirm,
			onCancel = DeleteConfirmation.onCancel
		})
	})
end