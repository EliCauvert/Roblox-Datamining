-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local FoundationProvider = require(Parent.Foundation).FoundationProvider

return function(Callback)
	-- upvalues: ReactRobloxModule (copy), ReactModule (copy), FoundationProvider (copy)
	local T = {}
	local ScreenGui = Instance.new("ScreenGui")
	local Root = ReactRobloxModule.createRoot(ScreenGui)
	
	local function TestHarness()
		-- upvalues: T (copy), Callback (copy)
		T.current = Callback()
		
		return nil
	end
	
	ReactRobloxModule.act(function()
		-- upvalues: Root (copy), ReactModule (upval), FoundationProvider (upval), TestHarness (copy)
		Root:render(ReactModule.createElement(FoundationProvider, { colorMode = "Dark" }, ReactModule.createElement(TestHarness)))
	end)
	
	return T, function()
		-- upvalues: ReactRobloxModule (upval), Root (copy), ScreenGui (copy)
		ReactRobloxModule.act(function()
			-- upvalues: Root (upval)
			Root:unmount()
		end)
		ScreenGui:Destroy()
	end
end