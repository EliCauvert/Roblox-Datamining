-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.0ms ]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Chat = game:GetService("Chat")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
while LocalPlayer == nil do
	Players.ChildAdded:wait()
	LocalPlayer = Players.LocalPlayer
end
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserShouldLocalizeGameChatBubble")
end)
local Result1 = Success and Result
local Result2_1 = nil
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserFixBubbleChatText")
end)
Result2_1 = Success1 and Result2
local Result3_1 = nil
local Success2, Result3 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserRoactBubbleChatBeta")
end)
Result3_1 = Success2 and Result3
local Result4_1 = nil
local Success3, Result4 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserPreventOldBubbleChatOverlap")
end)
Result4_1 = Success3 and Result4

local function getMessageLength(p1): number
	return utf8.len(utf8.nfcnormalize(p1))
end

local SourceSans = Enum.Font.SourceSans
local Size24 = Enum.FontSize.Size24
local LengthDelta = 128 - utf8.len(utf8.nfcnormalize("...")) - 1
local Config = { WHITE = "dub", BLUE = "blu", GREEN = "gre", RED = "red" }
local BubbleChat = Instance.new("ScreenGui")
BubbleChat.Name = "BubbleChat"
BubbleChat.ResetOnSpawn = false
BubbleChat.Parent = PlayerGui

local function lerpLength(p1, p2, p3)
	return p2 + (p3 - p2) * math.min(utf8.len(utf8.nfcnormalize(p1)) / 75, 1)
end

local function createFifo()
	local BindableEvent = Instance.new("BindableEvent")
	local Data = { data = {}, Emptied = BindableEvent.Event }
	
	function Data:Size(): number
		-- upvalues: Data (copy)
		return #Data.data
	end
	
	function Data:Empty(): boolean
		-- upvalues: Data (copy)
		return Data:Size() <= 0
	end
	
	function Data:PopFront()
		-- upvalues: Data (copy), BindableEvent (copy)
		table.remove(Data.data, 1)
		
		if Data:Empty() then
			BindableEvent:Fire()
		end
	end
	
	function Data:Front()
		-- upvalues: Data (copy)
		return Data.data[1]
	end
	
	function Data:Get(p1)
		-- upvalues: Data (copy)
		return Data.data[p1]
	end
	
	function Data:PushBack(p1)
		-- upvalues: Data (copy)
		table.insert(Data.data, p1)
	end
	
	function Data:GetData()
		-- upvalues: Data (copy)
		return Data.data
	end
	
	return Data
end

local function createCharacterChats()
	-- upvalues: createFifo (copy)
	return { Fifo = createFifo(), BillboardGui = nil }
end

local function createMap()
	-- upvalues: createFifo (copy)
	local Count = 0
	local Data = {
		data = {},
		Size = function(_)
			-- upvalues: Count (ref)
			return Count
		end
	}
	
	function Data:Erase(p1)
		-- upvalues: Data (copy), Count (ref)
		if Data.data[p1] then
			Count -= 1
		end
		Data.data[p1] = nil
	end
	
	function Data:Set(p1, p2)
		-- upvalues: Data (copy), Count (ref)
		Data.data[p1] = p2
		
		if p2 then
			Count += 1
		end
	end
	
	function Data:Get(p1)
		-- upvalues: Data (copy), createFifo (upval)
		if not p1 then return end
		if not Data.data[p1] then
			Data.data[p1] = { Fifo = createFifo(), BillboardGui = nil }
			local EmptiedConnection = nil
			EmptiedConnection = Data.data[p1].Fifo.Emptied:connect(function()
				-- upvalues: EmptiedConnection (ref), Data (upval), p1 (copy)
				EmptiedConnection:disconnect()
				Data:Erase(p1)
			end)
		end
		return Data.data[p1]
	end
	
	function Data:GetData()
		-- upvalues: Data (copy)
		return Data.data
	end
	
	return Data
end

