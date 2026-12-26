-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local UseFocusGuiObjectFunction = require(Parent.ReactFocusNavigation).useFocusGuiObject
local ShouldFocusBackButtonOnKeyModule = require(script.Parent.shouldFocusBackButtonOnKey)

return function(p1, p2, p3)
	-- upvalues: UseFocusGuiObjectFunction (copy), UserInputService (copy), ReactModule (copy), ShouldFocusBackButtonOnKeyModule (copy)
	local UseFocusGuiObjectResult = UseFocusGuiObjectFunction()
	local p4 = p3 or UserInputService
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), p4 (copy), p1 (copy), ShouldFocusBackButtonOnKeyModule (upval), UseFocusGuiObjectResult (copy)
		if p2 == nil then return end
		local InputBeganConnection = p4.InputBegan:Connect(function(Input)
			-- upvalues: p1 (upval), p4 (upval), ShouldFocusBackButtonOnKeyModule (upval), p2 (upval), UseFocusGuiObjectResult (upval)
			local Current = p1.current
			local IsFocusedTextBoxMatch: boolean = Current ~= nil and p4:GetFocusedTextBox() == Current
			
			if not ShouldFocusBackButtonOnKeyModule(Input.KeyCode, IsFocusedTextBoxMatch, if Current == nil then nil else Current.Text) then return end
			local Current1 = p2.current
			
			if Current1 == nil then return end
			if Current ~= nil then
				Current:ReleaseFocus()
			end
			UseFocusGuiObjectResult(Current1)
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { p2, p4 })
end