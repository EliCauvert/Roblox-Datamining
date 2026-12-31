local UserInputService = game:GetService("UserInputService")
local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.ChatCore)
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide

return function(Frame)
	-- upvalues: ReactModule (copy), UserInputService (copy), Menu (copy), PopoverSide (copy), PopoverAlign (copy), InputSize (copy), IconButton (copy), IconName (copy), ButtonVariant (copy)
	local TestId = Frame.testId or "ChatUI.Composer.AttachButton"
	local IsIsDisabled = Frame.isDisabled == true
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: IsIsDisabled (copy), UseStateResult2 (copy)
		if IsIsDisabled then
			UseStateResult2(false)
		end
	end, { IsIsDisabled })
	
	return ReactModule.createElement(Menu, {
		isOpen = UseStateResult and not IsIsDisabled,
		items = ReactModule.useMemo(function()
			-- upvalues: Frame (copy), UseStateResult2 (copy)
			local List = {}
			
			for _, item in Frame.items do
				table.insert(List, {
					id = item.id,
					text = item.text,
					icon = item.icon,
					onActivated = function()
						-- upvalues: UseStateResult2 (upval), item (copy)
						UseStateResult2(false)
						item.onActivated()
					end
				})
			end
			return List
		end, { Frame.items }),
		side = PopoverSide.Top,
		align = PopoverAlign.Start,
		size = InputSize.Medium,
		onPressedOutside = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end, {}),
		LayoutOrder = Frame.LayoutOrder,
		testId = `{TestId}.Menu`
	}, {
		Anchor = ReactModule.createElement(IconButton, {
			isCircular = true,
			icon = IconName.PlusSmall,
			isDisabled = IsIsDisabled,
			onActivated = ReactModule.useCallback(function()
				-- upvalues: UserInputService (upval), UseStateResult2 (copy)
				local FocusedTextBox = UserInputService:GetFocusedTextBox()
				
				if FocusedTextBox ~= nil then
					FocusedTextBox:ReleaseFocus()
				end
				UseStateResult2(function(p1): boolean
					return not p1
				end)
			end, {}),
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			testId = TestId
		})
	})
end