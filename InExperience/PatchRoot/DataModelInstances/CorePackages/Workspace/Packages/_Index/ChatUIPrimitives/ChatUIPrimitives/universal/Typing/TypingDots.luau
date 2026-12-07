local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local TypingDotsClockModule = require(script.Parent.typingDotsClock)
local UseReducedMotionModule = require(script.Parent.useReducedMotion)

local function _(p1: number, p2: number): number
	local v1 = (p1 / 1.2 - (p2 - 1) * 0.18) % 1
	
	return if v1 < 0.5 then math.sin(v1 * 2 * 3.141592653589793) else 0
end

local _ = function(p1: number, p2: number): number
	return (math.sin((p1 / 1.2 - (p2 - 1) * 0.18) * 2 * 3.141592653589793) + 1) / 2
end

local _ = function(p1: number): number
	return (math.max(2, (math.floor(p1 * 0.6))))
end

return ReactModule.memo(function(Frame)
	-- upvalues: TypingDotsClockModule (copy), UseReducedMotionModule (copy), ReactModule (copy)
	local UseTypingDotsClockResult = TypingDotsClockModule.useTypingDotsClock()
	local UseReducedMotionModuleResult = UseReducedMotionModule()
	local DotSize: number = Frame.dotSize
	local Largest = math.max(2, (math.floor(DotSize * 0.6)))
	local Ceiled = math.ceil(DotSize * 0.8)
	local HasStrokeColor: boolean = Frame.strokeColor ~= nil or Frame.strokeTransparency ~= nil
	local t = {}
	
	for i = 1, 3 do
		local Text = "Dot" .. i
		local CreateElementFunction = ReactModule.createElement
		local v1 = "Frame"
		local config = {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1),
			Size = UDim2.fromOffset(DotSize, DotSize),
			BackgroundColor3 = Frame.color,
			Position = if UseReducedMotionModuleResult then UDim2.new(0, (i - 1) * (DotSize + Largest), 1, 0) else UseTypingDotsClockResult:map(function(p1: number): UDim2
				-- upvalues: i (copy), DotSize (copy), Largest (copy), Ceiled (copy)
				local IRemainder = (p1 / 1.2 - (i - 1) * 0.18) % 1
				
				return UDim2.new(0, (i - 1) * (DotSize + Largest), 1, -math.round((if IRemainder < 0.5 then math.sin(IRemainder * 2 * 3.141592653589793) else 0) * Ceiled))
			end)
		}
		config.BackgroundTransparency = UseTypingDotsClockResult:map(function(p1: number): number
			-- upvalues: UseReducedMotionModuleResult (copy), i (copy)
			local SineRatio = nil
			if UseReducedMotionModuleResult then
				SineRatio = (math.sin((p1 / 1.2 - (i - 1) * 0.18) * 2 * 3.141592653589793) + 1) / 2
			else
				local IRemainder = (p1 / 1.2 - (i - 1) * 0.18) % 1
				SineRatio = if IRemainder < 0.5 then math.sin(IRemainder * 2 * 3.141592653589793) else 0
			end
			return (1 - SineRatio) * 0.55
		end)
		t[Text] = CreateElementFunction(v1, config, {
			Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			Stroke = if HasStrokeColor then ReactModule.createElement("UIStroke", {
				Color = Frame.strokeColor,
				Transparency = Frame.strokeTransparency
			}) else nil
		})
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(DotSize * 3 + Largest * 2, DotSize + Ceiled),
		LayoutOrder = Frame.LayoutOrder
	}, t)
end)