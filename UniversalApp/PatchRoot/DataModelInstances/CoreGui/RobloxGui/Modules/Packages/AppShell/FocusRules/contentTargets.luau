local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TraversalModule = require(Parent.AppFocus.traversal)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local GetDefaultControlsModule = require(script.Parent.Parent.getDefaultControls)
local HeaderKeyOfModule = require(script.Parent.Parent.headerKeyOf)

return {
	start = function(p1)
		-- upvalues: GetDefaultControlsModule (copy), SignalsModule (copy), HeaderKeyOfModule (copy), TypedTutilsModule (copy), TraversalModule (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local Manager = p1.manager
		local Remembered = p1.remembered
		
		local function defaultTargets(p2, RestoreKey, Frame)
			-- upvalues: GetDefaultControlsModule (upval), Frames (copy)
			return GetDefaultControlsModule(Frames, p2, RestoreKey, Frame)
		end
		
		p1.defaultTargets = defaultTargets
		p1.targets = SignalsModule.createComputed(function(p2)
			-- upvalues: Shell (copy), Frames (copy), p1 (copy), Remembered (copy), GetDefaultControlsModule (upval), HeaderKeyOfModule (upval)
			local ActiveResult = Shell.active(p2)
			local EntriesResult = Frames.entries(p2)
			local List = {}
			local Content = ActiveResult.regions.content
			local EntriesResultEntry = EntriesResult[Content.key]
			
			if Content.key ~= p1.restoreKey then
				p1.restoreKey = Content.key
				p1.restoreTarget = Remembered[Content.key]
			end
			if EntriesResultEntry == nil then
				return List
			end
			local RestoreTarget = p1.restoreTarget
			
			if RestoreTarget ~= nil and RestoreTarget:IsDescendantOf(EntriesResultEntry) then
				table.insert(List, RestoreTarget)
			end
			for _, value in GetDefaultControlsModule(Frames, p2, Content.key, EntriesResultEntry) do
				table.insert(List, value)
			end
			if Frames.isPending(Content.key, p2) and Frames.defaults(p2)[Content.key] == nil then
				return List
			end
			table.insert(List, EntriesResultEntry)
			local HeaderBarsResultEntry = Frames.headerBars(p2)[HeaderKeyOfModule(Shell.state.contexts(p2), Content.key)]
			
			if HeaderBarsResultEntry ~= nil then
				table.insert(List, HeaderBarsResultEntry)
			end
			local Support = ActiveResult.regions.support
			local EntriesResultEntry1 = if Support then EntriesResult[Support.key] else nil
			
			if EntriesResultEntry1 ~= nil then
				table.insert(List, EntriesResultEntry1)
			end
			local NavigationBarResult = Frames.navigationBar(p2)
			
			if NavigationBarResult ~= nil then
				table.insert(List, NavigationBarResult)
			end
			local AuxiliaryResult = Frames.auxiliary(p2)
			
			if AuxiliaryResult ~= nil then
				table.insert(List, AuxiliaryResult)
			end
			return List
		end, TypedTutilsModule.shallowEqual)
		local Tbl = {}
		
		local function _(Key)
			-- upvalues: Tbl (copy)
			local Entry = Tbl[Key]
			
			if Entry ~= nil then
				Tbl[Key] = nil
				Entry.release()
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p3)
			-- upvalues: Shell (copy), Frames (copy), Tbl (copy), TraversalModule (upval), Manager (copy), p1 (copy), defaultTargets (copy)
			local ActiveResult = Shell.active(p3)
			local EntriesResult = Frames.entries(p3)
			local DefaultsResult = Frames.defaults(p3)
			local Frames1 = {}
			
			for _, value in {
				ActiveResult.regions.content,
				ActiveResult.regions.support
			} do
				local EntriesResultEntry = if value then EntriesResult[value.key] else nil
				
				if value ~= nil and EntriesResultEntry ~= nil and DefaultsResult[value.key] ~= nil then
					Frames1[value.key] = EntriesResultEntry
				end
			end
			for i, value1 in table.clone(Tbl) do
				local IsFrameMatch = Frames1[i] == value1.frame
				local Entry = nil
				
				if not IsFrameMatch then
					Entry = Tbl[i]
					IsFrameMatch = Entry == nil
				end
				if not IsFrameMatch then
					Tbl[i] = nil
					Entry.release()
				end
			end
			for i1, Frame in Frames1 do
				if Tbl[i1] == nil then
					Tbl[i1] = {
						frame = Frame,
						release = TraversalModule.redirectOnEntry(Manager.service, Frame, {
							restore = function()
								-- upvalues: i1 (copy), p1 (upval)
								return if i1 == p1.restoreKey then p1.restoreTarget else nil
							end,
							targets = function()
								-- upvalues: defaultTargets (upval), i1 (copy), Frame (copy)
								return defaultTargets(false, i1, Frame)
							end
						})
					}
				end
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), Tbl (copy)
			Effect()
			
			for i in table.clone(Tbl) do
				local Entry = Tbl[i]
				
				if Entry ~= nil then
					Tbl[i] = nil
					Entry.release()
				end
			end
		end
	end
}