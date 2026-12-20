local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiClientBindingParsersModule = require(SduiBuilder.PropBuilder.SduiClientBindingParsers)
local SduiParsersModule = require(SduiBuilder.SduiParsers)

local function parseNumberOr(Callback1, Callback, p1, p2)
	return if typeof(p1) == "number" then Callback(p1) else Callback1(p1, p2)
end

local function offsetUDim(Offset): UDim
	return UDim.new(0, Offset)
end

local function offsetUDim2(XOffset): UDim2
	return UDim2.fromOffset(XOffset, XOffset)
end

local function bothAxes(X): Vector2
	return Vector2.new(X, X)
end

local function _(p1)
	return { Transparency = 0, Color3 = p1 }
end

return table.freeze({
	udim = function(p1, p2)
		-- upvalues: parseNumberOr (copy), SduiClientBindingParsersModule (copy), offsetUDim (copy)
		return parseNumberOr(SduiClientBindingParsersModule.parseUDim, offsetUDim, p1, p2)
	end,
	uiScaledUDim = function(p1, p2)
		-- upvalues: parseNumberOr (copy), SduiClientBindingParsersModule (copy), offsetUDim (copy)
		return parseNumberOr(SduiClientBindingParsersModule.parseUiScaledUDim, offsetUDim, p1, p2)
	end,
	udim2 = function(p1, p2)
		-- upvalues: parseNumberOr (copy), SduiClientBindingParsersModule (copy), offsetUDim2 (copy)
		return parseNumberOr(SduiClientBindingParsersModule.parseUDim2, offsetUDim2, p1, p2)
	end,
	uiScaledUDim2 = function(p1, p2)
		-- upvalues: parseNumberOr (copy), SduiClientBindingParsersModule (copy), offsetUDim2 (copy)
		return parseNumberOr(SduiClientBindingParsersModule.parseUiScaledUDim2, offsetUDim2, p1, p2)
	end,
	vector2 = function(p1, p2)
		-- upvalues: parseNumberOr (copy), SduiParsersModule (copy), bothAxes (copy)
		return parseNumberOr(SduiParsersModule.parseVector2Prop_, bothAxes, p1, p2)
	end,
	colorStyle = function(p1, p2)
		-- upvalues: SduiClientBindingParsersModule (copy)
		return if typeof(p1) == "string" then { Transparency = 0, Color3 = Color3.fromHex(p1) } elseif typeof(p1) == "Color3" then { Transparency = 0, Color3 = p1 } else SduiClientBindingParsersModule.parseColorPropLegacy(p1, p2)
	end
})