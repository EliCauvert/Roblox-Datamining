local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconButton = FoundationModule.IconButton
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local Menu = FoundationModule.Menu
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local _UDim = UDim.new(0, 200)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy), _UDim (copy), IconButton (copy), IconName (copy), ButtonVariant (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p2): boolean
			return not p2
		end)
	end, {})
	local Report = UseLocalizationFunction({ report = "Feature.Catalog.Action.Report" }).report
	local OnReportFunction = p1.onReport
	local UserId = p1.userId
	
	return ReactModule.createElement(Menu, {
		align = PopoverAlign.End,
		isOpen = UseStateResult,
		items = ReactModule.useMemo(function()
			-- upvalues: Report (copy), UseStateResult2 (copy), OnReportFunction (copy), UserId (copy)
			return {
				{
					id = "report",
					text = Report,
					onActivated = function()
						-- upvalues: UseStateResult2 (upval), OnReportFunction (upval), UserId (upval)
						UseStateResult2(false)
						OnReportFunction(UserId)
					end
				}
			}
		end, { OnReportFunction, Report, UserId }),
		onPressedOutside = UseResult,
		side = PopoverSide.Bottom,
		size = InputSize.Medium,
		width = _UDim
	}, {
		Anchor = ReactModule.createElement(IconButton, {
			ZIndex = 2,
			testId = "friends-calling-pip-more",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = p1.position,
			icon = IconName.ThreeDotsHorizontal,
			onActivated = UseResult1,
			size = InputSize.Medium,
			variant = ButtonVariant.Utility
		})
	})
end)