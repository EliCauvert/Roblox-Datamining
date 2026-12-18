local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local LoadSnapshotSceneModule = require(Parent.Scene3DViewer.loadSnapshotScene)
local OpenScene3DViewerModule = require(Parent.Scene3DViewer.openScene3DViewer)
local UseHideGuisBelowScene3DModule = require(Parent.Hooks.useHideGuisBelowScene3D)
local _ = require(Parent.Types)
local _ = require(Parent.Scene3DViewer.Types)

return function(p1)
	-- upvalues: UseHideGuisBelowScene3DModule (copy), ReactModule (copy), GetScene3DViewerStoreModule (copy), LoadSnapshotSceneModule (copy), OpenScene3DViewerModule (copy)
	UseHideGuisBelowScene3DModule()
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), GetScene3DViewerStoreModule (upval), LoadSnapshotSceneModule (upval), p1 (copy), UseRefResult (copy), OpenScene3DViewerModule (upval)
		UseStateResult2(false)
		local Scene3DViewerStoreModule = GetScene3DViewerStoreModule(false)
		local Flag = false
		local Viewer = nil
		task.spawn(function()
			-- upvalues: LoadSnapshotSceneModule (upval), p1 (upval), Flag (ref), Scene3DViewerStoreModule (copy), UseRefResult (upval), Viewer (ref), OpenScene3DViewerModule (upval), UseStateResult2 (upval)
			local SnapshotSceneModule = LoadSnapshotSceneModule(p1)
			
			if SnapshotSceneModule ~= nil then
				local Current = UseRefResult.current
				
				if Flag or Current == nil then
					SnapshotSceneModule.dispose()
					
					return
				end
				local Viewer1 = nil
				local Flag1 = false
				local Viewer2 = {
					close = function()
						-- upvalues: Flag1 (ref), Viewer1 (ref)
						Flag1 = true
						
						if Viewer1 ~= nil then
							Viewer1.close()
						end
					end,
					inspectAt = function(p2)
						-- upvalues: Viewer1 (ref)
						return Viewer1 ~= nil and Viewer1.inspectAt(p2)
					end
				}
				Viewer = Viewer2
				Scene3DViewerStoreModule.setActiveViewer({ hole = Current, viewer = Viewer2 })
				task.wait()
				task.wait()
				task.wait()
				
				if Flag1 then
					SnapshotSceneModule.dispose()
					
					return
				end
				Viewer1 = OpenScene3DViewerModule(SnapshotSceneModule, Current)
				
				if Viewer1 ~= nil then
					task.wait()
					
					if not Flag1 then
						UseStateResult2(true)
					end
					return
				elseif not Flag1 then
					Scene3DViewerStoreModule.hide(p1)
				end
				return
			elseif not Flag then
				Scene3DViewerStoreModule.hide(p1)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref), Viewer (ref), Scene3DViewerStoreModule (copy)
			Flag = true
			
			if Viewer == nil then return end
			Viewer.close()
			local ActiveViewer = Scene3DViewerStoreModule.getActiveViewer(false)
			
			if ActiveViewer ~= nil and ActiveViewer.viewer == Viewer then
				Scene3DViewerStoreModule.setActiveViewer(nil)
			end
		end
	end, { p1 })
	
	return { holeRef = UseRefResult, isBuilt = UseStateResult }
end