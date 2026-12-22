local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local FoundationImagesModule = require(Parent.FoundationImages)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SduiSectionHeaderModule = require(script.Parent.SduiSectionHeader)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function UNTRACKED(_)
	return function() end
end

local function inputsOf(p1)
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), SduiSectionHeaderModule (copy), UNTRACKED (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	local config = {
		props = function()
			-- upvalues: p1 (copy)
			return p1
		end
	}
	
	return {
		titleIcon = SduiSectionHeaderModule.titleIcon(config, UNTRACKED),
		titleIconWidth = SduiSectionHeaderModule.titleIconWidth(config, UNTRACKED),
		titleGap = SduiSectionHeaderModule.titleGap(config, UNTRACKED),
		subtitleIcon = SduiSectionHeaderModule.subtitleIcon(config, UNTRACKED)
	}
end

DescribeFunction("SduiSectionHeader mapping", function()
	-- upvalues: ItFunction (copy), inputsOf (copy), FoundationImagesModule (copy), GetStoreModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw the cycleRight arrow at Size_500 and an XSmall gap for a pushRight_small title icon", function()
		-- upvalues: inputsOf (upval), FoundationImagesModule (upval), GetStoreModule (upval), ExpectFunction (upval)
		local InputsOfResult = inputsOf({
			titleText = "Title",
			titleIconWidth = 4,
			titleGap = 4,
			titleIcon = FoundationImagesModule.Images["icons/navigation/pushRight_small"]
		})
		local Tokens = GetStoreModule().getTokens(false)
		ExpectFunction(InputsOfResult.titleIconWidth).toBe(Tokens.Size.Size_500)
		ExpectFunction(InputsOfResult.titleGap).toBe(Tokens.Gap.XSmall)
		ExpectFunction(InputsOfResult.titleIcon).never.toBeNil()
	end)
	ItFunction("SHOULD keep the server's icon width and gap for any other title icon", function()
		-- upvalues: inputsOf (upval), FoundationImagesModule (upval), ExpectFunction (upval)
		local InputsOfResult = inputsOf({
			titleText = "Title",
			titleIconWidth = 4,
			titleGap = 6,
			titleIcon = FoundationImagesModule.Images["icons/actions/cycleRight"]
		})
		ExpectFunction(InputsOfResult.titleIconWidth).toBe(4)
		ExpectFunction(InputsOfResult.titleGap).toBe(6)
	end)
end)