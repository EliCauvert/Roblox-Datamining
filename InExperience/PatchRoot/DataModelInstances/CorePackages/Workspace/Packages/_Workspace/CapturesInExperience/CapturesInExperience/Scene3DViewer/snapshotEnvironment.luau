local _ = require(script.Parent.Types)
local CaptureServiceModule = require(script.Parent.Parent.Services.CaptureService)

local function revert(p1)
	-- upvalues: CaptureServiceModule (copy)
	CaptureServiceModule:RevertSnapshotEnvironment(p1)
end

local function warnRevertFailed(Err)
	warn("Scene3D viewer could not revert the snapshot environment:", Err)
end

return function(p1)
	-- upvalues: CaptureServiceModule (copy), revert (copy), warnRevertFailed (copy)
	local Environment = p1.scene.environment
	
	if Environment == nil then
		return nil
	else
		local ApplySnapshotEnvironmentResult = CaptureServiceModule:ApplySnapshotEnvironment(Environment.snapshot)
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), revert (upval), ApplySnapshotEnvironmentResult (copy), warnRevertFailed (upval)
			if Flag then return end
			Flag = true
			
			if not pcall(revert, ApplySnapshotEnvironmentResult) then
				task.defer(function()
					-- upvalues: revert (upval), warnRevertFailed (upval), ApplySnapshotEnvironmentResult (upval)
					xpcall(revert, warnRevertFailed, ApplySnapshotEnvironmentResult)
				end)
				
				return
			end
		end
	end
end