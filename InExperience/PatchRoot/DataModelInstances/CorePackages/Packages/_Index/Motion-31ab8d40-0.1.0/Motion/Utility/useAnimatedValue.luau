-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local ReactModule = require(Parent2.React)
local ReactOtterModule = require(Parent2.ReactOtter)
local Preset = require(Parent.TimingConfigs).presets[require(Parent1.Enums.TransitionPreset).Default]
local _ = require(Parent1.Types)

local function validateNumber(p1, p2)
	return if type(p1) == "number" then p1 else p2 or 0
end

return function(Vector)
	-- upvalues: ReactModule (copy), ReactOtterModule (copy), Preset (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(...)
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current ~= nil then
			if type(UseRefResult.current) == "function" then
				UseRefResult.current(...)
				
				return
			end
			if UseRefResult.current._isMockFunction then
				UseRefResult.current(...)
			end
		end
	end, { UseRefResult })
	
	if typeof(Vector) == "table" and Vector.Color3 and Vector.Transparency then
		local UseAnimatedBindingFunction = ReactOtterModule.useAnimatedBinding
		local R = Vector.Color3.R
		local R1 = if type(R) == "number" then R else 0
		local G = Vector.Color3.G
		local G1 = if type(G) == "number" then G else 0
		local B = Vector.Color3.B
		local B1 = if type(B) == "number" then B else 0
		local Transparency = Vector.Transparency
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = UseAnimatedBindingFunction({
			r = R1,
			g = G1,
			b = B1,
			Transparency = if type(Transparency) == "number" then Transparency else 0
		}, UseResult)
		
		return UseAnimatedBindingResult:map(function(p1)
			return {
				Color3 = Color3.new(p1.r, p1.g, p1.b),
				Transparency = p1.Transparency
			}
		end), function(p1, p2)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval)
			if typeof(p1) == "table" and p1.Color3 and p1.Transparency ~= nil then
				UseRefResult.current = p2 and p2.onComplete or nil
				local Data = if p2 then {
					duration = p2.duration or Preset.duration,
					easingStyle = p2.easingStyle
				} else nil
				local EaseFunction2 = ReactOtterModule.ease
				local R = p1.Color3.R
				local R1 = if type(R) == "number" then R else 0
				local EaseFunction1 = ReactOtterModule.ease
				local G = p1.Color3.G
				local G1 = if type(G) == "number" then G else 0
				local EaseFunction = ReactOtterModule.ease
				local B = p1.Color3.B
				local B1 = if type(B) == "number" then B else 0
				local Transparency = p1.Transparency
				UseAnimatedBindingResult2({
					r = EaseFunction2(R1, Data),
					g = EaseFunction1(G1, Data),
					b = EaseFunction(B1, Data),
					Transparency = ReactOtterModule.ease(if type(Transparency) == "number" then Transparency else 0, Data)
				})
			else
				warn("Expected target to be a table with Color3 and Transparency fields")
			end
		end
	elseif typeof(Vector) == "UDim" then
		local UseAnimatedBindingFunction1 = ReactOtterModule.useAnimatedBinding
		local Scale = Vector.Scale
		local Scale1 = if type(Scale) == "number" then Scale else 0
		local Offset = Vector.Offset
		local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = UseAnimatedBindingFunction1({
			scale = Scale1,
			offset = if type(Offset) == "number" then Offset else 0
		}, UseResult)
		
		return UseAnimatedBindingResult1:map(function(p1): UDim
			return UDim.new(p1.scale, p1.offset)
		end), function(p1, p2)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2_1 (copy), ReactOtterModule (upval)
			if not p1 then return end
			if typeof(p1) == "UDim" then
				UseRefResult.current = p2 and p2.onComplete or nil
				local Data = if p2 then {
					duration = p2.duration or Preset.duration,
					easingStyle = p2.easingStyle
				} else nil
				local EaseFunction = ReactOtterModule.ease
				local Scale = p1.Scale
				local Scale1 = if type(Scale) == "number" then Scale else 0
				local Offset = p1.Offset
				UseAnimatedBindingResult2_1({
					scale = EaseFunction(Scale1, Data),
					offset = ReactOtterModule.ease(if type(Offset) == "number" then Offset else 0, Data)
				})
			else
				warn("Expected UDim target but got", (typeof(p1)))
			end
		end
	elseif typeof(Vector) == "UDim2" then
		local UseAnimatedBindingFunction3 = ReactOtterModule.useAnimatedBinding
		local Scale = Vector.X.Scale
		local Scale2 = if type(Scale) == "number" then Scale else 0
		local Offset = Vector.X.Offset
		local Offset1 = if type(Offset) == "number" then Offset else 0
		local Scale3 = Vector.Y.Scale
		local Scale31 = if type(Scale3) == "number" then Scale3 else 0
		local Offset2 = Vector.Y.Offset
		local UseAnimatedBindingResult3, UseAnimatedBindingResult2_2 = UseAnimatedBindingFunction3({
			xScale = Scale2,
			xOffset = Offset1,
			yScale = Scale31,
			yOffset = if type(Offset2) == "number" then Offset2 else 0
		}, UseResult)
		
		return UseAnimatedBindingResult3:map(function(p1): UDim2
			return UDim2.new(p1.xScale, p1.xOffset, p1.yScale, p1.yOffset)
		end), function(Vector, p1)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2_2 (copy), ReactOtterModule (upval)
			if not Vector then return end
			if typeof(Vector) == "UDim2" then
				UseRefResult.current = p1 and p1.onComplete or nil
				local Data = if p1 then {
					duration = p1.duration or Preset.duration,
					easingStyle = p1.easingStyle
				} else nil
				local EaseFunction = ReactOtterModule.ease
				local Scale = Vector.X.Scale
				local Scale1 = if type(Scale) == "number" then Scale else 0
				local EaseFunction2 = ReactOtterModule.ease
				local Offset = Vector.X.Offset
				local Offset1 = if type(Offset) == "number" then Offset else 0
				local EaseFunction1 = ReactOtterModule.ease
				local Scale2 = Vector.Y.Scale
				local Scale21 = if type(Scale2) == "number" then Scale2 else 0
				local Offset2 = Vector.Y.Offset
				UseAnimatedBindingResult2_2({
					xScale = EaseFunction(Scale1, Data),
					xOffset = EaseFunction2(Offset1, Data),
					yScale = EaseFunction1(Scale21, Data),
					yOffset = ReactOtterModule.ease(if type(Offset2) == "number" then Offset2 else 0, Data)
				})
			else
				warn("Expected UDim2 target but got", (typeof(Vector)))
			end
		end
	elseif typeof(Vector) == "Vector2" then
		local UseAnimatedBindingFunction2 = ReactOtterModule.useAnimatedBinding
		local X = Vector.X
		local X1 = if type(X) == "number" then X else 0
		local Y = Vector.Y
		local UseAnimatedBindingResult4, UseAnimatedBindingResult2_3 = UseAnimatedBindingFunction2({ x = X1, y = if type(Y) == "number" then Y else 0 }, UseResult)
		
		return UseAnimatedBindingResult4:map(function(Vector): Vector2
			return Vector2.new(Vector.x, Vector.y)
		end), function(Vector, p1)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2_3 (copy), ReactOtterModule (upval)
			if not Vector then return end
			if typeof(Vector) == "Vector2" then
				UseRefResult.current = p1 and p1.onComplete or nil
				local Data = if p1 then {
					duration = p1.duration or Preset.duration,
					easingStyle = p1.easingStyle
				} else nil
				local EaseFunction = ReactOtterModule.ease
				local X = Vector.X
				local X1 = if type(X) == "number" then X else 0
				local Y = Vector.Y
				UseAnimatedBindingResult2_3({
					x = EaseFunction(X1, Data),
					y = ReactOtterModule.ease(if type(Y) == "number" then Y else 0, Data)
				})
			else
				warn("Expected Vector2 target but got", (typeof(Vector)))
			end
		end
	elseif typeof(Vector) == "Color3" then
		local UseAnimatedBindingFunction4 = ReactOtterModule.useAnimatedBinding
		local R = Vector.R
		local R2 = if type(R) == "number" then R else 0
		local G = Vector.G
		local G2 = if type(G) == "number" then G else 0
		local B = Vector.B
		local UseAnimatedBindingResult5, UseAnimatedBindingResult2_4 = UseAnimatedBindingFunction4({ r = R2, g = G2, b = if type(B) == "number" then B else 0 }, UseResult)
		
		return UseAnimatedBindingResult5:map(function(p1): Color3
			return Color3.new(p1.r, p1.g, p1.b)
		end), function(p1, p2)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2_4 (copy), ReactOtterModule (upval)
			if not p1 then return end
			if typeof(p1) == "Color3" then
				UseRefResult.current = p2 and p2.onComplete or nil
				local Data = if p2 then {
					duration = p2.duration or Preset.duration,
					easingStyle = p2.easingStyle
				} else nil
				local EaseFunction = ReactOtterModule.ease
				local R = p1.R
				local R1 = if type(R) == "number" then R else 0
				local EaseFunction1 = ReactOtterModule.ease
				local G = p1.G
				local G1 = if type(G) == "number" then G else 0
				local B = p1.B
				UseAnimatedBindingResult2_4({
					r = EaseFunction(R1, Data),
					g = EaseFunction1(G1, Data),
					b = ReactOtterModule.ease(if type(B) == "number" then B else 0, Data)
				})
			else
				warn("Expected Color3 target but got", (typeof(p1)))
			end
		end
	elseif typeof(Vector) == "number" then
		local UseAnimatedBindingResult6, UseAnimatedBindingResult2_5 = ReactOtterModule.useAnimatedBinding(if type(Vector) == "number" then Vector else 0, UseResult)
		
		return UseAnimatedBindingResult6:map(function(p1)
			return p1
		end), function(p1, p2)
			-- upvalues: UseRefResult (copy), Preset (upval), UseAnimatedBindingResult2_5 (copy), ReactOtterModule (upval)
			if typeof(p1) == "number" then
				UseRefResult.current = p2 and p2.onComplete or nil
				UseAnimatedBindingResult2_5(ReactOtterModule.ease(p1, if p2 then {
					duration = p2.duration or Preset.duration,
					easingStyle = p2.easingStyle
				} else nil))
			end
		end
	else
		warn("Unsupported type for animated value:", (typeof(Vector)))
		
		return ReactModule.createBinding(Vector), function() end
	end
end