-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local TweenService = game:GetService("TweenService")
local PageLoadConfigModule = require(script.Parent.PageLoadConfig)
local Module = {}
Module.__index = Module

local function getRandomHighlightColor(): Color3
	return Color3.new(math.random() * 0.6 + 0.4, math.random() * 0.6 + 0.4, math.random() * 0.6 + 0.4)
end

function Module.new()
	-- upvalues: Module (copy)
	local Config = { originalProperties = {} }
	setmetatable(Config, Module)
	
	return Config
end

function Module:highlightComponent(Frame: Frame)
	-- upvalues: PageLoadConfigModule (copy), getRandomHighlightColor (copy), TweenService (copy)
	if self.originalProperties[Frame] then return end
	if Frame.BackgroundColor3 == PageLoadConfigModule.VISUAL_DEBUG.HIGHLIGHT_COLOR then return end
	local BackgroundTransparency: number = Frame.BackgroundTransparency
	local BorderSizePixel: number = Frame.BorderSizePixel
	self.originalProperties[Frame] = {
		backgroundColor = Frame.BackgroundColor3,
		backgroundTransparency = BackgroundTransparency,
		borderColor = Frame.BorderColor3,
		borderSize = BorderSizePixel
	}
	Frame.BackgroundColor3 = PageLoadConfigModule.VISUAL_DEBUG.HIGHLIGHT_COLOR or getRandomHighlightColor()
	
	if BackgroundTransparency >= 0.95 then
		Frame.BackgroundTransparency = 0.5
	else
		Frame.BackgroundTransparency = math.max(0.3, BackgroundTransparency - PageLoadConfigModule.VISUAL_DEBUG.TRANSPARENCY_REDUCTION)
	end
	Frame.BorderColor3 = PageLoadConfigModule.VISUAL_DEBUG.BORDER_COLOR
	Frame.BorderSizePixel = math.max(PageLoadConfigModule.VISUAL_DEBUG.MIN_BORDER_SIZE, BorderSizePixel)
	task.delay(PageLoadConfigModule.VISUAL_DEBUG.HIGHLIGHT_DURATION, function()
		-- upvalues: Frame (copy), self (copy), PageLoadConfigModule (upval), TweenService (upval)
		if Frame.Parent and self.originalProperties[Frame] then
			local OriginalProperty = self.originalProperties[Frame]
			local Tween = TweenService:Create(Frame, TweenInfo.new(PageLoadConfigModule.VISUAL_DEBUG.FADE_DURATION, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				BackgroundColor3 = PageLoadConfigModule.VISUAL_DEBUG.END_COLOR,
				BackgroundTransparency = OriginalProperty.backgroundTransparency * 0.9,
				BorderSizePixel = OriginalProperty.borderSize
			})
			Tween.Completed:Connect(function()
				-- upvalues: self (upval), Frame (upval)
				self.originalProperties[Frame] = nil
			end)
			Tween:Play()
		end
	end)
end

function Module:clearAllHighlights()
	for i, OriginalProperty in self.originalProperties do
		if i.Parent then
			i.BackgroundColor3 = OriginalProperty.backgroundColor
			i.BackgroundTransparency = OriginalProperty.backgroundTransparency
			i.BorderColor3 = OriginalProperty.borderColor
			i.BorderSizePixel = OriginalProperty.borderSize
		end
	end
	self.originalProperties = {}
end

function Module:destroy()
	self:clearAllHighlights()
end

return Module