local function createChatLine(Message, BubbleColor, IsLocalPlayer)
	local Data = {
		ComputeBubbleLifetime = function(_, Message, IsLocalPlayer): number
			return if IsLocalPlayer then 8 + 7 * math.min(utf8.len(utf8.nfcnormalize(Message)) / 75, 1) else 12 + 8 * math.min(utf8.len(utf8.nfcnormalize(Message)) / 75, 1)
		end,
		Origin = nil,
		RenderBubble = nil,
		Message = Message
	}
	Data.BubbleDieDelay = Data:ComputeBubbleLifetime(Message, IsLocalPlayer)
	Data.BubbleColor = BubbleColor
	Data.IsLocalPlayer = IsLocalPlayer
	
	return Data
end

local function createPlayerChatLine(Player, Message, IsLocalPlayer)
	-- upvalues: createChatLine (copy)
	local Dub = createChatLine(Message, "dub", IsLocalPlayer)
	
	if Player then
		Dub.User = Player.Name
		Dub.Origin = Player.Character
	end
	return Dub
end

local function createGameChatLine(Origin, Message, IsLocalPlayer, Blu) --[[ Line: 216 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: createChatLine (copy)
	local ChatLine = createChatLine(Message, Blu, IsLocalPlayer)
	ChatLine.Origin = Origin
	
	return ChatLine
end

function createChatBubbleMain(p1, SliceCenter)
	local ChatBubble = Instance.new("ImageLabel")
	ChatBubble.Name = "ChatBubble"
	ChatBubble.ScaleType = Enum.ScaleType.Slice
	ChatBubble.SliceCenter = SliceCenter
	ChatBubble.Image = "rbxasset://textures/" .. tostring(p1) .. ".png"
	ChatBubble.BackgroundTransparency = 1
	ChatBubble.BorderSizePixel = 0
	ChatBubble.Size = UDim2.new(1, 0, 1, 0)
	ChatBubble.Position = UDim2.new(0, 0, 0, 0)
	
	return ChatBubble
end

function createChatBubbleTail(Position, Size)
	local ChatBubbleTail = Instance.new("ImageLabel")
	ChatBubbleTail.Name = "ChatBubbleTail"
	ChatBubbleTail.Image = "rbxasset://textures/ui/dialog_tail.png"
	ChatBubbleTail.BackgroundTransparency = 1
	ChatBubbleTail.BorderSizePixel = 0
	ChatBubbleTail.Position = Position
	ChatBubbleTail.Size = Size
	
	return ChatBubbleTail
end

function createChatBubbleWithTail(p1, p2, p3, p4)
	local ChatBubbleMain = createChatBubbleMain(p1, p4)
	createChatBubbleTail(p2, p3).Parent = ChatBubbleMain
	
	return ChatBubbleMain
end

function createScaledChatBubbleWithTail(p1, XScale, p2, p3)
	local ChatBubbleMain = createChatBubbleMain(p1, p3)
	local ChatBubbleTailFrame = Instance.new("Frame")
	ChatBubbleTailFrame.Name = "ChatBubbleTailFrame"
	ChatBubbleTailFrame.BackgroundTransparency = 1
	ChatBubbleTailFrame.SizeConstraint = Enum.SizeConstraint.RelativeXX
	ChatBubbleTailFrame.Position = UDim2.new(0.5, 0, 1, 0)
	ChatBubbleTailFrame.Size = UDim2.new(XScale, 0, XScale, 0)
	ChatBubbleTailFrame.Parent = ChatBubbleMain
	createChatBubbleTail(p2, UDim2.new(1, 0, 0.5, 0)).Parent = ChatBubbleTailFrame
	
	return ChatBubbleMain
end

function createChatImposter(p1, p2, YScale)
	local DialogPlaceholder = Instance.new("ImageLabel")
	DialogPlaceholder.Name = "DialogPlaceholder"
	DialogPlaceholder.Image = "rbxasset://textures/" .. tostring(p1) .. ".png"
	DialogPlaceholder.BackgroundTransparency = 1
	DialogPlaceholder.BorderSizePixel = 0
	DialogPlaceholder.Position = UDim2.new(0, 0, -1.25, 0)
	DialogPlaceholder.Size = UDim2.new(1, 0, 1, 0)
	local DotDotDot = Instance.new("ImageLabel")
	DotDotDot.Name = "DotDotDot"
	DotDotDot.Image = "rbxasset://textures/" .. tostring(p2) .. ".png"
	DotDotDot.BackgroundTransparency = 1
	DotDotDot.BorderSizePixel = 0
	DotDotDot.Position = UDim2.new(0.001, 0, YScale, 0)
	DotDotDot.Size = UDim2.new(1, 0, 0.7, 0)
	DotDotDot.Parent = DialogPlaceholder
	
	return DialogPlaceholder
end

local Data = {
	ChatBubble = {},
	ChatBubbleWithTail = {},
	ScalingChatBubbleWithTail = {},
	CharacterSortedMsg = createMap()
}

local function initChatBubbleType(p1, p2, _, p3, p4)
	-- upvalues: Data (copy)
	Data.ChatBubble[p1] = createChatBubbleMain(p2, p4)
	Data.ChatBubbleWithTail[p1] = createChatBubbleWithTail(p2, UDim2.new(0.5, -14, 1, if p3 then -1 else 0), UDim2.new(0, 30, 0, 14), p4)
	Data.ScalingChatBubbleWithTail[p1] = createScaledChatBubbleWithTail(p2, 0.5, UDim2.new(-0.5, 0, 0, if p3 then -1 else 0), p4)
end

initChatBubbleType("dub", "ui/dialog_white", "ui/chatBubble_white_notify_bkg", false, Rect.new(5, 5, 15, 15))
initChatBubbleType("blu", "ui/dialog_blue", "ui/chatBubble_blue_notify_bkg", true, Rect.new(7, 7, 33, 33))
initChatBubbleType("red", "ui/dialog_red", "ui/chatBubble_red_notify_bkg", true, Rect.new(7, 7, 33, 33))
initChatBubbleType("gre", "ui/dialog_green", "ui/chatBubble_green_notify_bkg", true, Rect.new(7, 7, 33, 33))

function Data:SanitizeChatLine(Text: string): string
	-- upvalues: LengthDelta (copy)
	return if LengthDelta < utf8.len(utf8.nfcnormalize(Text)) then string.sub(Text, 1, utf8.offset(Text, LengthDelta + utf8.len(utf8.nfcnormalize("...")) + 1) - 1) else Text
end

local function createBillboardInstance(Adornee)
	-- upvalues: BubbleChat (copy), Data (copy)
	local Billboard = Instance.new("BillboardGui")
	Billboard.Adornee = Adornee
	Billboard.Size = UDim2.new(0, 400, 0, 250)
	Billboard.StudsOffset = Vector3.new(0, 1.5, 2)
	Billboard.Parent = BubbleChat
	local BillboardFrame = Instance.new("Frame")
	BillboardFrame.Name = "BillboardFrame"
	BillboardFrame.Size = UDim2.new(1, 0, 1, 0)
	BillboardFrame.Position = UDim2.new(0, 0, -0.5, 0)
	BillboardFrame.BackgroundTransparency = 1
	BillboardFrame.Parent = Billboard
	local ChildRemovedConnection = nil
	ChildRemovedConnection = BillboardFrame.ChildRemoved:connect(function()
		-- upvalues: BillboardFrame (copy), ChildRemovedConnection (ref), Billboard (copy)
		if #BillboardFrame:GetChildren() <= 1 then
			ChildRemovedConnection:disconnect()
			Billboard:Destroy()
		end
	end)
	Data:CreateSmallTalkBubble("dub").Parent = BillboardFrame
	
	return Billboard
end

function Data:CreateBillboardGuiHelper(Object, p1)
	-- upvalues: Data (copy), createBillboardInstance (copy)
	if Object and not Data.CharacterSortedMsg:Get(Object).BillboardGui then
		if not p1 and Object:IsA("BasePart") then
			local BillboardInstance = createBillboardInstance(Object)
			Data.CharacterSortedMsg:Get(Object).BillboardGui = BillboardInstance
			
			return
		end
		if Object:IsA("Model") then
			local Head = Object:FindFirstChild("Head")
			
			if Head and Head:IsA("BasePart") then
				local BillboardInstance = createBillboardInstance(Head)
				Data.CharacterSortedMsg:Get(Object).BillboardGui = BillboardInstance
			end
		end
	end
end

local function distanceToBubbleOrigin(PrimaryPart) --[[ Line: 373 | Recovered 1 call inlined by the compiler ]]
	return if PrimaryPart then (PrimaryPart.Position - game.Workspace.CurrentCamera.CoordinateFrame.Position).magnitude else 100000
end

local function isPartOfLocalPlayer(Object)
	-- upvalues: Players (copy)
	if not Object or not Players.LocalPlayer.Character then return end
	return Object:IsDescendantOf(Players.LocalPlayer.Character)
end

function Data:SetBillboardLODNear(p1)
	-- upvalues: Players (copy)
	local Adornee = p1.Adornee
	local IsDescendantOf = if Adornee and Players.LocalPlayer.Character then Adornee:IsDescendantOf(Players.LocalPlayer.Character) else nil
	p1.Size = UDim2.new(0, 400, 0, 250)
	p1.StudsOffset = Vector3.new(0, if IsDescendantOf then 1.5 else 2.5, if IsDescendantOf then 2 else 0.1)
	p1.Enabled = true
	local Children = p1.BillboardFrame:GetChildren()
	
	for i = 1, #Children do
		Children[i].Visible = true
	end
	p1.BillboardFrame.SmallTalkBubble.Visible = false
end

function Data:SetBillboardLODDistant(p2)
	-- upvalues: Players (copy)
	local Adornee = p2.Adornee
	local IsDescendantOf = if Adornee and Players.LocalPlayer.Character then Adornee:IsDescendantOf(Players.LocalPlayer.Character) else nil
	p2.Size = UDim2.new(4, 0, 3, 0)
	p2.StudsOffset = Vector3.new(0, 3, if IsDescendantOf then 2 else 0.1)
	p2.Enabled = true
	local Children = p2.BillboardFrame:GetChildren()
	
	for i = 1, #Children do
		Children[i].Visible = false
	end
	p2.BillboardFrame.SmallTalkBubble.Visible = true
end

function Data:SetBillboardLODVeryFar(p3)
	p3.Enabled = false
end

function Data:SetBillboardGuiLOD(BillboardGui, Model: Model)
	-- upvalues: Data (copy), distanceToBubbleOrigin (copy)
	if not Model then return end
	if Model:IsA("Model") then
		local Head = Model:FindFirstChild("Head")
		
		if Head then
			Model = Head
		else
			Model = Model.PrimaryPart
		end
	end
	local DistanceToBubbleOriginResult = distanceToBubbleOrigin(Model)
	
	if DistanceToBubbleOriginResult < 65 then
		Data:SetBillboardLODNear(BillboardGui)
		
		return
	end
	if DistanceToBubbleOriginResult >= 65 and DistanceToBubbleOriginResult < 100 then
		Data:SetBillboardLODDistant(BillboardGui)
	else
		Data:SetBillboardLODVeryFar(BillboardGui)
	end
end

function Data:CameraCFrameChanged()
	-- upvalues: Data (copy)
	for i, Entry in pairs(Data.CharacterSortedMsg:GetData()) do
		local BillboardGui = Entry.BillboardGui
		
		if BillboardGui then
			Data:SetBillboardGuiLOD(BillboardGui, i)
		end
	end
end

function Data:CreateBubbleText(Text, AutoLocalize)
	-- upvalues: Result2_1 (ref), SourceSans (copy), Size24 (copy)
	local BubbleText = Instance.new("TextLabel")
	BubbleText.Name = "BubbleText"
	BubbleText.BackgroundTransparency = 1
	
	if Result2_1 then
		BubbleText.Size = UDim2.fromScale(1, 1)
	else
		BubbleText.Position = UDim2.new(0, 15, 0, 0)
		BubbleText.Size = UDim2.new(1, -30, 1, 0)
	end
	BubbleText.Font = SourceSans
	BubbleText.ClipsDescendants = true
	BubbleText.TextWrapped = true
	BubbleText.FontSize = Size24
	BubbleText.Text = Text
	BubbleText.Visible = false
	BubbleText.AutoLocalize = AutoLocalize
	
	if Result2_1 then
		local Padding = Instance.new("UIPadding")
		Padding.PaddingTop = UDim.new(0, 12)
		Padding.PaddingRight = UDim.new(0, 12)
		Padding.PaddingBottom = UDim.new(0, 12)
		Padding.PaddingLeft = UDim.new(0, 12)
		Padding.Parent = BubbleText
	end
	return BubbleText
end

function Data:CreateSmallTalkBubble(p3)
	-- upvalues: Data (copy)
	local SmallTalkBubble = Data.ScalingChatBubbleWithTail[p3]:Clone()
	SmallTalkBubble.Name = "SmallTalkBubble"
	SmallTalkBubble.AnchorPoint = Vector2.new(0, 0.5)
	SmallTalkBubble.Position = UDim2.new(0, 0, 0.5, 0)
	SmallTalkBubble.Visible = false
	local Label = Data:CreateBubbleText("...")
	Label.TextScaled = true
	Label.TextWrapped = false
	Label.Visible = true
	Label.Parent = SmallTalkBubble
	
	return SmallTalkBubble
end

function Data:UpdateChatLinesForOrigin(Origin, A: number)
	-- upvalues: Data (copy)
	local Fifo = Data.CharacterSortedMsg:Get(Origin).Fifo
	local SizeResult: number = Fifo:Size()
	local Data1 = Fifo:GetData()
	
	if #Data1 <= 1 then return end
	for i = #Data1 - 1, 1, -1 do
		local RenderBubble = Data1[i].RenderBubble
		
		if not RenderBubble then break end
		if SizeResult - i + 1 > 1 then
			local ChatBubbleTail = RenderBubble:FindFirstChild("ChatBubbleTail")
			
			if ChatBubbleTail then
				ChatBubbleTail:Destroy()
			end
			local BubbleText = RenderBubble:FindFirstChild("BubbleText")
			
			if BubbleText then
				BubbleText.TextTransparency = 0.5
			end
		end
		RenderBubble:TweenPosition(UDim2.new(RenderBubble.Position.X.Scale, RenderBubble.Position.X.Offset, 1, A - RenderBubble.Size.Y.Offset - 14), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 0.1, true)
		A = A - RenderBubble.Size.Y.Offset - 14
	end
end

function Data:DestroyBubble(p3, Frame)
	if not p3 then return end
	if p3:Empty() then return end
	local RenderBubble = p3:Front().RenderBubble
	
	if RenderBubble then
		spawn(function()
			-- upvalues: p3 (copy), Frame (copy), RenderBubble (ref)
			while p3:Front().RenderBubble ~= Frame do
				wait()
			end
			RenderBubble = p3:Front().RenderBubble
			local BubbleText = RenderBubble:FindFirstChild("BubbleText")
			local ChatBubbleTail = RenderBubble:FindFirstChild("ChatBubbleTail")
			while RenderBubble and RenderBubble.ImageTransparency < 1 do
				local Elapsed: number = wait()
				
				if not RenderBubble then continue end
				local ScaledElapsed = Elapsed * 1.5
				RenderBubble.ImageTransparency += ScaledElapsed
				
				if BubbleText then
					BubbleText.TextTransparency += ScaledElapsed
				end
				if ChatBubbleTail then
					ChatBubbleTail.ImageTransparency += ScaledElapsed
				end
			end
			if RenderBubble then
				RenderBubble:Destroy()
				p3:PopFront()
			end
		end)
	else
		p3:PopFront()
	end
end

function Data:CreateChatLineRender(Origin, p4, p5, Fifo, AutoLocalize)
	-- upvalues: Data (copy), TextService (copy), SourceSans (copy), Result2_1 (ref)
	if not Origin then return end
	if not Data.CharacterSortedMsg:Get(Origin).BillboardGui then
		Data:CreateBillboardGuiHelper(Origin, p5)
	end
	local BillboardGui = Data.CharacterSortedMsg:Get(Origin).BillboardGui
	
	if BillboardGui then
		local Copy = Data.ChatBubbleWithTail[p4.BubbleColor]:Clone()
		Copy.Visible = false
		local BubbleText = Data:CreateBubbleText(p4.Message, AutoLocalize)
		BubbleText.Parent = Copy
		Copy.Parent = BillboardGui.BillboardFrame
		p4.RenderBubble = Copy
		local TextSize = TextService:GetTextSize(BubbleText.Text, 24, SourceSans, Vector2.new(400, 250))
		local YRatio = TextSize.Y / 24
		
		if Result2_1 then
			local CeiledX = math.ceil(TextSize.X + 24)
			local YOffset = YRatio * 34
			Copy.Size = UDim2.fromOffset(0, 0)
			Copy.Position = UDim2.fromScale(0.5, 1)
			Copy:TweenSizeAndPosition(UDim2.fromOffset(CeiledX, YOffset), UDim2.new(0.5, -CeiledX / 2, 1, -YOffset), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.1, true, function()
				-- upvalues: BubbleText (copy)
				BubbleText.Visible = true
			end)
			Data:SetBillboardGuiLOD(BillboardGui, p4.Origin)
			Data:UpdateChatLinesForOrigin(p4.Origin, -YOffset)
		else
			local Largest = math.max((TextSize.X + 30) / 400, 0.1)
			Copy.Size = UDim2.new(0, 0, 0, 0)
			Copy.Position = UDim2.new(0.5, 0, 1, 0)
			local YOffset1 = YRatio * 34
			Copy:TweenSizeAndPosition(UDim2.new(Largest, 0, 0, YOffset1), UDim2.new((1 - Largest) / 2, 0, 1, -YOffset1), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.1, true, function()
				-- upvalues: BubbleText (copy)
				BubbleText.Visible = true
			end)
			Data:SetBillboardGuiLOD(BillboardGui, p4.Origin)
			Data:UpdateChatLinesForOrigin(p4.Origin, -YOffset1)
		end
		delay(p4.BubbleDieDelay, function()
			-- upvalues: Data (upval), Fifo (copy), Copy (copy)
			Data:DestroyBubble(Fifo, Copy)
		end)
	end
end

function Data:OnPlayerChatMessage(Player: Player, Message, _)
	-- upvalues: Data (copy), Players (copy), createChatLine (copy), Config (copy)
	if not Data:BubbleChatEnabled() then return end
	local LocalPlayer = Players.LocalPlayer
	local ChatLine = createChatLine(Data:SanitizeChatLine(Message), Config.WHITE, not (LocalPlayer ~= nil and Player ~= LocalPlayer))
	
	if Player then
		ChatLine.User = Player.Name
		ChatLine.Origin = Player.Character
	end
	if Player and ChatLine.Origin then
		local Fifo = Data.CharacterSortedMsg:Get(ChatLine.Origin).Fifo
		Fifo:PushBack(ChatLine)
		Data:CreateChatLineRender(Player.Character, ChatLine, true, Fifo, false)
	end
end

function Data:OnGameChatMessage(Origin, p4, ChatColor)
	-- upvalues: Result3_1 (ref), Result4_1 (ref), Chat (copy), Players (copy), Data (copy), createChatLine (copy), Result1 (copy), createGameChatLine (copy)
	if Result3_1 or Result4_1 and Chat.BubbleChatEnabled then return end
	local LocalPlayer = Players.LocalPlayer
	local GameChatLine = createGameChatLine(Origin, Data:SanitizeChatLine(p4), not (LocalPlayer ~= nil and LocalPlayer.Character ~= Origin), if ChatColor == Enum.ChatColor.Blue then "blu" elseif ChatColor == Enum.ChatColor.Green then "gre" elseif ChatColor == Enum.ChatColor.Red then "red" else "dub")
	Data.CharacterSortedMsg:Get(GameChatLine.Origin).Fifo:PushBack(GameChatLine)
	
	if Result1 then
		Data:CreateChatLineRender(Origin, GameChatLine, false, Data.CharacterSortedMsg:Get(GameChatLine.Origin).Fifo, true)
	else
		Data:CreateChatLineRender(Origin, GameChatLine, false, Data.CharacterSortedMsg:Get(GameChatLine.Origin).Fifo, false)
	end
end

function Data:BubbleChatEnabled()
	-- upvalues: Result3_1 (ref), Result4_1 (ref), Chat (copy), Players (copy)
	if Result3_1 or Result4_1 and Chat.BubbleChatEnabled then
		return false
	end
	local ClientChatModules = Chat:FindFirstChild("ClientChatModules")
	
	if ClientChatModules then
		local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")
		
		if ChatSettings then
			local Module = require(ChatSettings)
			
			if Module.BubbleChatEnabled ~= nil then
				return Module.BubbleChatEnabled
			end
		end
	end
	return Players.BubbleChat
end

function Data:ShowOwnFilteredMessage()
	-- upvalues: Chat (copy)
	local ClientChatModules = Chat:FindFirstChild("ClientChatModules")
	
	if ClientChatModules then
		local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")
		
		if ChatSettings then
			return require(ChatSettings).ShowUserOwnFilteredMessage
		end
	end
	return false
end

function findPlayer(Name)
	-- upvalues: Players (copy)
	for _, Player in pairs(Players:GetPlayers()) do
		if Player.Name == Name then
			return Player
		end
	end
end

Chat.Chatted:connect(function(Message, Recipient, ChatColor)
	-- upvalues: Data (copy)
	Data:OnGameChatMessage(Message, Recipient, ChatColor)
end)
local Connection = if game.Workspace.CurrentCamera then game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function(_)
	-- upvalues: Data (copy)
	Data:CameraCFrameChanged()
end) else nil
game.Workspace.Changed:Connect(function(Property)
	-- upvalues: Connection (ref), Data (copy)
	if Property == "CurrentCamera" then
		if Connection then
			Connection:disconnect()
		end
		if game.Workspace.CurrentCamera then
			Connection = game.Workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function(_)
				-- upvalues: Data (upval)
				Data:CameraCFrameChanged()
			end)
		end
	end
end)
local List = nil

