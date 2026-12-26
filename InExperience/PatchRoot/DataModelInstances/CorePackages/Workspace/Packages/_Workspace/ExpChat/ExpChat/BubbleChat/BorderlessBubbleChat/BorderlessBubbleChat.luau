-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoactModule = require(Parent.Roact)
local ReactIsModule = require(Parent.ReactIs)
local OtterModule = require(Parent.Otter)
local MessageEffectModule = require(ExpChat.MessageEffects.MessageEffect)
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local GetSpringFromSettingsModule = require(BubbleChat.Helpers.getSpringFromSettings)
local SendBubbleChatRenderedTelemetryModule = require(BubbleChat.Helpers.sendBubbleChatRenderedTelemetry)
local GetBorderlessBubbleChatAnimationModule = require(BubbleChat.Helpers.getBorderlessBubbleChatAnimation)
local GetServerTimeNowMillisModule = require(BubbleChat.Helpers.getServerTimeNowMillis)
local List = { MessageEffectModule.BorderlessBubbleChat }

local function getScale(p1): number
	return if p1 then 0.75 else 1
end

local function combineTransparencies(p1: number, DistanceTransparency: number): number --[[ Line: 27 | Recovered 3 calls inlined by the compiler ]]
	return 1 - (1 - p1) * (1 - DistanceTransparency)
end

local BorderlessBubbleChat = RoactModule.Component:extend("BorderlessBubbleChat")
BorderlessBubbleChat.defaultProps = {
	text = "",
	timestamp = 0,
	isDistant = false,
	distanceTransparency = 0
}

function BorderlessBubbleChat.init(p1)
	-- upvalues: RoactModule (copy), OtterModule (copy), combineTransparencies (copy)
	p1.animation, p1.updateAnimation = RoactModule.createBinding(p1:getAnimation())
	p1.animationConnection = nil
	p1.transparency, p1.updateTransparency = RoactModule.createBinding(0)
	p1.transparencyMotor = OtterModule.createSingleMotor(0)
	p1.transparencyMotor:onStep(p1.updateTransparency)
	p1.animatedTransparency = RoactModule.joinBindings({ p1.transparency, p1.animation }):map(function(Entry): number
		-- upvalues: combineTransparencies (upval)
		return combineTransparencies(Entry[1], Entry[2].transparency)
	end)
	p1.textPosition = p1.animation:map(function(p2): UDim2
		return UDim2.new(0.5, 0, 1, p2.yOffset)
	end)
	p1.animationScale = p1.animation:map(function(p2)
		return p2.scale
	end)
end

function BorderlessBubbleChat.getAnimation(p1)
	-- upvalues: GetBorderlessBubbleChatAnimationModule (copy), GetServerTimeNowMillisModule (copy), UserGameSettings (copy)
	local BorderlessBubbleChatAnimationModule = GetBorderlessBubbleChatAnimationModule((GetServerTimeNowMillisModule() - p1.props.receivedAtMillis) / 1000)
	
	if UserGameSettings.ReducedMotion then
		BorderlessBubbleChatAnimationModule.scale = 1
		BorderlessBubbleChatAnimationModule.yOffset = 0
	end
	return BorderlessBubbleChatAnimationModule
end

function BorderlessBubbleChat.stopAnimating(p1)
	if p1.animationConnection then
		p1.animationConnection:Disconnect()
		p1.animationConnection = nil
	end
end

function BorderlessBubbleChat.render(p1)
	-- upvalues: SendBubbleChatRenderedTelemetryModule (copy), List (copy), ReactIsModule (copy), RoactModule (copy), getScale (copy), combineTransparencies (copy)
	if p1.props.textChatMessageInstance then
		SendBubbleChatRenderedTelemetryModule(p1.props.textChatMessageInstance, List)
	end
	local DistanceTransparency = p1.props.distanceTransparency
	local MapResult = if ReactIsModule.isBinding(DistanceTransparency) then RoactModule.joinBindings({ p1.animatedTransparency, DistanceTransparency }):map(function(Entry): number
		-- upvalues: combineTransparencies (upval)
		return combineTransparencies(Entry[1], Entry[2])
	end) else p1.animatedTransparency:map(function(A: number): number
		-- upvalues: DistanceTransparency (copy), combineTransparencies (upval)
		return combineTransparencies(A, DistanceTransparency)
	end)
	
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = p1.props.timestamp,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1),
		Size = UDim2.fromOffset(48, 48)
	}, {
		Scale = RoactModule.createElement("UIScale", {
			Scale = if ReactIsModule.isBinding(p1.props.isDistant) then p1.props.isDistant:map(getScale) elseif p1.props.isDistant then 0.75 else 1
		}),
		Text = RoactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			TextSize = 48,
			AutoLocalize = false,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = p1.textPosition,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
			Text = p1.props.text,
			TextTransparency = MapResult
		}, {
			AnimationScale = RoactModule.createElement("UIScale", { Scale = p1.animationScale })
		})
	})
end

function BorderlessBubbleChat.reportFadeOut(p1)
	if p1.props.onFadeOut then
		p1.props.onFadeOut(p1.props.messageId)
	end
end

function BorderlessBubbleChat.fadeOut(p1)
	-- upvalues: GetSpringFromSettingsModule (copy)
	if p1.isFadingOut then return end
	p1.isFadingOut = true
	
	if p1:getAnimation().isComplete then
		p1:reportFadeOut()
	else
		p1.transparencyMotor:onComplete(function()
			-- upvalues: p1 (copy)
			p1:reportFadeOut()
		end)
		p1.transparencyMotor:setGoal(GetSpringFromSettingsModule(p1.props.chatSettings, "transparency")(1))
	end
end

function BorderlessBubbleChat.didMount(p1)
	-- upvalues: RunService (copy)
	if not p1.animation:getValue().isComplete then
		p1.animationConnection = RunService.RenderStepped:Connect(function()
			-- upvalues: p1 (copy)
			local Animation = p1:getAnimation()
			p1.updateAnimation(Animation)
			
			if Animation.isComplete then
				p1:stopAnimating()
			end
		end)
	end
	if p1.props.fadingOut then
		p1:fadeOut()
	end
end

function BorderlessBubbleChat.didUpdate(p1)
	if p1.props.fadingOut then
		p1:fadeOut()
	end
end

function BorderlessBubbleChat.willUnmount(p1)
	p1:stopAnimating()
	p1.transparencyMotor:destroy()
end

return BorderlessBubbleChat