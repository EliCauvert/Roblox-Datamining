-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ConstantsModule = require(Groups.Common.constants)
local View = FoundationModule.View
local Skeleton = FoundationModule.Skeleton
local Radius = FoundationModule.Enums.Radius
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), ConstantsModule (copy), Skeleton (copy), Radius (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = "col align-x-center size-full-0 auto-y",
		testId = "GroupPageFrame.HeaderSkeleton"
	}, {
		Body = ReactModule.createElement(View, {
			tag = "col gap-large size-full-0 auto-y",
			testId = "GroupPageFrame.HeaderSkeleton.Body",
			padding = {
				top = UDim.new(0, if p1.isBelowBack then UseTokensResult.Gap.Large else UseTokensResult.Size.Size_800),
				bottom = UDim.new(0, UseTokensResult.Padding.Large),
				left = UDim.new(0, UseTokensResult.Size.Size_800),
				right = UDim.new(0, UseTokensResult.Size.Size_800)
			},
			sizeConstraint = {
				MaxSize = Vector2.new(ConstantsModule.COMMUNITY_CONTENT_MAX_WIDTH + 2 * UseTokensResult.Size.Size_800, math.huge)
			}
		}, {
			Identity = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-y-center gap-medium size-full-0 auto-y"
			}, {
				Emblem = ReactModule.createElement(Skeleton, {
					LayoutOrder = 1,
					Size = UDim2.fromOffset(72, 72),
					radius = Radius.Medium
				}),
				Titles = ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "col fill gap-xsmall size-0-0 auto-y"
				}, {
					Name = ReactModule.createElement(Skeleton, {
						LayoutOrder = 1,
						Size = UDim2.new(0.6, 0, 0, 28),
						radius = Radius.Medium
					}),
					Owner = ReactModule.createElement(Skeleton, {
						LayoutOrder = 2,
						Size = UDim2.new(0.3, 0, 0, 16),
						radius = Radius.Medium
					})
				})
			}),
			Pills = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row gap-small size-full-0 auto-y"
			}, {
				Members = ReactModule.createElement(Skeleton, {
					LayoutOrder = 1,
					Size = UDim2.fromOffset(96, 32),
					radius = Radius.Circle
				}),
				Rank = ReactModule.createElement(Skeleton, {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(96, 32),
					radius = Radius.Circle
				})
			}),
			Description = ReactModule.createElement(View, { LayoutOrder = 3, tag = "size-full-0 auto-y" }, {
				Line = ReactModule.createElement(Skeleton, { Size = UDim2.new(0.8, 0, 0, 16), radius = Radius.Medium })
			})
		})
	})
end)