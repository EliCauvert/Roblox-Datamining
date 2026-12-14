local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local _ = require(script:FindFirstAncestor("Foundation").Parent.React)
local Frames = { false }

return function()
	-- upvalues: Frames (copy), ReactCompilerRuntimeModule (copy)
	local Frame = Frames[1]
	
	if Frame == false then
		Frame = ReactCompilerRuntimeModule.el("Frame", { BackgroundTransparency = 1, Size = UDim2.new() })
		Frames[1] = Frame
	end
	return Frame
end