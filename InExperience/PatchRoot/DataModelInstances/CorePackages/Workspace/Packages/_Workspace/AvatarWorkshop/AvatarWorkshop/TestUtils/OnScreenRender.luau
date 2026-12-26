-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local _ = require(Parent.React)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RenderFunction = ReactTestingLibraryModule.render
local ActFunction = ReactTestingLibraryModule.act
local CoreGui = game:GetService("CoreGui")
local ScreenGuis = {}

return {
	render = function(p1, p2, p3)
		-- upvalues: CoreGui (copy), ScreenGuis (copy), RenderFunction (copy), ActFunction (copy)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = CoreGui
		table.insert(ScreenGuis, ScreenGui)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(p2 or 1000, p3 or 600)
		Frame.Parent = ScreenGui
		local RenderResult = RenderFunction(p1, { container = Frame })
		ActFunction(function()
			task.wait()
		end)
		ActFunction(function()
			task.wait()
		end)
		
		return RenderResult
	end,
	cleanup = function()
		-- upvalues: ScreenGuis (copy)
		for _, ScreenGui in ScreenGuis do
			ScreenGui:Destroy()
		end
		table.clear(ScreenGuis)
	end
}