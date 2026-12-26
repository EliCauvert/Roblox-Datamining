-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerModule = require(ViewRecyclerReact.Parent.ViewRecycler)
local DestinationModule = require(script.Parent.Destination)
local _ = require(script.Parent.RecyclableView)
local _ = require(script.Parent.RecyclableViewRegistry)
local SignalsExperimentalModule = require(ViewRecyclerReact.Parent.SignalsExperimental)

return {
	new = function(RecyclingScope, p1)
		-- upvalues: ViewRecyclerModule (copy), DestinationModule (copy), SignalsExperimentalModule (copy)
		local Name = p1.name
		local Namespace = p1.namespace
		local SlotBinder = ViewRecyclerModule.Adapter.createSlotBinder({
			recyclingScope = RecyclingScope,
			name = Name,
			prepareDesiredAssignment = function(p2)
				-- upvalues: Namespace (copy)
				return {
					key = p2.assignmentKey or Namespace .. ":" .. p2.key,
					value = p2.value
				}
			end
		})
		local Tbl = {}
		local Flag = false
		local Flag1 = false
		local Flag2 = false
		
		local function publish(Departed, List)
			-- upvalues: SlotBinder (copy), Tbl (copy), DestinationModule (upval)
			for _, Value in Departed do
				Value.transition(nil)
			end
			for _, Value1 in List do
				local Key = Value1.key
				local GetResult = SlotBinder.get(Key)
				local View = GetResult.view
				local Entry = Tbl[Key]
				
				if Entry == nil or Entry.view ~= View or Entry.assignment ~= GetResult.assignment or Entry.destination ~= Value1.destination then
					Entry = {
						view = View,
						assignment = GetResult.assignment,
						destination = Value1.destination
					}
					Tbl[Key] = Entry
					View.transition(table.freeze({
						index = nil,
						assignment = GetResult.assignment,
						destination = Value1.destination
					}))
				end
				local Geometry = Value1.geometry
				local PortalFrameResult = View.portalFrame(false)
				
				if Geometry ~= nil and PortalFrameResult ~= nil then
					assert(Value1.destination.kind == DestinationModule.Kind.Rect, "Placement: geometry requires a Rect Destination")
					local Entry1 = Entry
					local Position = Geometry.position
					local Size = Geometry.size
					
					if Entry1.position ~= Position then
						Entry1.position = Position
						PortalFrameResult.Position = UDim2.fromOffset(Position.X, Position.Y)
					end
					if Entry1.size ~= Size then
						Entry1.size = Size
						PortalFrameResult.Size = UDim2.fromOffset(Size.X, Size.Y)
					end
					if Entry1.zIndex ~= Geometry.zIndex then
						Entry1.zIndex = Geometry.zIndex
						PortalFrameResult.ZIndex = Geometry.zIndex
					end
				end
			end
		end
		
		local function apply(List, Entry)
			-- upvalues: Tbl (copy), SlotBinder (copy), Flag1 (ref), SignalsExperimentalModule (upval), publish (copy)
			local Buffer = table.create(#Entry)
			
			for i, Value in Entry do
				local Key = Value.key
				local AssignmentKey = Value.assignmentKey
				local IsChanged = Value.changed == true
				
				if AssignmentKey ~= nil then
					local Entry1 = Tbl[Key]
					IsChanged = IsChanged or Entry1 ~= nil and Entry1.assignment.key ~= AssignmentKey
				end
				Buffer[i] = {
					key = Key,
					value = Value.value,
					viewType = Value.viewType,
					changed = IsChanged,
					assignmentKey = AssignmentKey
				}
			end
			local SyncResult = nil
			
			if List == nil then
				SyncResult = SlotBinder.sync(Buffer)
				
				for i in Tbl do
					if SlotBinder.get(i) == nil then
						Tbl[i] = nil
					end
				end
			else
				SyncResult = SlotBinder.apply(List, Buffer)
				
				for _, Value in List do
					if SlotBinder.get(Value) == nil then
						Tbl[Value] = nil
					end
				end
			end
			Flag1 = true
			
			if #SyncResult.departed + #Entry > 1 or Entry[1] ~= nil and Entry[1].geometry ~= nil then
				SignalsExperimentalModule.batch(function()
					-- upvalues: publish (upval), SyncResult (ref), Entry (copy)
					publish(SyncResult.departed, Entry)
				end)
			else
				publish(SyncResult.departed, Entry)
			end
			Flag1 = false
		end
		
		local function exchange(p2, p3)
			-- upvalues: Flag2 (ref), Name (copy), Flag (ref), Flag1 (ref), apply (copy)
			if Flag2 then
				error(`{Name}: cannot place views after destruction`)
			elseif Flag then
				error(`{Name}: cannot place views reentrantly`)
			elseif Flag1 then
				error(`{Name}: cannot place views after a publication failure`)
			end
			Flag = true
			local Success, Result = pcall(apply, p2, p3)
			Flag = false
			
			if not Success then
				error(Result, 0)
			end
		end
		
		local function releaseAll()
			-- upvalues: Flag (ref), Name (copy), Tbl (copy), SlotBinder (copy), SignalsExperimentalModule (upval)
			assert(not Flag, `{Name}: cannot release views during placement`)
			table.clear(Tbl)
			local ReleaseAllResult = SlotBinder.releaseAll()
			SignalsExperimentalModule.batch(function()
				-- upvalues: ReleaseAllResult (copy)
				for _, Value in ReleaseAllResult do
					Value.transition(nil)
				end
			end)
		end
		
		return {
			exchange = exchange,
			sync = function(p2)
				-- upvalues: exchange (copy)
				exchange(nil, p2)
			end,
			releaseAll = function()
				-- upvalues: Flag2 (ref), releaseAll (copy)
				if not Flag2 then
					releaseAll()
				end
			end,
			hasDestroyedView = function(): boolean
				-- upvalues: Tbl (copy)
				for _, Value in Tbl do
					if Value.view.isHostDestroyed() then
						return true
					end
				end
				return false
			end,
			destroy = function()
				-- upvalues: Flag2 (ref), releaseAll (copy), SlotBinder (copy)
				if not Flag2 then
					releaseAll()
					SlotBinder.destroy()
					Flag2 = true
				end
			end
		}
	end
}