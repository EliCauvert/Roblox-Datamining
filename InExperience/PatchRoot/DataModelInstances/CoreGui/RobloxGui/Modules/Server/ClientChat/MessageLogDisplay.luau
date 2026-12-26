-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local Result1 = nil
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
Result1 = Success and Result
local Result2_1 = false
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
Result2_1 = Success1 and Result2
local Module = { ScrollBarThickness = 4 }
local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local Parent = script.Parent
local MessageLabelCreatorModule = require(Parent:WaitForChild("MessageLabelCreator"))
local CurveUtilModule = require(Parent:WaitForChild("CurveUtil"))
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local NewMessageLabelCreator = MessageLabelCreatorModule.new()
local Module1 = {}
Module1.__index = Module1

local function CreateGuiObjects()
	-- upvalues: ChatSettingsModule (copy), Module (copy)
	local Frame = Instance.new("Frame")
	Frame.Selectable = false
	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundTransparency = 1
	local Scroller = Instance.new("ScrollingFrame")
	Scroller.Selectable = ChatSettingsModule.GamepadNavigationEnabled
	Scroller.Name = "Scroller"
	Scroller.BackgroundTransparency = 1
	Scroller.BorderSizePixel = 0
	Scroller.Position = UDim2.new(0, 0, 0, 3)
	Scroller.Size = UDim2.new(1, -4, 1, -6)
	Scroller.CanvasSize = UDim2.new(0, 0, 0, 0)
	Scroller.ScrollBarThickness = Module.ScrollBarThickness
	Scroller.Active = true
	Scroller.Parent = Frame
	local ListLayout = Instance.new("UIListLayout")
	ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ListLayout.Parent = Scroller
	
	return Frame, Scroller, ListLayout
end

function Module1.Destroy(p1)
	p1.GuiObject:Destroy()
	p1.Destroyed = true
end

function Module1.SetActive(p1, Visible)
	p1.GuiObject.Visible = Visible
end

function Module1.UpdateMessageFiltered(p1, p2)
	-- upvalues: Result1 (ref)
	local v1 = nil
	local Index = 1
	local MessageObjectLog = p1.MessageObjectLog
	local MessageObjectLogEntry = nil
	while Index <= #MessageObjectLog do
		MessageObjectLogEntry = MessageObjectLog[Index]
		
		if MessageObjectLogEntry.ID ~= p2.ID then
			Index += 1
			continue
		end
		v1 = MessageObjectLogEntry
		break
	end
	if v1 then
		if not Result1 then
			v1.UpdateTextFunction(p2)
			p1:PositionMessageLabelInWindow(v1, Index)
		elseif p2.Message == "" then
			p1:RemoveMessageAtIndex(Index)
		else
			v1.UpdateTextFunction(p2)
			p1:PositionMessageLabelInWindow(v1, Index)
		end
	end
end

function Module1.RefreshMessagePlacement(p3, p4)
	local v2 = nil
	local Index = 1
	local MessageObjectLog = p3.MessageObjectLog
	local MessageObjectLogEntry = nil
	while Index <= #MessageObjectLog do
		MessageObjectLogEntry = MessageObjectLog[Index]
		
		if MessageObjectLogEntry.ID ~= p4.ID then
			Index += 1
			continue
		end
		v2 = MessageObjectLogEntry
		break
	end
	if v2 then
		p3:PositionMessageLabelInWindow(v2, Index)
	end
end

