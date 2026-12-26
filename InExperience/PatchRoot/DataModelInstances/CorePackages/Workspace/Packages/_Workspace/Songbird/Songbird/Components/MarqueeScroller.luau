-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local RunService = game:GetService("RunService")
local CryoModule = require(Songbird.Parent.Cryo)
local FoundationModule = require(Songbird.Parent.Foundation)
local ReactModule = require(Songbird.Parent.React)
local ReactUtilsModule = require(Songbird.Parent.ReactUtils)
local UseCallbackFunction = ReactModule.useCallback
local UseBindingFunction = ReactModule.useBinding
local UseStateFunction = ReactModule.useState
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local Data = { speed = 20, direction = Enum.TextDirection.LeftToRight }

local function calculateInstances(X, X1): number --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	if X == 0 then
		return 2
	else
		local Largest = math.max(math.ceil(X1 / X) + 1, 2)
		
		return if Largest == Largest then Largest else 2
	end
end

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseTokensFunction (copy), UseBindingFunction (copy), UseStateFunction (copy), UseCallbackFunction (copy), ReactModule (copy), FoundationModule (copy), UseEventConnectionFunction (copy), RunService (copy), calculateInstances (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseTokensResult = UseTokensFunction()
	local Padding = if JoinResult.padding then JoinResult.padding else UseTokensResult.Margin.Large
	local IsDirectionMatch = JoinResult.direction == Enum.TextDirection.LeftToRight
	local UseBindingResult, UseBindingResult2 = UseBindingFunction(0)
	local UseStateResult, UseStateResult2 = UseStateFunction(Vector2.new(math.huge, math.huge))
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(Vector2.new(math.huge, math.huge))
	local NewX = UseStateResult.X + Padding
	local UseCallbackResult = UseCallbackFunction(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local UseCallbackResult1 = UseCallbackFunction(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize)
	end, {})
	local T = {}
	local X = UseStateResult.X
	local X1 = UseStateResult1.X
	local Instances: number = calculateInstances(X, X1)
	for i = 1, Instances do
		local CreateElementFunction = ReactModule.createElement
		local View = FoundationModule.View
		local Data1 = {
			tag = "auto-xy",
			onAbsoluteSizeChanged = if i == 1 then UseCallbackResult else nil
		}
		Data1.LayoutOrder = i
		T[`Content{i}`] = CreateElementFunction(View, Data1, JoinResult.children)
	end
	UseEventConnectionFunction(RunService.Heartbeat, function(Scale)
		-- upvalues: JoinResult (copy), UseBindingResult (copy), NewX (copy), UseBindingResult2 (copy)
		if JoinResult.speed > 0 then
			local NewValue = UseBindingResult:getValue() + JoinResult.speed * Scale
			
			if NewX <= NewValue then
				NewValue -= NewX
			end
			UseBindingResult2(NewValue)
		end
	end, { JoinResult.speed, NewX })
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full auto-y clip",
		onAbsoluteSizeChanged = UseCallbackResult1,
		LayoutOrder = JoinResult.LayoutOrder
	}, {
		Scroller = ReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy row data-testid=scroller",
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, Padding)
			},
			Position = UseBindingResult:map(function(XOffset: number): UDim2
				-- upvalues: IsDirectionMatch (copy)
				if IsDirectionMatch then
					return UDim2.new(0, XOffset * -1, 0, 0)
				else
					return UDim2.new(-1, XOffset, 0, 0)
				end
			end)
		}, T)
	})
end