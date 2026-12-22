local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local BuildDefaultPropModule = require(script.Parent.buildDefaultProp)
local CompilableDefaultPropsModule = require(script.Parent.compilableDefaultProps)
local GetPropBuilderModule = require(script.Parent.getPropBuilder)
local config = {
	PopoverSideProp = { "Top", "Bottom", "Left", "Right" },
	PopoverAlignProp = { "Start", "Center", "End" },
	ButtonVariantProp = {
		"Emphasis", "SubEmphasis", "SoftEmphasis", "Standard", "OverMedia", "Subtle",
		"Alert", "Text", "Link", "Utility"
	},
	IconSizeNameProp = {
		"XSmall", "Small", "Medium", "Large", "XLarge", "XXLarge"
	}
}

local function _(p1)
	-- upvalues: CompilableDefaultPropsModule (copy)
	return CompilableDefaultPropsModule.parserOf[CompilableDefaultPropsModule.builders[p1]]
end

DescribeFunction("string-enum prop builders", function()
	-- upvalues: ItFunction (copy), config (copy), ExpectFunction (copy), CompilableDefaultPropsModule (copy), GetPropBuilderModule (copy), BuildDefaultPropModule (copy)
	ItFunction("SHOULD pass every name of the set", function()
		-- upvalues: config (upval), ExpectFunction (upval), CompilableDefaultPropsModule (upval)
		for i, value in config do
			for _, value1 in value do
				ExpectFunction(CompilableDefaultPropsModule.parserOf[CompilableDefaultPropsModule.builders[i]](value1)).toBe(value1)
			end
		end
	end)
	ItFunction("SHOULD give nil for any other value", function()
		-- upvalues: config (upval), ExpectFunction (upval), CompilableDefaultPropsModule (upval)
		for i in config do
			for _, value in {
				"",
				"top",
				"Nonsense",
				1,
				true
			} do
				ExpectFunction(CompilableDefaultPropsModule.parserOf[CompilableDefaultPropsModule.builders[i]](value)).toBeNil()
			end
		end
	end)
	ItFunction("SHOULD leave the proto IconSizeProp unparsed, so a pixel number still arrives", function()
		-- upvalues: ExpectFunction (upval), CompilableDefaultPropsModule (upval), GetPropBuilderModule (upval), BuildDefaultPropModule (upval)
		ExpectFunction(CompilableDefaultPropsModule.builders.IconSizeProp).toBeNil()
		ExpectFunction(GetPropBuilderModule("IconSizeProp")).toBe(BuildDefaultPropModule)
	end)
end)