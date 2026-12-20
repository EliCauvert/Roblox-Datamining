local Parent = script:FindFirstAncestor("PageRuntime").Parent
local LoadTimerModule = require(script.Parent.LoadTimer)

return {
	create = function(p1, Page, Route, ResponseDecodeBegin, p2, p3)
		-- upvalues: Parent (copy), LoadTimerModule (copy)
		local Flag = false
		local Flag1 = false
		local t = {}
		
		local function _()
			-- upvalues: Parent (upval), p2 (copy)
			return require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2)
		end
		
		local _ = function()
			-- upvalues: Parent (upval)
			return require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames)
		end
		
		local _ = function(Key)
			-- upvalues: t (copy), Parent (upval), p2 (copy), p1 (copy)
			if not t[Key] then
				t[Key] = true
				require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, Key)
			end
		end
		
		local function ensureStarted()
			-- upvalues: Flag (ref), Parent (upval), p2 (copy), p1 (copy), Page (copy), Route (copy)
			if not Flag then
				Flag = true
				local v1 = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2)
				v1.trackStart(p1, true)
				v1.updateMetadata(p1, { page = Page, route = Route })
			end
		end
		
		local _ = function(p4): boolean
			-- upvalues: p3 (copy), Flag1 (ref)
			return p3 and (not Flag1 and (p4.finished and p4.outcome == "success"))
		end
		
		return {
			before = {
				done = function(p4)
					-- upvalues: p3 (copy), Flag1 (ref), Parent (upval), t (copy), p2 (copy), p1 (copy)
					if p3 and (not Flag1 and (p4.finished and p4.outcome == "success")) then
						local Name = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames).DataProcessingCompleted.Name
						
						if not t[Name] then
							t[Name] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, Name)
						end
					end
				end
			},
			after = {
				mark = function(ResponseDecodeBegin1)
					-- upvalues: Flag1 (ref), LoadTimerModule (upval), ensureStarted (copy), Parent (upval), t (copy), p2 (copy), p1 (copy), ResponseDecodeBegin (copy), Page (copy)
					if Flag1 then return end
					if ResponseDecodeBegin1 == LoadTimerModule.Milestone.UiRequestQueued then
						ensureStarted()
						
						return
					end
					if ResponseDecodeBegin1 == LoadTimerModule.Milestone.UiRequestSent then
						ensureStarted()
						local Name = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames).PrimaryDataStarted.Name
						
						if not t[Name] then
							t[Name] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, Name)
							
							return
						end
					elseif ResponseDecodeBegin1 == LoadTimerModule.Milestone.ResponseDecodeBegin then
						local MilestoneNamesModule = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames)
						local Name = MilestoneNamesModule.PrimaryDataReady.Name
						
						if not t[Name] then
							t[Name] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, Name)
						end
						local Name1 = MilestoneNamesModule.DataProcessingStarted.Name
						
						if not t[Name1] then
							t[Name1] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, Name1)
							
							return
						end
					elseif ResponseDecodeBegin ~= nil and ResponseDecodeBegin1 == ResponseDecodeBegin and Page ~= "mount" then
						local SurfaceMounted = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames).SurfaceMounted
						
						if not t[SurfaceMounted] then
							t[SurfaceMounted] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, SurfaceMounted)
						end
					end
				end,
				done = function(p4)
					-- upvalues: p3 (copy), Flag1 (ref), Parent (upval), t (copy), p2 (copy), p1 (copy)
					if not p3 or (Flag1 or (not p4.finished or p4.outcome ~= "success")) then return end
					local MilestoneNamesModule = require(Parent.TimeToInteractiveTracker.Milestones.MilestoneNames)
					local FunctionallyReady = MilestoneNamesModule.FunctionallyReady
					
					if not t[FunctionallyReady] then
						t[FunctionallyReady] = true
						require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, FunctionallyReady)
					end
					if not t[MilestoneNamesModule.SurfaceReady] then
						local SurfaceReady = MilestoneNamesModule.SurfaceReady
						
						if not t[SurfaceReady] then
							t[SurfaceReady] = true
							require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackMilestone(p1, SurfaceReady)
						end
						require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)(p2).trackEnd(p1)
					end
				end
			},
			retire = function()
				-- upvalues: Flag1 (ref)
				Flag1 = true
			end
		}
	end
}