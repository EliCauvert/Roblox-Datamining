-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local _ = require(BuildExperience.Chat.useChatSessionCore)

return function(p1)
	-- upvalues: ResponsiveModule (copy), ReactModule (copy), UserInputService (copy)
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Pointer
	local IsUsePreferredInputResultMatch1: boolean = p1.enabled and IsUsePreferredInputResultMatch
	local UseRefResult = ReactModule.useRef(p1.isOpen)
	UseRefResult.current = p1.isOpen
	local TextBoxRef = p1.textBoxRef
	local OnSendFunction = p1.onSend
	local OnQueueFunction = p1.onQueue
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), TextBoxRef (copy), UserInputService (upval)
		task.delay(0, function()
			-- upvalues: UseRefResult (upval), TextBoxRef (upval), UserInputService (upval)
			if UseRefResult.current ~= true then return end
			local Current = TextBoxRef.current
			
			if Current == nil or Current.getIsFocused() == true then return end
			if UserInputService:GetFocusedTextBox() == nil then
				Current.focus()
			end
		end)
	end, { TextBoxRef })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: TextBoxRef (copy), OnSendFunction (copy), UseResult (copy)
		local Current = TextBoxRef.current
		local IsIsFocused: boolean = Current ~= nil and Current.getIsFocused() == true
		local OnSendResult = OnSendFunction()
		
		if OnSendResult and IsIsFocused then
			UseResult()
		end
		return OnSendResult
	end, { OnSendFunction, TextBoxRef, UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: OnQueueFunction (copy), UseResult (copy)
		local OnQueueResult = OnQueueFunction ~= nil and OnQueueFunction()
		
		if OnQueueResult then
			UseResult()
		end
		return OnQueueResult
	end, { OnQueueFunction, UseResult })
	
	if not IsUsePreferredInputResultMatch1 then
		return OnSendFunction, OnQueueFunction
	elseif OnQueueFunction == nil then
		return UseResult1, nil
	else
		return UseResult1, UseResult2
	end
end