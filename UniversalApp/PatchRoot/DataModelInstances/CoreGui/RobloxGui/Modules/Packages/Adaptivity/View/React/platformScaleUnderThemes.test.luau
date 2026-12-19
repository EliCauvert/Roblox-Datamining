local Parent = script:FindFirstAncestor("Adaptivity").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
ItFunction("SHOULD be the scale Foundation builds under every theme name and color mode", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), FoundationModule (copy), TokensAtModule (copy), ExpectFunction (copy)
	Callback()
	
	for _, Device in { "Desktop", "Console" } do
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ device = Device })
		TestDisplayStoreModule.setTokenScale(1.25)
		local PlatformScale = TestDisplayStoreModule.getPlatformScale(false)
		
		for _, Name in FoundationModule.Enums.ThemeName do
			for _, ColorMode in { "Dark", "Light" } do
				ExpectFunction(TokensAtModule({ name = Name, colorMode = ColorMode }, Device, 1.25).Config.UI.Scale).toBe(PlatformScale)
			end
		end
	end
end)