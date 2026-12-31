local Workspace = game:GetService("Workspace")
local HoleFramingModule = require(script.Parent.holeFraming)
local SnapshotGuiOverlayModule = require(script.Parent.snapshotGuiOverlay)
local _ = require(script.Parent.Types)

return function(p1)
	-- upvalues: Workspace (copy), HoleFramingModule (copy), SnapshotGuiOverlayModule (copy)
	local Gui = p1.scene.gui
	
	if Gui == nil then
		return nil
	else
		local NewSnapshotGuiOverlay = SnapshotGuiOverlayModule.create(Gui, p1.hole, 2, function()
			-- upvalues: Workspace (upval), HoleFramingModule (upval), p1 (copy)
			local CurrentCamera = Workspace.CurrentCamera
			
			return if CurrentCamera == nil then 1 else HoleFramingModule.cropZoom(p1.scene.camera.FieldOfView, p1.hole.AbsoluteSize, CurrentCamera.ViewportSize)
		end)
		local CurrentCamera = Workspace.CurrentCamera
		local Connection = if CurrentCamera == nil then nil else CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(NewSnapshotGuiOverlay.rescale)
		
		return function()
			-- upvalues: Connection (copy), NewSnapshotGuiOverlay (copy)
			if Connection ~= nil then
				Connection:Disconnect()
			end
			NewSnapshotGuiOverlay.destroy()
		end
	end
end