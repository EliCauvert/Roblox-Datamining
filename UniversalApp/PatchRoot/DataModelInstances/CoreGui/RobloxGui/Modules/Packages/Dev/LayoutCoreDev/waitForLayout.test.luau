local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local WaitForLayoutModule = require(script.Parent.waitForLayout)
ItFunction("waits for a change made a frame after mount", function()
	-- upvalues: WaitForLayoutModule (copy), ExpectFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromScale(1, 1)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromScale(0.5, 0.5)
	Frame1.Parent = Frame
	local Count = 0
	local HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function()
		-- upvalues: Count (ref), Frame1 (copy)
		Count += 1
		
		if Count == 2 then
			Frame1.Size = UDim2.fromScale(0.25, 0.25)
		end
	end)
	WaitForLayoutModule(Frame)
	HeartbeatConnection:Disconnect()
	ExpectFunction(Frame1.AbsoluteSize).toEqual(Frame.AbsoluteSize * 0.25)
	ScreenGui:Destroy()
end)