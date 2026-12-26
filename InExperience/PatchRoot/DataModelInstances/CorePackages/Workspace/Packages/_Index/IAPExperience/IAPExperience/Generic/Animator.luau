-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local Localization = require(Parent1.RobloxAppLocales).Localization
local LocaleProviderModule = require(Parent.Locale.LocaleProvider)
local LocalizationProvider = require(Parent1.Localization).LocalizationProvider
local RoactModule = require(Parent1.Roact)
local OtterModule = require(Parent1.Otter)
local ExtendResult = RoactModule.Component:extend(script.Name)
local Config = { dampingRatio = 1, frequency = 1.6 }

function ExtendResult.init(p1)
	-- upvalues: RoactModule (copy), OtterModule (copy), Config (copy)
	p1.state = { shouldRenderChildren = p1.props.shouldShow }
	local Binding, Binding2 = RoactModule.createBinding(1)
	p1.motor = OtterModule.createSingleMotor(1)
	p1.motor:start()
	p1.motor:onStep(Binding2)
	p1.animationProgress = Binding
	p1.motor:onComplete(function()
		-- upvalues: p1 (copy)
		local Props = p1.props
		
		if not Props.shouldShow then
			p1:setState({ shouldRenderChildren = false })
			
			if Props.onHidden ~= nil then
				Props.onHidden()
			end
		elseif Props.onShown ~= nil then
			Props.onShown()
		end
	end)
	local A: number = if p1.props.shouldShow then 0 else 1
	
	if p1.props.skipAnimation then
		p1.motor:setGoal(OtterModule.instant(A))
	else
		p1.motor:setGoal(OtterModule.spring(A, Config))
	end
end

function ExtendResult.didUpdate(p1, p2, _)
	-- upvalues: OtterModule (copy), Config (copy)
	local Props = p1.props
	
	if p2.shouldShow ~= Props.shouldShow then
		if Props.shouldShow then
			p1:setState({ shouldRenderChildren = Props.shouldShow })
		end
		local A: number = if p1.props.shouldShow then 0 else 1
		
		if p1.props.skipAnimation then
			p1.motor:setGoal(OtterModule.instant(A))
			
			return
		end
		p1.motor:setGoal(OtterModule.spring(A, Config))
	end
end

function ExtendResult.willUnmount(p1)
	p1.motor:destroy()
end

function ExtendResult.renderWithoutLocale(p1)
	-- upvalues: RoactModule (copy)
	local Props = p1.props
	
	if Props.shouldAnimate then
		return RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Position = p1.animationProgress:map(function(Scale: number): UDim2
				-- upvalues: Props (copy)
				if Props.animateDown then
					return UDim2.new(0, 0, -1 * Scale, 0)
				else
					return UDim2.new(0, 0, 1 * Scale, 0)
				end
			end),
			ZIndex = Props.ZIndex
		}, p1.state.shouldRenderChildren and Props.renderChildren() or nil)
	elseif Props.shouldShow then
		return Props.renderChildren()
	else
		return nil
	end
end

function ExtendResult.render(p1)
	-- upvalues: RoactModule (copy), LocaleProviderModule (copy), LocalizationService (copy), LocalizationProvider (copy), Localization (copy)
	return RoactModule.createElement(LocaleProviderModule, {
		locale = LocalizationService and LocalizationService.RobloxLocaleId
	}, {
		RoactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, { p1:renderWithoutLocale() })
	})
end

return ExtendResult