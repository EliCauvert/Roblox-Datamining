-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecyclerRobloxModule = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox)
local ReactModule = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContextModule = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext)
local RecyclableViewReadinessModule = require(ViewRecyclerReact.ReactAdapter.RecyclableViewReadiness)
local RecyclableViewRegistryModule = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewRegistry)
local ReparentableHost = ViewRecyclerRobloxModule.ReparentableHost
local _ = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableView)
local SignalsReactModule = require(ViewRecyclerReact.Parent.SignalsReact)
local CreateElementFunction = ReactModule.createElement

local function CommitObserver(p1)
	-- upvalues: SignalsReactModule (copy), ReactModule (copy)
	local ItemView = p1.itemView
	local UseSignalStateResult = SignalsReactModule.useSignalState(ItemView.contentRevision)
	ReactModule.useLayoutEffect(function()
		-- upvalues: ItemView (copy), UseSignalStateResult (copy)
		ItemView.commitContent(UseSignalStateResult)
	end, { UseSignalStateResult, ItemView.commitContent })
	
	return nil
end

return (ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FFlagViewRecyclerReact084 (copy), FFlagViewRecyclerReact08 (copy), ReparentableHost (copy), RecyclableViewRegistryModule (copy), CreateElementFunction (copy), SignalsReactModule (copy), RecyclableViewReadinessModule (copy), CommitObserver (copy), RecyclableViewContextModule (copy)
	local ItemView = p1.itemView
	local Signal = ItemView.signal
	local PortalFrameResult = ItemView.portalFrame(false)
	assert(PortalFrameResult ~= nil, "RecyclableViewHost: view host was destroyed before unmount")
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: ItemView (copy), Signal (copy)
		return {
			placement = ItemView.compositionPlacement,
			assignmentSignal = Signal,
			indexSignal = ItemView.indexSignal,
			itemSignal = ItemView.itemSignal,
			itemKeySignal = ItemView.itemKeySignal
		}
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), PortalFrameResult (copy), ReparentableHost (upval), ItemView (copy)
		local DetachFromPlaceholder = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else function(Parent)
			-- upvalues: PortalFrameResult (upval), ReparentableHost (upval)
			if PortalFrameResult.Parent == Parent then
				ReparentableHost.detach(PortalFrameResult)
			end
		end
		local BindHostResult = ItemView.bindHost({
			clearSelection = function()
				-- upvalues: ReparentableHost (upval), PortalFrameResult (upval)
				ReparentableHost.clearSelection(PortalFrameResult)
			end,
			detachFromPlaceholder = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else DetachFromPlaceholder
		})
		
		return function()
			-- upvalues: ReparentableHost (upval), PortalFrameResult (upval), BindHostResult (copy)
			ReparentableHost.detach(PortalFrameResult)
			BindHostResult()
		end
	end, { ItemView, PortalFrameResult })
	local Metadata = RecyclableViewRegistryModule.getMetadata(ItemView.itemViewType)
	assert(Metadata ~= nil, "RecyclableViewHost: unknown Recyclable view type")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateElementFunction (upval), Metadata (copy), ItemView (copy)
		return CreateElementFunction(Metadata.signalComponent, {
			itemSignal = ItemView.itemSignal,
			pending = ItemView.pending
		})
	end, { ItemView, Metadata })
	local UseSignalStateResult = SignalsReactModule.useSignalState(ItemView.hasItem)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseSignalStateResult (copy), ItemView (copy)
		if UseSignalStateResult then
			ItemView.setContentMounted(true)
			
			return function()
				-- upvalues: ItemView (upval)
				ItemView.setContentMounted(false)
			end
		else
			return nil
		end
	end, { UseSignalStateResult, ItemView })
	local T = {}
	
	if UseSignalStateResult then
		T.Content = UseMemoResult
	end
	if UseSignalStateResult and Metadata.readiness == RecyclableViewReadinessModule.ReadyOnCommit then
		T.Observer = CreateElementFunction(CommitObserver, { itemView = ItemView })
	end
	return p1.createPortal(CreateElementFunction(RecyclableViewContextModule.Provider, { value = UseStateResult }, T), PortalFrameResult)
end))