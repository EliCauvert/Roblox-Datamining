-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FocusNavigationContext = require(Parent.ReactFocusNavigation).FocusNavigationContext
local InputTypeModule = require(Parent.InputType)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagExpChatTabShortcutNav = SharedFlagsModule.FFlagExpChatTabShortcutNav
local FFlagFriendsChatConversationListFocusNav = SharedFlagsModule.FFlagFriendsChatConversationListFocusNav or FFlagExpChatTabShortcutNav

return function(p1)
	-- upvalues: FFlagFriendsChatConversationListFocusNav (copy), ReactModule (copy), FocusNavigationContext (copy), InputTypeModule (copy), UserInputService (copy), GuiService (copy), Players (copy)
	local UseContextResult = if FFlagFriendsChatConversationListFocusNav then ReactModule.useContext(FocusNavigationContext) else nil
	local UseRefResult = ReactModule.useRef(nil)
	local p2 = p1 or UseRefResult
	local UseRefResult1 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p2 (copy), FFlagFriendsChatConversationListFocusNav (upval), InputTypeModule (upval), UserInputService (upval), UseContextResult (ref), GuiService (upval), UseRefResult1 (copy)
		task.delay(0, function()
			-- upvalues: p2 (upval), FFlagFriendsChatConversationListFocusNav (upval), InputTypeModule (upval), UserInputService (upval), UseContextResult (upval), GuiService (upval), UseRefResult1 (upval)
			local Current = p2.current
			
			if Current == nil then return end
			if FFlagFriendsChatConversationListFocusNav then
				if InputTypeModule.getInputGroup(UserInputService:GetLastInputType()) == InputTypeModule.InputTypeConstants.Gamepad then
					if UseContextResult ~= nil then
						UseContextResult:focusGuiObject(Current, false)
					end
				else
					GuiService.SelectedCoreObject = nil
				end
			end
			if not Current:IsFocused() then
				UseRefResult1.current = true
				Current:CaptureFocus()
			end
		end)
	end, { p2, UseContextResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), Players (upval)
		return function()
			-- upvalues: UseRefResult1 (upval), Players (upval)
			if not UseRefResult1.current then return end
			local LocalPlayer = Players.LocalPlayer
			
			if LocalPlayer then
				local TextBox = Instance.new("TextBox")
				TextBox.Visible = false
				TextBox.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				TextBox:CaptureFocus()
				TextBox:ReleaseFocus()
				TextBox:Destroy()
			end
		end
	end, {})
	
	return { ref = p2, focus = UseResult }
end