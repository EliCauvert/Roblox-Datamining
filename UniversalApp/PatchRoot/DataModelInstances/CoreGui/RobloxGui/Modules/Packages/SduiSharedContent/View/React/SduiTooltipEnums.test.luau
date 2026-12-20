local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function newBuilderConfig()
	-- upvalues: CreateBuilderConfigModule (copy)
	return CreateBuilderConfigModule({
		appPage = "SduiTooltipEnums",
		debugName = "SduiTooltipEnums",
		getTemplateForRobloxComponent = function()
			return nil
		end,
		resolveTranslation = function()
			return nil
		end
	})
end

local function literal(p1, p2)
	-- upvalues: Callback (copy), newBuilderConfig (copy)
	Callback(nil)
	local BuilderConfig = newBuilderConfig()
	
	return (BuilderConfig.getPropBuilder(p1)("literal", p2, {}, {}, BuilderConfig, nil))
end

DescribeFunction("SDUI Tooltip prop builders against Foundation's Popover", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), literal (copy), FoundationModule (copy)
	ItFunction("SHOULD give nil for a name outside the set, so the component's default applies", function()
		-- upvalues: ExpectFunction (upval), literal (upval)
		for _, value in { "Middle", "top", "" } do
			ExpectFunction((literal("PopoverSideProp", value))).toBeNil()
		end
		for _, value1 in { "Top", "start", "" } do
			ExpectFunction((literal("PopoverAlignProp", value1))).toBeNil()
		end
	end)
	ItFunction("SHOULD open on every side Foundation declares", function()
		-- upvalues: FoundationModule (upval), ExpectFunction (upval), literal (upval)
		for _, value in FoundationModule.Enums.PopoverSide do
			ExpectFunction((literal("PopoverSideProp", value))).toBe(value)
		end
	end)
	ItFunction("SHOULD align to every alignment Foundation declares", function()
		-- upvalues: FoundationModule (upval), ExpectFunction (upval), literal (upval)
		for _, value in FoundationModule.Enums.PopoverAlign do
			ExpectFunction((literal("PopoverAlignProp", value))).toBe(value)
		end
	end)
end)
DescribeFunction("SDUI OverflowMenu prop builders against Foundation's enums", function()
	-- upvalues: ItFunction (copy), FoundationModule (copy), ExpectFunction (copy), literal (copy)
	ItFunction("SHOULD pass every button variant Foundation declares", function()
		-- upvalues: FoundationModule (upval), ExpectFunction (upval), literal (upval)
		for _, value in FoundationModule.Enums.ButtonVariant do
			ExpectFunction((literal("ButtonVariantProp", value))).toBe(value)
		end
	end)
	ItFunction("SHOULD pass every icon size Foundation declares", function()
		-- upvalues: FoundationModule (upval), ExpectFunction (upval), literal (upval)
		for _, value in FoundationModule.Enums.IconSize do
			ExpectFunction((literal("IconSizeNameProp", value))).toBe(value)
		end
	end)
end)