function getAllowedMessageTypes()
	-- upvalues: List (ref), Chat (copy)
	if List then
		return List
	end
	local ClientChatModules = Chat:FindFirstChild("ClientChatModules")
	
	if not ClientChatModules then
		return { "Message", "Whisper" }
	end
	local ChatSettings = ClientChatModules:FindFirstChild("ChatSettings")
	
	if ChatSettings then
		local Module = require(ChatSettings)
		
		if Module.BubbleChatMessageTypes then
			List = Module.BubbleChatMessageTypes
			
			return List
		end
	end
	local ChatConstants = ClientChatModules:FindFirstChild("ChatConstants")
	
	if ChatConstants then
		local Module = require(ChatConstants)
		List = { Module.MessageTypeDefault, Module.MessageTypeWhisper }
	end
	return List
end

function checkAllowedMessageType(p4): boolean
	local AllowedMessageTypes = getAllowedMessageTypes()
	
	for i = 1, #AllowedMessageTypes do
		if AllowedMessageTypes[i] == p4.MessageType then
			return true
		end
	end
	return false
end

local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
local OnMessageDoneFiltering = DefaultChatSystemChatEvents:WaitForChild("OnMessageDoneFiltering")
DefaultChatSystemChatEvents:WaitForChild("OnNewMessage").OnClientEvent:connect(function(p5, _)
	-- upvalues: LocalPlayer (ref), Data (copy)
	if not checkAllowedMessageType(p5) then return end
	local Player = findPlayer(p5.FromSpeaker)
	
	if not Player then return end
	if p5.IsFiltered and p5.FromSpeaker ~= LocalPlayer.Name or p5.FromSpeaker == LocalPlayer.Name and not Data:ShowOwnFilteredMessage() then
		Data:OnPlayerChatMessage(Player, p5.Message, nil)
	end
end)
OnMessageDoneFiltering.OnClientEvent:connect(function(p5, _)
	-- upvalues: LocalPlayer (ref), Data (copy)
	if not checkAllowedMessageType(p5) then return end
	local Player = findPlayer(p5.FromSpeaker)
	
	if not Player then return end
	if p5.FromSpeaker ~= LocalPlayer.Name or Data:ShowOwnFilteredMessage() then
		Data:OnPlayerChatMessage(Player, p5.Message, nil)
	end
end)