function Module1.AddMessage(p5, p6)
	-- upvalues: Result2_1 (ref), NewMessageLabelCreator (copy)
	p5:WaitUntilParentedCorrectly()
	local MessageLabel_Chat = if Result2_1 then NewMessageLabelCreator:CreateMessageLabel_Chat(p6, p5.CurrentChannelName, function()
		-- upvalues: p5 (copy), p6 (copy)
		p5:RefreshMessagePlacement(p6)
	end) else NewMessageLabelCreator:CreateMessageLabel(p6, p5.CurrentChannelName)
	
	if MessageLabel_Chat ~= nil then
		table.insert(p5.MessageObjectLog, MessageLabel_Chat)
		p5:PositionMessageLabelInWindow(MessageLabel_Chat, #p5.MessageObjectLog)
	end
end

function Module1.RemoveMessageAtIndex(p5, Index)
	p5:WaitUntilParentedCorrectly()
	local MessageObjectLogEntry = p5.MessageObjectLog[Index]
	
	if MessageObjectLogEntry then
		MessageObjectLogEntry:Destroy()
		table.remove(p5.MessageObjectLog, Index)
	end
end

function Module1.AddMessageAtIndex(p5, p6, p7)
	-- upvalues: Result2_1 (ref), NewMessageLabelCreator (copy)
	local MessageLabel_Chat = if Result2_1 then NewMessageLabelCreator:CreateMessageLabel_Chat(p6, p5.CurrentChannelName, function()
		-- upvalues: p5 (copy), p6 (copy)
		p5:RefreshMessagePlacement(p6)
	end) else NewMessageLabelCreator:CreateMessageLabel(p6, p5.CurrentChannelName)
	
	if MessageLabel_Chat ~= nil then
		table.insert(p5.MessageObjectLog, p7, MessageLabel_Chat)
		p5:PositionMessageLabelInWindow(MessageLabel_Chat, p7)
	end
end

function Module1.RemoveLastMessage(p5)
	p5:WaitUntilParentedCorrectly()
	p5.MessageObjectLog[1]:Destroy()
	table.remove(p5.MessageObjectLog, 1)
end

function Module1.IsScrolledDown(p5): boolean
	local Offset = p5.Scroller.CanvasSize.Y.Offset
	local Y: number = p5.Scroller.AbsoluteWindowSize.Y
	local Y1 = p5.Scroller.CanvasPosition.Y
	
	return Offset < Y or Offset - Y1 <= Y + 5
end

function Module1.UpdateMessageTextHeight(p5, p6)
	local BaseFrame = p6.BaseFrame
	
	for i = 1, 10 do
		if p6.BaseMessage.TextFits then break end
		BaseFrame.Size = UDim2.new(1, 0, 0, p6.GetHeightFunction(p5.Scroller.AbsoluteSize.X - i))
	end
end

function Module1.PositionMessageLabelInWindow(p7, MessageLabel_Chat, Index: number)
	p7:WaitUntilParentedCorrectly()
	local IsScrolledDown = p7:IsScrolledDown()
	local BaseFrame = MessageLabel_Chat.BaseFrame
	BaseFrame.LayoutOrder = if p7.MessageObjectLog[Index - 1] then if Index == #p7.MessageObjectLog then p7.MessageObjectLog[Index - 1].BaseFrame.LayoutOrder + 1 else p7.MessageObjectLog[Index - 1].BaseFrame.LayoutOrder else 1
	BaseFrame.Size = UDim2.new(1, 0, 0, MessageLabel_Chat.GetHeightFunction(p7.Scroller.AbsoluteSize.X))
	BaseFrame.Parent = p7.Scroller
	
	if MessageLabel_Chat.BaseMessage then
		p7:UpdateMessageTextHeight(MessageLabel_Chat)
	end
	if IsScrolledDown then
		p7.Scroller.CanvasPosition = Vector2.new(0, (math.max(0, p7.Scroller.CanvasSize.Y.Offset - p7.Scroller.AbsoluteSize.Y)))
	end
end

function Module1.ReorderAllMessages(p7)
	p7:WaitUntilParentedCorrectly()
	
	if p7.GuiObject.AbsoluteSize.Y < 1 then return end
	local CanvasPosition = p7.Scroller.CanvasPosition
	local IsScrolledDown = p7:IsScrolledDown()
	
	for _, Value in pairs(p7.MessageObjectLog) do
		p7:UpdateMessageTextHeight(Value)
	end
	if IsScrolledDown then
		p7.Scroller.CanvasPosition = Vector2.new(0, (math.max(0, p7.Scroller.CanvasSize.Y.Offset - p7.Scroller.AbsoluteSize.Y)))
	else
		p7.Scroller.CanvasPosition = CanvasPosition
	end
end

function Module1.Clear(p8)
	for _, Value in pairs(p8.MessageObjectLog) do
		Value:Destroy()
	end
	p8.MessageObjectLog = {}
end

function Module1.SetCurrentChannelName(p9, CurrentChannelName)
	p9.CurrentChannelName = CurrentChannelName
end

function Module1:FadeOutBackground(_) end

function Module1:FadeInBackground(_) end

function Module1.FadeOutText(p9, p10)
	-- upvalues: CurveUtilModule (copy)
	for i = 1, #p9.MessageObjectLog do
		if p9.MessageObjectLog[i].FadeOutFunction then
			p9.MessageObjectLog[i].FadeOutFunction(p10, CurveUtilModule)
		end
	end
end

function Module1.FadeInText(p11, p12)
	-- upvalues: CurveUtilModule (copy)
	for i = 1, #p11.MessageObjectLog do
		if p11.MessageObjectLog[i].FadeInFunction then
			p11.MessageObjectLog[i].FadeInFunction(p12, CurveUtilModule)
		end
	end
end

function Module1.Update(p13, p14)
	-- upvalues: CurveUtilModule (copy)
	for i = 1, #p13.MessageObjectLog do
		if p13.MessageObjectLog[i].UpdateAnimFunction then
			p13.MessageObjectLog[i].UpdateAnimFunction(p14, CurveUtilModule)
		end
	end
end

function Module1.WaitUntilParentedCorrectly(p15)
	while not p15.GuiObject:IsDescendantOf(game:GetService("Players").LocalPlayer) do
		p15.GuiObject.AncestryChanged:wait()
	end
end

function Module.new()
	-- upvalues: Module1 (copy), CreateGuiObjects (copy)
	local MessageLogDisplay = setmetatable({}, Module1)
	MessageLogDisplay.Destroyed = false
	local GuiObjects, GuiObjects2, GuiObjects3 = CreateGuiObjects()
	MessageLogDisplay.GuiObject = GuiObjects
	MessageLogDisplay.Scroller = GuiObjects2
	MessageLogDisplay.Layout = GuiObjects3
	MessageLogDisplay.MessageObjectLog = {}
	MessageLogDisplay.Name = "MessageLogDisplay"
	MessageLogDisplay.GuiObject.Name = "Frame_" .. MessageLogDisplay.Name
	MessageLogDisplay.CurrentChannelName = ""
	MessageLogDisplay.GuiObject:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: MessageLogDisplay (copy)
		spawn(function()
			-- upvalues: MessageLogDisplay (upval)
			MessageLogDisplay:ReorderAllMessages()
		end)
	end)
	local IsScrolledDown = true
	MessageLogDisplay.Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		-- upvalues: MessageLogDisplay (copy), IsScrolledDown (ref)
		local AbsoluteContentSize = MessageLogDisplay.Layout.AbsoluteContentSize
		MessageLogDisplay.Scroller.CanvasSize = UDim2.new(0, 0, 0, AbsoluteContentSize.Y)
		
		if IsScrolledDown then
			MessageLogDisplay.Scroller.CanvasPosition = Vector2.new(0, AbsoluteContentSize.Y - MessageLogDisplay.Scroller.AbsoluteWindowSize.Y)
		end
	end)
	MessageLogDisplay.Scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		-- upvalues: IsScrolledDown (ref), MessageLogDisplay (copy)
		IsScrolledDown = MessageLogDisplay:IsScrolledDown()
	end)
	
	return MessageLogDisplay
end

return Module