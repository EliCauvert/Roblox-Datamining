-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local Axis = require(ViewRecyclerReact.Parent.ViewRecycler).Axis
local ItemHooksModule = require(ViewRecyclerReact.ReactAdapter.ItemHooks)
local ReactModule = require(ViewRecyclerReact.Parent.React)
local RecyclableViewReadinessModule = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local SignalsReactModule = require(ViewRecyclerReact.Parent.SignalsReact)
local _ = require(ViewRecyclerReact.ReactAdapter.VirtualList)
local CreateRecyclableViewModule = require(ViewRecyclerReact.ReactAdapter.createRecyclableView)
local CreateElementFunction = ReactModule.createElement

local function createItemViewType(p1)
	-- upvalues: CreateRecyclableViewModule (copy), ItemHooksModule (copy), SignalsReactModule (copy), ReactModule (copy), CreateElementFunction (copy), RecyclableViewReadinessModule (copy)
	local Component = p1.component
	
	return CreateRecyclableViewModule(function(p2)
		-- upvalues: ItemHooksModule (upval), SignalsReactModule (upval), ReactModule (upval), CreateElementFunction (upval), Component (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState((ItemHooksModule.useRecyclingAssignment()))
		local UseSignalStateResult1 = SignalsReactModule.useSignalState(ItemHooksModule.useRecyclingIndex())
		local UseRefResult = ReactModule.useRef(nil)
		local UseRefResult1 = ReactModule.useRef(nil)
		
		if UseSignalStateResult ~= nil then
			UseRefResult.current = UseSignalStateResult
		end
		if UseSignalStateResult1 ~= nil then
			UseRefResult1.current = UseSignalStateResult1
		end
		local Current = UseRefResult.current
		local Current1 = UseRefResult1.current
		
		if Current == nil or Current1 == nil then
			return nil
		else
			return CreateElementFunction(Component, {
				item = Current.value,
				index = Current1,
				pending = p2.pending
			})
		end
	end, {
		readiness = p1.readiness or RecyclableViewReadinessModule.ReadyOnCommit,
		hideWhilePending = p1.hideWhilePending
	})
end

return {
	create = function(p1)
		-- upvalues: createItemViewType (copy), Axis (copy), CreateElementFunction (copy)
		return function(p2)
			-- upvalues: createItemViewType (upval), Axis (upval), CreateElementFunction (upval), p1 (copy)
			assert(type(p2) == "table", "createVirtualList: definition must be a table")
			local ItemViewType = nil
			
			if p2.itemComponent == nil then
				local ItemComponents = p2.itemComponents
				local GetItemComponentFunction = p2.getItemComponent
				assert(type(ItemComponents) == "table" and #ItemComponents > 0, "createVirtualList: itemComponents must be a non-empty array")
				assert(type(GetItemComponentFunction) == "function", "createVirtualList: getItemComponent must be a function")
				local T = {}
				
				for _, ItemComponent in ItemComponents do
					local ComponentFunction = ItemComponent.component
					assert(type(ComponentFunction) == "function", "createVirtualList: component must be a React component")
					assert(T[ComponentFunction] == nil, "createVirtualList: each component may be declared only once")
					T[ComponentFunction] = createItemViewType(ItemComponent)
				end
				ItemViewType = function(p3, p4)
					-- upvalues: GetItemComponentFunction (copy), T (copy)
					local Entry = T[GetItemComponentFunction(p3, p4)]
					assert(Entry ~= nil, "createVirtualList: getItemComponent returned an undeclared component")
					
					return Entry
				end
			else
				assert(type(p2.itemComponent) == "function", "createVirtualList: itemComponent must be a React component")
				assert(p2.itemComponents == nil, "createVirtualList: choose one definition form")
				ItemViewType = createItemViewType({
					component = p2.itemComponent,
					readiness = p2.readiness,
					hideWhilePending = p2.hideWhilePending
				})
			end
			return function(Tbl)
				-- upvalues: Axis (upval), ItemViewType (ref), CreateElementFunction (upval), p1 (upval)
				assert(Tbl.pinnedStartItem == nil and Tbl.pinnedEndItem == nil, "createVirtualList: pinned Items require VirtualList")
				local Copy = table.clone(Tbl)
				Copy.axis = Tbl.axis or Axis.Y
				Copy.itemType = ItemViewType
				
				return CreateElementFunction(p1, Copy)
			end
		end
	end
}