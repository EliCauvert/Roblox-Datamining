local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local BeforeEachFunction = JestGlobalsModule.beforeEach
local config = {
	Config = { UI = { Scale = 1 } },
	Padding = { Small = 8 },
	Color = {
		Content = {
			Default = { Transparency = 0.1, Color3 = Color3.new(1, 1, 1) }
		}
	}
}
Jest.mock(Parent.DesignTokens.getStore, function()
	-- upvalues: Jest (copy), config (copy)
	return Jest.fn(function()
		-- upvalues: config (upval)
		return {
			getTokens = function()
				-- upvalues: config (upval)
				return config
			end
		}
	end)
end)
local CompilableDefaultPropsModule = require(script.Parent.compilableDefaultProps)
local TokenValueParsersModule = require(script.Parent.tokenValueParsers)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config1 = { appPage = "TestPage", debugName = "TestComponent" }

local function tokenValueOf(p1, p2)
	-- upvalues: CompilableDefaultPropsModule (copy), config1 (copy), ExpectFunction (copy), PropResultCategory (copy)
	local t = {}
	local t1 = {}
	local Token, Token2 = CompilableDefaultPropsModule.builders[p1]("token", p2, function()
		-- upvalues: t (copy)
		return t
	end, function()
		-- upvalues: t1 (copy)
		return t1
	end, config1)
	ExpectFunction(Token2).toBe(PropResultCategory.PropSignal)
	
	return Token(false).data
end

DescribeFunction("token-value prop builders", function()
	-- upvalues: BeforeEachFunction (copy), config (copy), DescribeFunction (copy), ItFunction (copy), ExpectFunction (copy), tokenValueOf (copy), TokenValueParsersModule (copy)
	BeforeEachFunction(function()
		-- upvalues: config (upval)
		config.Config.UI.Scale = 1
	end)
	DescribeFunction("the token arm", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), tokenValueOf (upval), config (upval)
		ItFunction("SHOULD build a UDim from a token number, where the base wrapper throws", function()
			-- upvalues: ExpectFunction (upval), tokenValueOf (upval)
			ExpectFunction((tokenValueOf("UDimTokenValueProp", "Padding.Small"))).toBe(UDim.new(0, 8))
			ExpectFunction(function()
				-- upvalues: tokenValueOf (upval)
				tokenValueOf("UDimProp", "Padding.Small")
			end).toThrow()
		end)
		ItFunction("SHOULD build a UDim2 and a Vector2 with the number on both axes", function()
			-- upvalues: ExpectFunction (upval), tokenValueOf (upval)
			ExpectFunction((tokenValueOf("UDim2TokenValueProp", "Padding.Small"))).toBe(UDim2.fromOffset(8, 8))
			ExpectFunction((tokenValueOf("Vector2TokenValueProp", "Padding.Small"))).toBe(Vector2.new(8, 8))
		end)
		ItFunction("SHOULD not scale a token number a second time in the UiScaled builders", function()
			-- upvalues: config (upval), ExpectFunction (upval), tokenValueOf (upval)
			config.Config.UI.Scale = 2
			ExpectFunction((tokenValueOf("UiScaledUDimTokenValueProp", "Padding.Small"))).toBe(UDim.new(0, 8))
			ExpectFunction((tokenValueOf("UiScaledUDim2TokenValueProp", "Padding.Small"))).toBe(UDim2.fromOffset(8, 8))
		end)
		ItFunction("SHOULD pass a colour token's style through", function()
			-- upvalues: tokenValueOf (upval), ExpectFunction (upval)
			local ColorStyleFromColorProp = tokenValueOf("ColorStyleFromColorProp", "Color.Content.Default")
			ExpectFunction(ColorStyleFromColorProp.Color3).toBe(Color3.new(1, 1, 1))
			ExpectFunction(ColorStyleFromColorProp.Transparency).toBe(0.1)
		end)
	end)
	DescribeFunction("the other arms", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), TokenValueParsersModule (upval), config (upval)
		ItFunction("SHOULD parse a string as the base wrapper does", function()
			-- upvalues: ExpectFunction (upval), TokenValueParsersModule (upval)
			ExpectFunction(TokenValueParsersModule.udim("0.5,Padding.Small", false)).toBe(UDim.new(0.5, 8))
			ExpectFunction(TokenValueParsersModule.udim2("0,10,1,Padding.Small", false)).toBe(UDim2.new(0, 10, 1, 8))
			ExpectFunction(TokenValueParsersModule.vector2("0.25,0.75", false)).toBe(Vector2.new(0.25, 0.75))
		end)
		ItFunction("SHOULD still scale a literal number in the UiScaled builders", function()
			-- upvalues: config (upval), ExpectFunction (upval), TokenValueParsersModule (upval)
			config.Config.UI.Scale = 2
			ExpectFunction(TokenValueParsersModule.uiScaledUDim("0,8", false)).toBe(UDim.new(0, 16))
			ExpectFunction(TokenValueParsersModule.uiScaledUDim2("0,8,0,4", false)).toBe(UDim2.fromOffset(16, 8))
		end)
		ItFunction("SHOULD turn a hex literal or a Color3 into an opaque colour style", function()
			-- upvalues: TokenValueParsersModule (upval), ExpectFunction (upval)
			local FF0000 = TokenValueParsersModule.colorStyle("#FF0000", false)
			ExpectFunction(FF0000.Color3).toBe(Color3.fromHex("#FF0000"))
			ExpectFunction(FF0000.Transparency).toBe(0)
			ExpectFunction(TokenValueParsersModule.colorStyle(Color3.new(0, 1, 0), false).Color3).toBe(Color3.new(0, 1, 0))
		end)
		ItFunction("SHOULD pass a colour style table through", function()
			-- upvalues: ExpectFunction (upval), TokenValueParsersModule (upval)
			local config = { Transparency = 0.5, Color3 = Color3.new(0, 0, 1) }
			ExpectFunction(TokenValueParsersModule.colorStyle(config, false)).toBe(config)
		end)
	end)
end)