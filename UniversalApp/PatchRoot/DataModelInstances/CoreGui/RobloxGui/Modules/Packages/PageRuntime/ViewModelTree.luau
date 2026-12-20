local Parent = script:FindFirstAncestor("PageRuntime").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local SignalsModule = require(Parent.Signals)
local FocusRuleOfModule = require(script.Parent.focusRuleOf)
local PageRuntimeRefBoxes = HostScopeModule.declare("PageRuntime.refBoxes", function()
	return (setmetatable({}, { __mode = "kv" }))
end)

local function NO_REF()
	return nil
end

local PageRuntimeViewModelTree = HostScopeModule.declare("PageRuntime.viewModelTree", function()
	-- upvalues: SignalsModule (copy)
	local Roots = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	return {
		roots = Roots,
		rootPage = {},
		bump = function()
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(Signal(false) + 1)
		end,
		tree = {
			roots = function()
				-- upvalues: Roots (copy)
				return Roots
			end,
			find = function(p1, Keys)
				-- upvalues: Roots (copy)
				local Root = Roots[p1]
				local v1 = nil
				
				for _, key in Keys do
					if Root == nil then
						return nil
					end
					v1 = nil
					
					for _, child in Root.children do
						if child.key == key or child.name == key then
							v1 = child
							break
						end
					end
					Root = v1
				end
				return Root
			end,
			changed = Signal
		},
		focusRefs = setmetatable({}, { __mode = "k" }),
		pages = setmetatable({}, { __mode = "k" }),
		parentRecords = setmetatable({}, { __mode = "k" })
	}
end)

local function rootNode(GetResult, Key, Name)
	local Root = GetResult.roots[Key]
	
	if Root == nil then
		Root = { viewModel = nil, name = Name, key = Key, children = {} }
		GetResult.roots[Key] = Root
	end
	return Root
end

local function _(p2, p3)
	local Root = p2.roots[p3]
	
	if Root and #Root.children == 0 and not p2.rootPage[p3] then
		p2.roots[p3] = nil
	end
end

local _ = function(p2)
	-- upvalues: PageRuntimeViewModelTree (copy), NO_REF (copy)
	return PageRuntimeViewModelTree.get().focusRefs[p2] or NO_REF
end

return table.freeze({
	defaultFocusRefBoxOf = function(p2)
		-- upvalues: PageRuntimeViewModelTree (copy), NO_REF (copy), PageRuntimeRefBoxes (copy), SignalsModule (copy)
		local FocusRef = PageRuntimeViewModelTree.get().focusRefs[p2] or NO_REF
		local GetResultEntry = PageRuntimeRefBoxes.get()[FocusRef]
		
		if GetResultEntry == nil then
			GetResultEntry = SignalsModule.createComputed(function(p3)
				-- upvalues: FocusRef (copy)
				return { ref = FocusRef(p3) }
			end)
			PageRuntimeRefBoxes.get()[FocusRef] = GetResultEntry
		end
		return GetResultEntry
	end,
	setDefaultFocusRef = function(p2, p3)
		-- upvalues: PageRuntimeViewModelTree (copy)
		PageRuntimeViewModelTree.get().focusRefs[p2] = p3
	end,
	setParentRecord = function(p2, p3)
		-- upvalues: PageRuntimeViewModelTree (copy)
		PageRuntimeViewModelTree.get().parentRecords[p2] = p3
	end,
	parentRecordOf = function(p2)
		-- upvalues: PageRuntimeViewModelTree (copy)
		return PageRuntimeViewModelTree.get().parentRecords[p2]
	end,
	recordsReleaser = function(p2)
		-- upvalues: PageRuntimeViewModelTree (copy)
		local GetResult = PageRuntimeViewModelTree.get()
		
		return function()
			-- upvalues: GetResult (copy), p2 (copy)
			GetResult.focusRefs[p2] = nil
			GetResult.parentRecords[p2] = nil
		end
	end,
	declaresFocus = function(p2, p3): boolean
		-- upvalues: PageRuntimeViewModelTree (copy), FocusRuleOfModule (copy)
		local ParentRecord = PageRuntimeViewModelTree.get().parentRecords[p2]
		
		return ParentRecord ~= nil and FocusRuleOfModule(ParentRecord, p3) ~= nil
	end,
	entryStateOf = function(p2)
		-- upvalues: PageRuntimeViewModelTree (copy)
		local ParentRecord = PageRuntimeViewModelTree.get().parentRecords[p2]
		
		return if ParentRecord == nil then nil else {
			attached = ParentRecord.attached,
			isActive = ParentRecord.inherited.isEntryActive
		}
	end,
	setPage = function(p2, p3)
		-- upvalues: PageRuntimeViewModelTree (copy)
		PageRuntimeViewModelTree.get().pages[p2] = p3
	end,
	pageOf = function(p2)
		-- upvalues: PageRuntimeViewModelTree (copy)
		return PageRuntimeViewModelTree.get().pages[p2]
	end,
	get = function()
		-- upvalues: PageRuntimeViewModelTree (copy)
		return PageRuntimeViewModelTree.get().tree
	end,
	holdRoot = function(Key, Name)
		-- upvalues: PageRuntimeViewModelTree (copy), rootNode (copy)
		local GetResult = PageRuntimeViewModelTree.get()
		local RootNodeResult = rootNode(GetResult, Key, Name)
		RootNodeResult.name = Name
		GetResult.rootPage[Key] = true
		GetResult.bump()
		local Flag = false
		
		return RootNodeResult, function(ViewModel)
			-- upvalues: RootNodeResult (copy), GetResult (copy)
			RootNodeResult.viewModel = ViewModel
			GetResult.bump()
		end, function()
			-- upvalues: Flag (ref), GetResult (copy), Key (copy), RootNodeResult (copy)
			if Flag then return end
			Flag = true
			
			if GetResult.roots[Key] ~= RootNodeResult then return end
			RootNodeResult.viewModel = nil
			GetResult.rootPage[Key] = nil
			local Root = GetResult.roots[Key]
			
			if Root and #Root.children == 0 and not GetResult.rootPage[Key] then
				GetResult.roots[Key] = nil
			end
			GetResult.bump()
		end
	end,
	register = function(Root, Value)
		-- upvalues: PageRuntimeViewModelTree (copy)
		local GetResult = PageRuntimeViewModelTree.get()
		table.insert(Root.children, Value)
		GetResult.bump()
		
		return function()
			-- upvalues: Root (copy), Value (copy), GetResult (copy)
			local FoundIndex: number? = table.find(Root.children, Value)
			
			if FoundIndex == nil then return end
			table.remove(Root.children, FoundIndex)
			
			if GetResult.roots[Root.key] == Root then
				local Key = Root.key
				local Root1 = GetResult.roots[Key]
				
				if Root1 and #Root1.children == 0 and not GetResult.rootPage[Key] then
					GetResult.roots[Key] = nil
				end
			end
			GetResult.bump()
		end
	end
})