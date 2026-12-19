local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local SduiClientBindingBuilderModule = require(Parent.SduiBuilder.SduiClientBindingBuilder)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local SduiComponentRegistrationsModule = require(AppSdui.Generated.SduiComponentRegistrations)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function readTileFooterProp(Props, p1)
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), SduiComponentRegistrationsModule (copy), CreateBuilderConfigModule (copy), SduiClientBindingBuilderModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	SduiComponentRegistrationsModule()
	local _1 = SduiClientBindingBuilderModule.buildConfigForComponent({
		kind = {
			type = "tile_footer",
			value = {
				shared = { component_type = "UI_COMPONENT_TYPE_TILE_FOOTER" },
				props = Props
			}
		}
	}, function()
		return {}
	end, CreateBuilderConfigModule({
		appPage = "Charts",
		debugName = "TileFooter",
		getTemplateForRobloxComponent = function()
			return nil
		end,
		resolveTranslation = function()
			return nil
		end
	}), nil, nil, nil, nil, nil, "1")
	local ReadResult = _1:read(p1, false)
	
	return if ReadResult == nil then _1.props[p1] else ReadResult.data
end

local function stringLiteral(FullName, Value)
	return {
		descriptor = { name = FullName, fullName = FullName },
		kind = { type = "literal", value = Value }
	}
end

ItFunction("SHOULD build TileFooter's token textColor as a Color3", function()
	-- upvalues: readTileFooterProp (copy), ExpectFunction (copy)
	ExpectFunction((typeof((readTileFooterProp({
		textColor = {
			descriptor = { name = "ColorProp", fullName = "ColorProp" },
			kind = { type = "token", value = "Color.Content.Default" }
		}
	}, "textColor"))))).toBe("Color3")
end)
ItFunction("SHOULD build TileFooter's flex modes and automaticSize as EnumItems", function()
	-- upvalues: stringLiteral (copy), ExpectFunction (copy), readTileFooterProp (copy)
	local Props = {
		leftTextFlexMode = stringLiteral("StringProp", "Fill"),
		rightTextFlexMode = stringLiteral("StringProp", "Shrink"),
		automaticSize = stringLiteral("StringProp", "XY")
	}
	ExpectFunction((readTileFooterProp(Props, "leftTextFlexMode"))).toBe(Enum.UIFlexMode.Fill)
	ExpectFunction((readTileFooterProp(Props, "rightTextFlexMode"))).toBe(Enum.UIFlexMode.Shrink)
	ExpectFunction((readTileFooterProp(Props, "automaticSize"))).toBe(Enum.AutomaticSize.XY)
end)