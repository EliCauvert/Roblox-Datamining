-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script.Parent.Parent
local GetFFlagTextChatEnableUniverseChatTabsFunction = require(Parent.ExpChatShared).Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetFFlagExpChatProtectedChatInternalAPIsFunction = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs

return function()
	-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy)
	local CoreGui = game:GetService("CoreGui")
	local TextChatService = game:GetService("TextChatService")
	local ExpChatDebuggerIncomingMessageEventEngineFeature = game:GetEngineFeature("ExpChatDebuggerIncomingMessageEvent")
	local ExpChatDebugGlobalChat = game:DefineFastFlag("ExpChatDebugGlobalChat", false)
	local ExperienceChatDebug = Instance.new("ScreenGui")
	ExperienceChatDebug.Name = "ExperienceChatDebug"
	ExperienceChatDebug.ResetOnSpawn = false
	ExperienceChatDebug.DisplayOrder = -1
	ExperienceChatDebug.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local Index = 7
	local List = {
		{
			vertical = Enum.VerticalAlignment.Top,
			horizontal = Enum.HorizontalAlignment.Left
		},
		{
			vertical = Enum.VerticalAlignment.Top,
			horizontal = Enum.HorizontalAlignment.Center
		},
		{
			vertical = Enum.VerticalAlignment.Top,
			horizontal = Enum.HorizontalAlignment.Right
		},
		{
			vertical = Enum.VerticalAlignment.Center,
			horizontal = Enum.HorizontalAlignment.Left
		},
		{
			vertical = Enum.VerticalAlignment.Center,
			horizontal = Enum.HorizontalAlignment.Center
		},
		{
			vertical = Enum.VerticalAlignment.Center,
			horizontal = Enum.HorizontalAlignment.Right
		},
		{
			vertical = Enum.VerticalAlignment.Bottom,
			horizontal = Enum.HorizontalAlignment.Left
		},
		{
			vertical = Enum.VerticalAlignment.Bottom,
			horizontal = Enum.HorizontalAlignment.Center
		},
		{
			vertical = Enum.VerticalAlignment.Bottom,
			horizontal = Enum.HorizontalAlignment.Right
		}
	}
	local List1 = {}
	local ListLayout = Instance.new("UIListLayout")
	ListLayout.Parent = ExperienceChatDebug
	
	local function updateContainerLayout() --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: List (copy), Index (ref), ListLayout (copy)
		local Item = List[Index]
		ListLayout.VerticalAlignment = Item.vertical
		ListLayout.HorizontalAlignment = Item.horizontal
	end
	
	updateContainerLayout()
	local ImageButton = Instance.new("ImageButton")
	ImageButton.AutomaticSize = Enum.AutomaticSize.XY
	ImageButton.Size = UDim2.new(0, 200, 0, 20)
	ImageButton.BackgroundTransparency = 0.3
	ImageButton.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
	ImageButton.Parent = ExperienceChatDebug
	ImageButton.Activated:Connect(function()
		-- upvalues: Index (ref), List (copy), ListLayout (copy), updateContainerLayout (copy)
		Index += 1
		
		if #List < Index then
			Index = 1
		end
		updateContainerLayout()
	end)
	
	local function clearEntries()
		-- upvalues: List1 (ref)
		for _, Value in List1 do
			Value:Destroy()
		end
		List1 = {}
	end
	
	ImageButton.MouseButton2Click:Connect(clearEntries)
	ImageButton.TouchLongPress:Connect(clearEntries)
	local ListLayout1 = Instance.new("UIListLayout")
	ListLayout1.VerticalAlignment = Enum.VerticalAlignment.Bottom
	ListLayout1.Parent = ImageButton
	
	local function addEntryToContainer(Text, BackgroundColor3, BackgroundTransparency)
		-- upvalues: List1 (ref), ImageButton (copy)
		if #List1 > 10 then
			local Removed = table.remove(List1, 1)
			
			if Removed then
				Removed:Destroy()
			end
		end
		local Label = Instance.new("TextLabel")
		Label.AutomaticSize = Enum.AutomaticSize.X
		Label.BackgroundTransparency = BackgroundTransparency
		Label.BackgroundColor3 = BackgroundColor3
		Label.TextColor3 = Color3.fromRGB(255, 255, 255)
		Label.Text = Text
		Label.RichText = true
		Label.TextTruncate = Enum.TextTruncate.AtEnd
		Label.TextYAlignment = Enum.TextYAlignment.Top
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.TextSize = 16
		Label.FontFace = Font.fromEnum(Enum.Font.RobotoMono)
		Label.Size = UDim2.new(0, 0, 0, 18)
		Label.Parent = ImageButton
		table.insert(List1, Label)
	end
	
	local Character = utf8.char(128227)
	local Character1 = utf8.char(128229)
	
	local function formatEntry(TextChatMessage, Str)
		-- upvalues: Character (copy), Character1 (copy), GetFFlagExpChatProtectedChatInternalAPIsFunction (upval), addEntryToContainer (copy)
		local SentName: string = if TextChatMessage.Status == Enum.TextChatMessageStatus.Sending then `{Character} Sent` else `{Character1} Rec.`
		local RBXGlobal = if Str == "Global" then "RBXGlobal" elseif TextChatMessage.TextChannel and Str == "Local" then TextChatMessage.TextChannel.Name else "Unknown"
		local IsNotStatusMatch: boolean = TextChatMessage.Status ~= Enum.TextChatMessageStatus.Success and TextChatMessage.Status ~= Enum.TextChatMessageStatus.Sending
		local Text: string = if IsNotStatusMatch then `({TextChatMessage.Status.Name})` else ""
		local _Color3: Color3 = if IsNotStatusMatch then Color3.fromRGB(255, 0, 0) else Color3.fromRGB(32, 32, 32)
		addEntryToContainer(`{SentName} [{RBXGlobal}{if TextChatMessage.TextChannel and TextChatMessage.TextChannel.DirectChatRequester then " <font color='#00E344'>(Direct)</font>" else ""}] {if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessage.TextInternal else TextChatMessage.Text} {Text}`, _Color3, if IsNotStatusMatch then 0.5 else 1)
	end
	
	if ExpChatDebuggerIncomingMessageEventEngineFeature then
		TextChatService.OnIncomingMessageEvent:Connect(function(TextChatMessage)
			-- upvalues: formatEntry (copy)
			formatEntry(TextChatMessage, "Local")
		end)
	else
		TextChatService.MessageReceived:Connect(function(TextChatMessage)
			-- upvalues: formatEntry (copy)
			formatEntry(TextChatMessage, "Local")
		end)
		TextChatService.SendingMessage:Connect(function(TextChatMessage)
			-- upvalues: formatEntry (copy)
			formatEntry(TextChatMessage, "Local")
		end)
	end
	if GetFFlagTextChatEnableUniverseChatTabsFunction() and ExpChatDebugGlobalChat then
		TextChatService.UniverseChatMessageReceived:Connect(function(TextChatMessage)
			-- upvalues: formatEntry (copy)
			formatEntry(TextChatMessage, "Global")
		end)
	end
	ExperienceChatDebug.Parent = CoreGui
end