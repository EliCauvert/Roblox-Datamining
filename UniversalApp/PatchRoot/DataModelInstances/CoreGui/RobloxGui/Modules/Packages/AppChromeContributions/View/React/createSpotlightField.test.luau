local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateSpotlightFieldModule = require(script.Parent.createSpotlightField)

local function noop() end

local function _(Object)
	local UIStroke = Object:FindFirstChildOfClass("UIStroke")
	
	return {
		color = UIStroke.Color,
		thickness = UIStroke.Thickness,
		mode = UIStroke.ApplyStrokeMode,
		position = UIStroke.BorderStrokePosition
	}
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("createSpotlightField", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), noop (copy), CreateSpotlightFieldModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("draws the full-screen field's stroke the same focused and unfocused", function()
		-- upvalues: SignalsModule (upval), noop (upval), CreateSpotlightFieldModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local config = {
			isWide = SignalsModule.createComputed(function(): boolean
				return true
			end),
			text = SignalsModule.createComputed(function(): string
				return ""
			end),
			onActivated = noop,
			onFocusGained = noop,
			onTextChanged = noop,
			onFocused = noop
		}
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Field = CreateSpotlightFieldModule(SignalsModule.createComputed(function()
				-- upvalues: config (copy)
				return config
			end))({
				entryKey = "search",
				contained = false,
				isClosing = false
			})
		}))
		local SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
		local SpotlightSearchInputBorderByTestId = RenderResult.getByTestId("spotlight-search-input--border")
		local UIStroke = SpotlightSearchInputBorderByTestId:FindFirstChildOfClass("UIStroke")
		local config1 = {
			color = UIStroke.Color,
			thickness = UIStroke.Thickness,
			mode = UIStroke.ApplyStrokeMode,
			position = UIStroke.BorderStrokePosition
		}
		local SpotlightSearchInputInputByTestId = RenderResult.getByTestId("spotlight-search-input--input")
		ExpectFunction(SpotlightSearchInputInputByTestId:FindFirstChildOfClass("UIStroke")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SpotlightSearchInputInputTextboxByTestId (copy)
			SpotlightSearchInputInputTextboxByTestId:CaptureFocus()
		end)
		task.wait()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(SpotlightSearchInputInputTextboxByTestId:IsFocused()).toBe(true)
		local UIStroke1 = SpotlightSearchInputBorderByTestId:FindFirstChildOfClass("UIStroke")
		ExpectFunction({
			color = UIStroke1.Color,
			thickness = UIStroke1.Thickness,
			mode = UIStroke1.ApplyStrokeMode,
			position = UIStroke1.BorderStrokePosition
		}).toEqual(config1)
		ExpectFunction(SpotlightSearchInputInputByTestId:FindFirstChildOfClass("UIStroke")).toBeNil()
	end)
end)