local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ExpChat = script:FindFirstAncestor("ExpChat")
local ReactModule = require(ExpChat.Parent.React)
local BlankBubbleModule = require(script:FindFirstAncestor("BubbleChat").BlankBubble)
local _ = require(ExpChat.Stores.GetChatConfigurationStore.createChatConfigurationStore)
local _Vector2 = Vector2.new(28, 16)

local function _(p1: number, p2: number): number
	return 0.7 - (0.5 - math.cos((p1 / 1.2 - (p2 - 1) * 0.2) % 1 * 2 * 3.141592653589793) * 0.5) * 0.7
end

local function TypingDots(p1)
	-- upvalues: ReactModule (copy), UserGameSettings (copy), RunService (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: UserGameSettings (upval), RunService (upval), UseBindingResult2 (copy)
		if UserGameSettings.ReducedMotion then
			return nil
		else
			local ClockTime = os.clock()
			local HeartbeatConnection = RunService.Heartbeat:Connect(function()
				-- upvalues: UseBindingResult2 (upval), ClockTime (copy)
				UseBindingResult2(os.clock() - ClockTime)
			end)
			
			return function()
				-- upvalues: HeartbeatConnection (copy)
				HeartbeatConnection:Disconnect()
			end
		end
	end, {})
	local config = {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 5)
		})
	}
	
	for i = 1, 3 do
		config["Dot" .. i] = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			LayoutOrder = i,
			Size = UDim2.fromOffset(6, 6),
			BackgroundColor3 = p1.color,
			BackgroundTransparency = if UserGameSettings.ReducedMotion then 0 else UseBindingResult:map(function(p2: number): number
				-- upvalues: i (copy)
				return 0.7 - (0.5 - math.cos((p2 / 1.2 - (i - 1) * 0.2) % 1 * 2 * 3.141592653589793) * 0.5) * 0.7
			end)
		}, {
			Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
		})
	end
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, config)
end

return {
	TypingBubble = function(p2)
		-- upvalues: ReactModule (copy), TypingDots (copy), BlankBubbleModule (copy), _Vector2 (copy)
		local TextColor3 = p2.chatSettings.TextColor3
		
		return ReactModule.createElement(BlankBubbleModule, {
			chatSettings = p2.chatSettings,
			clientSettings = p2.clientSettings,
			renderInsert = ReactModule.useCallback(function()
				-- upvalues: ReactModule (upval), TypingDots (upval), TextColor3 (copy)
				return ReactModule.createElement(TypingDots, { color = TextColor3 })
			end, { TextColor3 }),
			insertSize = _Vector2,
			isDistant = p2.isDistant
		})
	end,
	getHeight = function(p2)
		-- upvalues: _Vector2 (copy)
		return _Vector2.Y + (p2.Padding or 0) * 2
	end
}