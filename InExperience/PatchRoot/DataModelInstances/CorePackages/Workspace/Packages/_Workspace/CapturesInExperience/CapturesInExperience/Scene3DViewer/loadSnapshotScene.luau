local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.Types)
local CanViewScene3DModule = require(script.Parent.canViewScene3D)
local _ = require(script.Parent.Types)

return function(p1)
	-- upvalues: CanViewScene3DModule (copy), Parent1 (copy)
	if not CanViewScene3DModule(p1) then
		return nil
	end
	local Args = { capturePath = p1.filePath }
	local Success, Result = pcall(function()
		-- upvalues: Parent1 (upval), Args (copy)
		return require(Parent1.MomentScenes).createMomentScene({ type = "Snapshot3D", args = Args })
	end)
	
	if Success then
		return Result
	else
		warn("Scene3D viewer could not build the snapshot:", Result)
		
		return nil
	end
end