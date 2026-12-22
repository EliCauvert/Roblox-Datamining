local JestGlobalsModule = require(script:FindFirstAncestor("AdaptivityDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SetTestPreferredTextSizeModule = require(script.Parent.setTestPreferredTextSize)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function measure(Largest)
	-- upvalues: SetTestPreferredTextSizeModule (copy)
	local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(Largest)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Label = Instance.new("TextLabel")
	Label.TextSize = 14
	Label.Text = "Preferred text size"
	Label.Size = UDim2.fromOffset(400, 100)
	Label.Parent = ScreenGui
	task.wait()
	local X = Label.TextBounds.X
	ScreenGui:Destroy()
	SetTestPreferredTextSizeModuleResult()
	
	return X
end

DescribeFunction("setTestPreferredTextSize", function()
	-- upvalues: ItFunction (copy), UserGameSettings (copy), ExpectFunction (copy), measure (copy)
	ItFunction("SHOULD grow text at Largest and restore the previous preference", function()
		-- upvalues: UserGameSettings (upval), ExpectFunction (upval), measure (upval)
		local PreferredTextSize = UserGameSettings.PreferredTextSize
		ExpectFunction((measure(Enum.PreferredTextSize.Largest))).toBeGreaterThan((measure(Enum.PreferredTextSize.Medium)))
		ExpectFunction(UserGameSettings.PreferredTextSize).toBe(PreferredTextSize)
	end)
end)