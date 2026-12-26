-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local FoundationModule = require(Parent.Foundation)
local MotionModule = require(Parent.Motion)
local ReactModule = require(Parent.React)
local UserTileModule = require(Parent.UserTile)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UserTile = UserTileModule.UserTile
local LayoutMode = UserTileModule.LayoutMode
local FFlagShareSheetDesktopReadinessModule = require(ShareSheet.Flags.FFlagShareSheetDesktopReadiness)

local function AnimatedIcon(p1)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy), ReactModule (copy), MotionModule (copy), View (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: MotionModule (upval), ReducedMotion (copy), UseTokensResult (copy)
		return {
			compressed = MotionModule.createState({ scale = 0.75 }, { default = MotionModule.transition({ duration = 0 }) }),
			rest = MotionModule.createState({ scale = 1 }, {
				default = MotionModule.transition({
					duration = if ReducedMotion then 0 else UseTokensResult.Time.Time_300,
					easingStyle = UseTokensResult.Ease.ExpressiveOut
				})
			})
		}
	end, { ReducedMotion, UseTokensResult })
	local UseMotionResult, UseMotionResult2 = MotionModule.useMotion(UseMemoResult.rest)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseMotionResult2 (copy), UseMemoResult (copy)
		if p1.shouldAnimate then
			UseMotionResult2(UseMemoResult.compressed, {
				onAnimationComplete = function(Enabled)
					-- upvalues: UseMotionResult2 (upval), UseMemoResult (upval)
					if Enabled == true then
						UseMotionResult2(UseMemoResult.rest)
					end
				end
			})
		end
	end, { UseMotionResult2, p1.shouldAnimate, UseMemoResult })
	
	return ReactModule.createElement(View, { tag = "auto-xy", scale = UseMotionResult.scale }, {
		Icon = ReactModule.createElement(Icon, { name = p1.icon, size = IconSize.Large })
	})
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), FFlagShareSheetDesktopReadinessModule (copy), ReactModule (copy), View (copy), UserTile (copy), LayoutMode (copy), Icon (copy), IconName (copy), IconSize (copy), IconVariant (copy), AnimatedIcon (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local _UDim2 = if FFlagShareSheetDesktopReadinessModule then UDim2.fromOffset(Frame.width, Frame.width) else nil
	
	return ReactModule.createElement(View, {
		testId = "share-sheet-item-view",
		tag = {
			["col align-x-center gap-small auto-y"] = true,
			["size-1700-0"] = not FFlagShareSheetDesktopReadinessModule
		},
		Size = if FFlagShareSheetDesktopReadinessModule then UDim2.fromOffset(Frame.width, 0) else nil,
		LayoutOrder = Frame.LayoutOrder
	}, {
		Content = if Frame.primaryUserId then ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = {
				["size-full-1700"] = not FFlagShareSheetDesktopReadinessModule
			},
			Size = _UDim2,
			testId = if Frame.secondUserId then "share-sheet-item-avatar-pile" else "share-sheet-item-avatar"
		}, {
			Tile = ReactModule.createElement(UserTile, {
				selectable = true,
				userId = Frame.primaryUserId,
				facePileSecondUserId = Frame.secondUserId,
				layoutMode = LayoutMode.compact,
				userPresenceType = Frame.userPresence,
				onActivated = Frame.onActivated
			}),
			SelectionIndicator = if Frame.isSelected then ReactModule.createElement(Icon, {
				ZIndex = 4,
				testId = "share-sheet-item-selection-indicator",
				name = IconName.CircleCheck,
				size = IconSize.Small,
				variant = IconVariant.Filled,
				style = UseTokensResult.Color.System.Contrast,
				Position = UDim2.fromScale(0.8536, 0.1464),
				AnchorPoint = Vector2.new(0.5, 0.5)
			}) else nil
		}) else ReactModule.createElement(View, {
			LayoutOrder = 1,
			testId = "share-sheet-item",
			tag = {
				["align-x-center align-y-center radius-circle bg-shift-300"] = true,
				["size-full-1700"] = not FFlagShareSheetDesktopReadinessModule
			},
			Size = _UDim2,
			onActivated = Frame.onActivated,
			selection = { Selectable = true }
		}, {
			IconContent = ReactModule.createElement(AnimatedIcon, { icon = Frame.icon, shouldAnimate = Frame.shouldAnimate })
		}),
		Label = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-small text-align-x-center content-default",
			LayoutOrder = 2,
			Text = Frame.label,
			TextTruncate = Enum.TextTruncate.AtEnd
		})
	})
end