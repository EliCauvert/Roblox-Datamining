-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 42.0ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local Console = require(Parent.Shared).console
local DescribeError = require(Parent.Shared).describeError
local Dev = ReactGlobalsModule.__DEV__
local _ = require(Parent.Shared)
local _ = require(Parent.React)
local _ = require(script.Parent.ReactInternalTypes)
local _ = require(script.Parent.ReactFiberLane)
local GetComponentNameFunction = require(Parent.Shared).getComponentName
local ReactFiberFlagsModule = require(script.Parent.ReactFiberFlags)
local Placement = ReactFiberFlagsModule.Placement
local Deletion = ReactFiberFlagsModule.Deletion
local ReactSymbols = require(Parent.Shared).ReactSymbols
local GetIteratorFnFunction = ReactSymbols.getIteratorFn
local ReactElementType = ReactSymbols.REACT_ELEMENT_TYPE
local ReactFragmentType = ReactSymbols.REACT_FRAGMENT_TYPE
local ReactPortalType = ReactSymbols.REACT_PORTAL_TYPE
local ReactLazyType = ReactSymbols.REACT_LAZY_TYPE
local ReactBlockType = ReactSymbols.REACT_BLOCK_TYPE
local ReactWorkTagsModule = require(script.Parent.ReactWorkTags)
local _ = ReactWorkTagsModule.FunctionComponent
local _ = ReactWorkTagsModule.ClassComponent
local HostText = ReactWorkTagsModule.HostText
local HostPortal = ReactWorkTagsModule.HostPortal
local _ = ReactWorkTagsModule.ForwardRef
local Fragment = ReactWorkTagsModule.Fragment
local _ = ReactWorkTagsModule.SimpleMemoComponent
local Block = ReactWorkTagsModule.Block
local InvariantFunction = require(Parent.Shared).invariant
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local EnableLazyElements = ReactFeatureFlags.enableLazyElements
local EnableBlocksAPI = ReactFeatureFlags.enableBlocksAPI
local ReactFiberNewModule = require(script.Parent["ReactFiber.new"])
local CreateWorkInProgressFunction = ReactFiberNewModule.createWorkInProgress
local ResetWorkInProgressFunction = ReactFiberNewModule.resetWorkInProgress
local CreateFiberFromElementFunction = ReactFiberNewModule.createFiberFromElement
local CreateFiberFromFragmentFunction = ReactFiberNewModule.createFiberFromFragment
local CreateFiberFromTextFunction = ReactFiberNewModule.createFiberFromText
local CreateFiberFromPortalFunction = ReactFiberNewModule.createFiberFromPortal
local IsCompatibleFamilyForHotReloadingFunction = require(script.Parent["ReactFiberHotReloading.new"]).isCompatibleFamilyForHotReloading
local Module = {}
local Flag: boolean? = nil
local T = nil
local v1 = nil

local function v37(_, _) end

if Dev then
	Flag = false
	T = {}
	v1 = {}
	
	v37 = function(p1, p2)
		-- upvalues: InvariantFunction (copy), GetComponentNameFunction (copy), T (ref), Console (copy)
		if p1 == nil or type(p1) ~= "table" then return end
		if not p1._store or p1._store.validated or p1.key ~= nil then return end
		InvariantFunction(p1._store ~= nil and type(p1._store) == "table", "React Component in warnForMissingKey should have a _store. This error is likely caused by a bug in React. Please file an issue.")
		p1._store.validated = true
		local ComponentName = GetComponentNameFunction(p2.type) or "Component"
		
		if not T[ComponentName] then
			T[ComponentName] = true
			Console.error("Each child in a list should have a unique \"key\" prop. See https://reactjs.org/link/warning-keys for more information.")
		end
	end
end
local IsArrayFunction = Array.isArray

function coerceRef(p1, _, p2)
	-- upvalues: Dev (copy), GetComponentNameFunction (copy), Error1 (copy)
	local Ref = p2.ref
	
	if Ref ~= nil and type(Ref) == "string" then
		if not p2._owner or not p2._self or p2._owner.stateNode == p2._self then
			local ComponentName = if Dev then GetComponentNameFunction(p1.type) or "Component" else "<enable __DEV__ mode for component names>"
			error(Error1.new(string.format("Component \"%s\" contains the string ref \"%s\". Support for string refs has been removed. We recommend using useRef() or createRef() instead. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-string-ref", ComponentName, (tostring(Ref)))))
		end
		if not p2._owner then
			error("Expected ref to be a function or an object returned by React.createRef(), or nil.")
		end
	end
	return Ref
end

local function warnOnFunctionType(p1)
	-- upvalues: Dev (copy), GetComponentNameFunction (copy), v1 (ref), Console (copy)
	if Dev then
		local ComponentName = GetComponentNameFunction(p1.type) or "Component"
		
		if v1[ComponentName] then return end
		v1[ComponentName] = true
		Console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
	end
end

function resolveLazyType(p1)
	-- upvalues: DescribeError (copy)
	local Success, Result = xpcall(p1._init, DescribeError, p1._payload)
	
	return if Success then Result else p1
end

local function ChildReconciler(Enabled)
	-- upvalues: Deletion (copy), CreateWorkInProgressFunction (copy), ReactFeatureFlags (copy), Placement (copy), HostText (copy), CreateFiberFromTextFunction (copy), Dev (copy), IsCompatibleFamilyForHotReloadingFunction (copy), EnableBlocksAPI (copy), Block (copy), ReactLazyType (copy), ReactBlockType (copy), CreateFiberFromElementFunction (copy), HostPortal (copy), CreateFiberFromPortalFunction (copy), Fragment (copy), CreateFiberFromFragmentFunction (copy), ReactElementType (copy), ReactPortalType (copy), EnableLazyElements (copy), GetComponentNameFunction (copy), v1 (ref), Console (copy), ReactFragmentType (copy), v37 (ref), Flag (ref), IsArrayFunction (copy), GetIteratorFnFunction (copy)
	local function deleteChild(Return_, Sibling) --[[ Line: 357 | Recovered 13 calls inlined by the compiler ]]
		-- upvalues: Enabled (copy), Deletion (upval)
		if not Enabled then return end
		local Deletions = Return_.deletions
		
		if Deletions == nil then
			Return_.deletions = { Sibling }
			Return_.flags = bit32.bor(Return_.flags, Deletion)
		else
			table.insert(Deletions, Sibling)
		end
	end
	
	local function deleteRemainingChildren(p1, Sibling)
		-- upvalues: Enabled (copy), Deletion (upval), deleteChild (copy)
		if not Enabled then
			return nil
		end
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			deleteChild(p1, Sibling1)
			Sibling1 = Sibling1.sibling
		end
		return nil
	end
	
	local function mapRemainingChildren(_, Sibling)
		local Siblings = {}
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			if Sibling1.key == nil then
				Siblings[Sibling1.index] = Sibling1
			else
				Siblings[Sibling1.key] = Sibling1
			end
			Sibling1 = Sibling1.sibling
		end
		return Siblings
	end
	
	local function useFiber(p2, p3)
		-- upvalues: CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval)
		local WorkInProgress = CreateWorkInProgressFunction(p2, p3)
		WorkInProgress.index = 1
		
		if not ReactFeatureFlags.enableWorkLoopTrims then
			WorkInProgress.sibling = nil
		elseif WorkInProgress.sibling ~= nil then
			WorkInProgress.sibling = nil
			
			return WorkInProgress
		end
		return WorkInProgress
	end
	
	local function placeChild(Sibling, A, Index) --[[ Line: 430 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Enabled (copy), Placement (upval)
		Sibling.index = Index
		
		if not Enabled then
			return A
		end
		local Alternate = Sibling.alternate
		
		if Alternate == nil then
			Sibling.flags = bit32.bor(Sibling.flags, Placement)
			
			return A
		end
		local Index1 = Alternate.index
		
		if Index1 < A then
			Sibling.flags = bit32.bor(Sibling.flags, Placement)
			
			return A
		else
			return Index1
		end
	end
	
	local function placeSingleChild(p2) --[[ Line: 458 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Enabled (copy), Placement (upval)
		if Enabled and p2.alternate == nil then
			p2.flags = bit32.bor(p2.flags, Placement)
		end
		return p2
	end
	
	local function updateTextNode(Return_, p2, p3, p4)
		-- upvalues: HostText (upval), CreateFiberFromTextFunction (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval)
		if p2 == nil or p2.tag ~= HostText then
			local FiberFromText = CreateFiberFromTextFunction(p3, Return_.mode, p4)
			FiberFromText.return_ = Return_
			
			return FiberFromText
		end
		local WorkInProgress = CreateWorkInProgressFunction(p2, p3)
		WorkInProgress.index = 1
		
		if ReactFeatureFlags.enableWorkLoopTrims then
			if WorkInProgress.sibling ~= nil then
				WorkInProgress.sibling = nil
			end
		else
			WorkInProgress.sibling = nil
		end
		WorkInProgress.return_ = Return_
		
		return WorkInProgress
	end
	
	local function updateElement(Return_, p2, p3, p4, Key)
		-- upvalues: Dev (upval), IsCompatibleFamilyForHotReloadingFunction (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval), EnableBlocksAPI (upval), Block (upval), ReactLazyType (upval), ReactBlockType (upval), CreateFiberFromElementFunction (upval)
		if p2 ~= nil then
			if p2.elementType == p3.type or Dev and IsCompatibleFamilyForHotReloadingFunction(p2, p3) then
				local WorkInProgress = CreateWorkInProgressFunction(p2, p3.props)
				WorkInProgress.index = 1
				
				if ReactFeatureFlags.enableWorkLoopTrims then
					if WorkInProgress.sibling ~= nil then
						WorkInProgress.sibling = nil
					end
				else
					WorkInProgress.sibling = nil
				end
				if ReactFeatureFlags.enableWorkLoopTrims then
					local CoerceRefResult = coerceRef(Return_, p2, p3)
					
					if CoerceRefResult ~= nil or WorkInProgress.ref ~= nil then
						WorkInProgress.ref = CoerceRefResult
					end
				else
					WorkInProgress.ref = coerceRef(Return_, p2, p3)
				end
				WorkInProgress.return_ = Return_
				
				if Dev then
					WorkInProgress._debugSource = p3._source
					WorkInProgress._debugOwner = p3._owner
				end
				return WorkInProgress
			elseif EnableBlocksAPI and p2.tag == Block then
				local Type1 = p3.type
				
				if type(Type1) == "table" and Type1["$$typeof"] == ReactLazyType then
					Type1 = resolveLazyType(Type1)
				end
				if Type1["$$typeof"] == ReactBlockType and Type1._render == p2.type._render then
					local WorkInProgress = CreateWorkInProgressFunction(p2, p3.props)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					WorkInProgress.type = Type1
					
					if Dev then
						WorkInProgress._debugSource = p3._source
						WorkInProgress._debugOwner = p3._owner
					end
					return WorkInProgress
				end
			end
		end
		local FiberFromElement = CreateFiberFromElementFunction(p3, Return_.mode, p4, Key)
		FiberFromElement.ref = coerceRef(Return_, p2, p3)
		FiberFromElement.return_ = Return_
		
		return FiberFromElement
	end
	
	local function updatePortal(Return_, p2, p3, p4, Key)
		-- upvalues: HostPortal (upval), CreateFiberFromPortalFunction (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval)
		if p2 == nil or p2.tag ~= HostPortal or p2.stateNode.containerInfo ~= p3.containerInfo or p2.stateNode.implementation ~= p3.implementation then
			local FiberFromPortal = CreateFiberFromPortalFunction(p3, Return_.mode, p4, Key)
			FiberFromPortal.return_ = Return_
			
			return FiberFromPortal
		end
		local WorkInProgress = CreateWorkInProgressFunction(p2, p3.children or {})
		WorkInProgress.index = 1
		
		if ReactFeatureFlags.enableWorkLoopTrims then
			if WorkInProgress.sibling ~= nil then
				WorkInProgress.sibling = nil
			end
		else
			WorkInProgress.sibling = nil
		end
		WorkInProgress.return_ = Return_
		
		return WorkInProgress
	end
	
	local function updateFragment(Return_, p2, p3, p4, p5)
		-- upvalues: Fragment (upval), CreateFiberFromFragmentFunction (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval)
		if p2 == nil or p2.tag ~= Fragment then
			local FiberFromFragment = CreateFiberFromFragmentFunction(p3, Return_.mode, p4, p5)
			FiberFromFragment.return_ = Return_
			
			return FiberFromFragment
		end
		local WorkInProgress = CreateWorkInProgressFunction(p2, p3)
		WorkInProgress.index = 1
		
		if ReactFeatureFlags.enableWorkLoopTrims then
			if WorkInProgress.sibling ~= nil then
				WorkInProgress.sibling = nil
			end
		else
			WorkInProgress.sibling = nil
		end
		WorkInProgress.return_ = Return_
		
		return WorkInProgress
	end
	
	local function assignStableKey(Key, p2) --[[ Line: 604 | Recovered 3 calls inlined by the compiler ]]
		if p2.key == nil then
			local ValueType = type(Key)
			
			if ValueType == "string" or ValueType == "number" then
				p2.key = Key
				
				return
			end
			if ValueType == "table" then
				p2.key = tostring(Key)
			end
		end
	end
	
	local function resolveStableKey(Key, p2) --[[ Line: 623 | Recovered 9 calls inlined by the compiler ]]
		local Key1 = p2.key
		
		if Key1 == nil then
			local ValueType = type(Key)
			
			return if ValueType == "string" or ValueType == "number" then Key elseif ValueType == "table" then tostring(Key) else nil
		else
			return Key1
		end
	end
	
	local function createChild(Return_, InitResult, p2, Key)
		-- upvalues: ReactFeatureFlags (upval), ReactElementType (upval), CreateFiberFromElementFunction (upval), ReactPortalType (upval), CreateFiberFromPortalFunction (upval), ReactLazyType (upval), EnableLazyElements (upval), createChild (copy), CreateFiberFromFragmentFunction (upval), CreateFiberFromTextFunction (upval), Dev (upval), GetComponentNameFunction (upval), v1 (upval), Console (upval), assignStableKey (copy), resolveStableKey (copy)
		if InitResult == nil then
			return nil
		end
		local ValueType = type(InitResult)
		
		if ValueType == "table" then
			local Typeof = InitResult["$$typeof"]
			
			if ReactFeatureFlags.fixStableKeyMutation then
				if Typeof == ReactElementType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					local FiberFromElement = CreateFiberFromElementFunction(InitResult, Return_.mode, p2, ResolveStableKeyResult)
					FiberFromElement.ref = coerceRef(Return_, nil, InitResult)
					FiberFromElement.return_ = Return_
					
					return FiberFromElement
				elseif Typeof == ReactPortalType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					local FiberFromPortal = CreateFiberFromPortalFunction(InitResult, Return_.mode, p2, ResolveStableKeyResult)
					FiberFromPortal.return_ = Return_
					
					return FiberFromPortal
				elseif Typeof == ReactLazyType and EnableLazyElements then
					local Payload = InitResult._payload
					local InitFunction = InitResult._init
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					return createChild(Return_, InitFunction(Payload), p2, ResolveStableKeyResult)
				end
			else
				assignStableKey(Key, InitResult)
				if Typeof == ReactElementType then
					local FiberFromElement = CreateFiberFromElementFunction(InitResult, Return_.mode, p2)
					FiberFromElement.ref = coerceRef(Return_, nil, InitResult)
					FiberFromElement.return_ = Return_
					
					return FiberFromElement
				elseif Typeof == ReactPortalType then
					local FiberFromPortal = CreateFiberFromPortalFunction(InitResult, Return_.mode, p2)
					FiberFromPortal.return_ = Return_
					
					return FiberFromPortal
				elseif Typeof == ReactLazyType and EnableLazyElements then
					return createChild(Return_, InitResult._init(InitResult._payload), p2)
				end
			end
			local FiberFromFragment = CreateFiberFromFragmentFunction(InitResult, Return_.mode, p2, nil)
			FiberFromFragment.return_ = Return_
			
			return FiberFromFragment
		else
			if ValueType == "string" or ValueType == "number" then
				local FiberFromText = CreateFiberFromTextFunction(tostring(InitResult), Return_.mode, p2)
				FiberFromText.return_ = Return_
				
				return FiberFromText
			end
			if Dev and ValueType == "function" and Dev then
				local ComponentName = GetComponentNameFunction(Return_.type) or "Component"
				
				if not v1[ComponentName] then
					v1[ComponentName] = true
					Console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
				end
			end
			return nil
		end
	end
	
	local function updateSlot(Return_, p2, InitResult, p3, Key)
		-- upvalues: ReactFeatureFlags (upval), ReactElementType (upval), ReactFragmentType (upval), Fragment (upval), CreateFiberFromFragmentFunction (upval), CreateWorkInProgressFunction (upval), updateElement (copy), ReactPortalType (upval), updatePortal (copy), ReactLazyType (upval), EnableLazyElements (upval), updateSlot (copy), HostText (upval), CreateFiberFromTextFunction (upval), Dev (upval), GetComponentNameFunction (upval), v1 (upval), Console (upval), assignStableKey (copy), resolveStableKey (copy)
		if InitResult == nil then
			return nil
		end
		local Key1 = if p2 == nil then nil else p2.key
		local ValueType = type(InitResult)
		
		if ValueType == "table" then
			local Typeof = InitResult["$$typeof"]
			
			if ReactFeatureFlags.fixStableKeyMutation then
				if Typeof == ReactElementType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					if ResolveStableKeyResult ~= Key1 then
						return nil
					end
					if InitResult.type ~= ReactFragmentType then
						return (updateElement(Return_, p2, InitResult, p3, ResolveStableKeyResult))
					end
					local Children = InitResult.props.children
					
					if p2 == nil or p2.tag ~= Fragment then
						local FiberFromFragment = CreateFiberFromFragmentFunction(Children, Return_.mode, p3, Key1)
						FiberFromFragment.return_ = Return_
						
						return FiberFromFragment
					end
					local WorkInProgress = CreateWorkInProgressFunction(p2, Children)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					
					return WorkInProgress
				elseif Typeof == ReactPortalType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					return if ResolveStableKeyResult == Key1 then updatePortal(Return_, p2, InitResult, p3, ResolveStableKeyResult) else nil
				elseif Typeof == ReactLazyType and EnableLazyElements then
					local Payload = InitResult._payload
					local InitFunction = InitResult._init
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					return updateSlot(Return_, p2, InitFunction(Payload), p3, ResolveStableKeyResult)
				end
			else
				assignStableKey(Key, InitResult)
				if Typeof == ReactElementType then
					if InitResult.key ~= Key1 then
						return nil
					end
					if InitResult.type ~= ReactFragmentType then
						return (updateElement(Return_, p2, InitResult, p3))
					end
					local Children = InitResult.props.children
					
					if p2 == nil or p2.tag ~= Fragment then
						local FiberFromFragment = CreateFiberFromFragmentFunction(Children, Return_.mode, p3, Key1)
						FiberFromFragment.return_ = Return_
						
						return FiberFromFragment
					end
					local WorkInProgress = CreateWorkInProgressFunction(p2, Children)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					
					return WorkInProgress
				else
					if Typeof == ReactPortalType then
						return if InitResult.key == Key1 then updatePortal(Return_, p2, InitResult, p3) else nil
					end
					if Typeof == ReactLazyType and EnableLazyElements then
						return updateSlot(Return_, p2, InitResult._init(InitResult._payload), p3)
					end
				end
			end
			if Key1 ~= nil then
				return nil
			end
			if p2 == nil or p2.tag ~= Fragment then
				local FiberFromFragment = CreateFiberFromFragmentFunction(InitResult, Return_.mode, p3, nil)
				FiberFromFragment.return_ = Return_
				
				return FiberFromFragment
			end
			local WorkInProgress = CreateWorkInProgressFunction(p2, InitResult)
			WorkInProgress.index = 1
			
			if ReactFeatureFlags.enableWorkLoopTrims then
				if WorkInProgress.sibling ~= nil then
					WorkInProgress.sibling = nil
				end
			else
				WorkInProgress.sibling = nil
			end
			WorkInProgress.return_ = Return_
			
			return WorkInProgress
		elseif ValueType == "string" or ValueType == "number" then
			if Key1 ~= nil then
				return nil
			end
			local Text = tostring(InitResult)
			
			if p2 == nil or p2.tag ~= HostText then
				local FiberFromText = CreateFiberFromTextFunction(Text, Return_.mode, p3)
				FiberFromText.return_ = Return_
				
				return FiberFromText
			end
			local WorkInProgress = CreateWorkInProgressFunction(p2, Text)
			WorkInProgress.index = 1
			
			if ReactFeatureFlags.enableWorkLoopTrims then
				if WorkInProgress.sibling ~= nil then
					WorkInProgress.sibling = nil
				end
			else
				WorkInProgress.sibling = nil
			end
			WorkInProgress.return_ = Return_
			
			return WorkInProgress
		else
			if Dev and (ValueType == "function" and Dev) then
				local ComponentName = GetComponentNameFunction(Return_.type) or "Component"
				
				if not v1[ComponentName] then
					v1[ComponentName] = true
					Console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
				end
			end
			return nil
		end
	end
	
	local function updateFromMap(p2, Return_, Index, InitResult, p3, Key)
		-- upvalues: ReactFeatureFlags (upval), ReactElementType (upval), ReactFragmentType (upval), Fragment (upval), CreateFiberFromFragmentFunction (upval), CreateWorkInProgressFunction (upval), updateElement (copy), ReactPortalType (upval), updatePortal (copy), ReactLazyType (upval), EnableLazyElements (upval), updateFromMap (copy), HostText (upval), CreateFiberFromTextFunction (upval), Dev (upval), GetComponentNameFunction (upval), v1 (upval), Console (upval), assignStableKey (copy), resolveStableKey (copy)
		if InitResult == nil then
			return nil
		end
		local ValueType = type(InitResult)
		
		if ValueType == "table" then
			local Typeof = InitResult["$$typeof"]
			
			if ReactFeatureFlags.fixStableKeyMutation then
				if Typeof == ReactElementType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					local v2 = p2[if ResolveStableKeyResult == nil then Index else ResolveStableKeyResult]
					
					if InitResult.type ~= ReactFragmentType then
						return (updateElement(Return_, v2, InitResult, p3, ResolveStableKeyResult))
					end
					local Children = InitResult.props.children
					
					if v2 == nil or v2.tag ~= Fragment then
						local FiberFromFragment = CreateFiberFromFragmentFunction(Children, Return_.mode, p3, ResolveStableKeyResult)
						FiberFromFragment.return_ = Return_
						
						return FiberFromFragment
					end
					local WorkInProgress = CreateWorkInProgressFunction(v2, Children)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					
					return WorkInProgress
				elseif Typeof == ReactPortalType then
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					return (updatePortal(Return_, p2[if ResolveStableKeyResult == nil then Index else ResolveStableKeyResult], InitResult, p3, ResolveStableKeyResult))
				elseif Typeof == ReactLazyType and EnableLazyElements then
					local Payload = InitResult._payload
					local InitFunction = InitResult._init
					local ResolveStableKeyResult = resolveStableKey(Key, InitResult)
					return updateFromMap(p2, Return_, Index, InitFunction(Payload), p3, ResolveStableKeyResult)
				end
			else
				assignStableKey(Key, InitResult)
				if Typeof == ReactElementType then
					local v3 = p2[if InitResult.key == nil then Index else InitResult.key]
					
					if InitResult.type ~= ReactFragmentType then
						return (updateElement(Return_, v3, InitResult, p3))
					end
					local Children = InitResult.props.children
					local Key1 = InitResult.key
					
					if v3 == nil or v3.tag ~= Fragment then
						local FiberFromFragment = CreateFiberFromFragmentFunction(Children, Return_.mode, p3, Key1)
						FiberFromFragment.return_ = Return_
						
						return FiberFromFragment
					end
					local WorkInProgress = CreateWorkInProgressFunction(v3, Children)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					
					return WorkInProgress
				else
					if Typeof == ReactPortalType then
						return (updatePortal(Return_, p2[if InitResult.key == nil then Index else InitResult.key], InitResult, p3))
					end
					if Typeof == ReactLazyType and EnableLazyElements then
						return updateFromMap(p2, Return_, Index, InitResult._init(InitResult._payload), p3)
					end
				end
			end
			local v4 = p2[Index]
			
			if v4 == nil or v4.tag ~= Fragment then
				local FiberFromFragment = CreateFiberFromFragmentFunction(InitResult, Return_.mode, p3, nil)
				FiberFromFragment.return_ = Return_
				
				return FiberFromFragment
			end
			local WorkInProgress = CreateWorkInProgressFunction(v4, InitResult)
			WorkInProgress.index = 1
			
			if ReactFeatureFlags.enableWorkLoopTrims then
				if WorkInProgress.sibling ~= nil then
					WorkInProgress.sibling = nil
				end
			else
				WorkInProgress.sibling = nil
			end
			WorkInProgress.return_ = Return_
			
			return WorkInProgress
		elseif ValueType == "string" or ValueType == "number" then
			local v5 = p2[Index] or nil
			local Text = tostring(InitResult)
			
			if v5 == nil or v5.tag ~= HostText then
				local FiberFromText = CreateFiberFromTextFunction(Text, Return_.mode, p3)
				FiberFromText.return_ = Return_
				
				return FiberFromText
			end
			local WorkInProgress = CreateWorkInProgressFunction(v5, Text)
			WorkInProgress.index = 1
			
			if ReactFeatureFlags.enableWorkLoopTrims then
				if WorkInProgress.sibling ~= nil then
					WorkInProgress.sibling = nil
				end
			else
				WorkInProgress.sibling = nil
			end
			WorkInProgress.return_ = Return_
			
			return WorkInProgress
		else
			if Dev and (ValueType == "function" and Dev) then
				local ComponentName = GetComponentNameFunction(Return_.type) or "Component"
				
				if not v1[ComponentName] then
					v1[ComponentName] = true
					Console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
				end
			end
			return nil
		end
	end
	
	local function warnOnInvalidKey(InitResult, p4, p5)
		-- upvalues: Dev (upval), ReactElementType (upval), ReactPortalType (upval), v37 (upval), Console (upval), ReactLazyType (upval), EnableLazyElements (upval), warnOnInvalidKey (copy)
		if Dev then
			if InitResult == nil or type(InitResult) ~= "table" then
				return p4
			end
			local Typeof = InitResult["$$typeof"]
			
			if Typeof == ReactElementType or Typeof == ReactPortalType then
				v37(InitResult, p5)
				local Key = InitResult.key
				
				if type(Key) ~= "string" then
					return p4
				elseif p4 == nil then
					p4 = { [Key] = true }
					
					return p4
				elseif p4[Key] then
					Console.error("Encountered two children with the same key, `%s`. Keys should be unique so that components maintain their identity across updates. Non-unique keys may cause children to be duplicated and/or omitted — the behavior is unsupported and could change in a future version.", Key)
					
					return p4
				else
					p4[Key] = true
					
					return p4
				end
			elseif Typeof == ReactLazyType and EnableLazyElements then
				warnOnInvalidKey(InitResult._init(InitResult._payload), p4, p5)
			end
		end
		return p4
	end
	
	local function reconcileChildrenArray(Return, Sibling, Children, p4)
		-- upvalues: Dev (upval), warnOnInvalidKey (copy), updateSlot (copy), Enabled (copy), Deletion (upval), Placement (upval), createChild (copy), mapRemainingChildren (copy), updateFromMap (copy), deleteChild (copy), placeChild (copy)
		if Dev then
			local v6 = nil
			
			for _, Child in Children do
				v6 = warnOnInvalidKey(Child, v6, Return)
			end
		end
		local v7 = nil
		local v8 = nil
		local Sibling1 = Sibling
		local A = 1
		local Index = 1
		local CountChildren = #Children
		local Sibling2 = nil
		while Sibling1 ~= nil and Index <= CountChildren do
			if Index < Sibling1.index then
				Sibling2 = Sibling1
				Sibling1 = nil
			else
				Sibling2 = Sibling1.sibling
			end
			local Child1 = Children[Index]
			local UpdateSlotResult = if Child1 == nil or type(Child1) ~= "table" or Child1["$$typeof"] == nil then updateSlot(Return, Sibling1, Child1, p4) else updateSlot(Return, Sibling1, Child1, p4, Index)
			
			if UpdateSlotResult == nil then
				if Sibling1 ~= nil then break end
				Sibling1 = Sibling2
				break
			end
			if Enabled and Sibling1 and UpdateSlotResult.alternate == nil and Enabled then
				local Deletions1 = Return.deletions
				
				if Deletions1 == nil then
					Return.deletions = { Sibling1 }
					Return.flags = bit32.bor(Return.flags, Deletion)
				else
					table.insert(Deletions1, Sibling1)
				end
			end
			local B: number = A
			A = placeChild(UpdateSlotResult, B, Index)
			if v8 == nil then
				v7 = UpdateSlotResult
			else
				v8.sibling = UpdateSlotResult
			end
			v8 = UpdateSlotResult
			Sibling1 = Sibling2
			Index += 1
		end
		if CountChildren < Index then
			if not Enabled then
				return v7
			end
			local Sibling3 = Sibling1
			while Sibling3 ~= nil do
				deleteChild(Return, Sibling3)
				Sibling3 = Sibling3.sibling
			end
			return v7
		elseif Sibling1 == nil then
			while Index <= CountChildren do
				local Child3 = Children[Index]
				local Child4 = if Child3 == nil or type(Child3) ~= "table" or Child3["$$typeof"] == nil then createChild(Return, Child3, p4) else createChild(Return, Child3, p4, Index)
				
				if Child4 == nil then
					Index += 1
					continue
				else
					local D: number = A
					A = placeChild(Child4, D, Index)
					if v8 == nil then
						v7 = Child4
					else
						v8.sibling = Child4
					end
					v8 = Child4
					Index += 1
				end
			end
			return v7
		else
			local MapRemainingChildrenResult = mapRemainingChildren(Return, Sibling1)
			while Index <= CountChildren do
				local Child2 = Children[Index]
				local UpdateFromMapResult = if Child2 == nil or type(Child2) ~= "table" or Child2["$$typeof"] == nil then updateFromMap(MapRemainingChildrenResult, Return, Index, Child2, p4) else updateFromMap(MapRemainingChildrenResult, Return, Index, Child2, p4, Index)
				
				if UpdateFromMapResult ~= nil then
					if Enabled and UpdateFromMapResult.alternate ~= nil then
						MapRemainingChildrenResult[if UpdateFromMapResult.key == nil then Index else UpdateFromMapResult.key] = nil
					end
					local C: number = A
					A = placeChild(UpdateFromMapResult, C, Index)
					if v8 == nil then
						v7 = UpdateFromMapResult
					else
						v8.sibling = UpdateFromMapResult
					end
					v8 = UpdateFromMapResult
				end
				Index += 1
			end
			if Enabled then
				for _, Value in MapRemainingChildrenResult do
					if Enabled then
						local Deletions = Return.deletions
						
						if Deletions == nil then
							Return.deletions = { Value }
							Return.flags = bit32.bor(Return.flags, Deletion)
						else
							table.insert(Deletions, Value)
						end
					end
				end
			end
			return v7
		end
	end
	
	local function reconcileChildrenIterator(Return, Sibling, Children, p5, Callback)
		-- upvalues: Dev (upval), Flag (upval), Console (upval), warnOnInvalidKey (copy), updateSlot (copy), Enabled (copy), Deletion (upval), Placement (upval), createChild (copy), mapRemainingChildren (copy), updateFromMap (copy), deleteChild (copy), placeChild (copy)
		if Dev then
			if Children.entries == Callback then
				if not Flag then
					Console.error("Using Maps as children is not supported. Use an array of keyed ReactElements instead.")
				end
				Flag = true
			end
			local CallbackResult1 = Callback(Children)
			
			if CallbackResult1 then
				local v9 = nil
				local v10 = CallbackResult1.next()
				while not v10.done do
					v10 = CallbackResult1.next()
					v9 = warnOnInvalidKey(v10.value, v9, Return)
				end
			end
		end
		local CallbackResult = Callback(Children)
		local v11 = nil
		local v12 = nil
		local Sibling1 = Sibling
		local A = 1
		local Index = 1
		local v13 = CallbackResult.next()
		local Sibling2 = nil
		while Sibling1 ~= nil and not v13.done do
			if Index < Sibling1.index then
				Sibling2 = Sibling1
				Sibling1 = nil
			else
				Sibling2 = Sibling1.sibling
			end
			local UpdateSlotResult = updateSlot(Return, Sibling1, v13.value, p5, v13.key)
			
			if UpdateSlotResult == nil then
				if Sibling1 ~= nil then break end
				Sibling1 = Sibling2
				break
			end
			if Enabled and Sibling1 and UpdateSlotResult.alternate == nil and Enabled then
				local Deletions = Return.deletions
				
				if Deletions == nil then
					Return.deletions = { Sibling1 }
					Return.flags = bit32.bor(Return.flags, Deletion)
				else
					table.insert(Deletions, Sibling1)
				end
			end
			local B: number = A
			A = placeChild(UpdateSlotResult, B, Index)
			if v12 == nil then
				v11 = UpdateSlotResult
			else
				v12.sibling = UpdateSlotResult
			end
			v12 = UpdateSlotResult
			Sibling1 = Sibling2
			Index += 1
			v13 = CallbackResult.next()
		end
		if v13.done then
			if not Enabled then
				return v11
			end
			local Sibling3 = Sibling1
			while Sibling3 ~= nil do
				deleteChild(Return, Sibling3)
				Sibling3 = Sibling3.sibling
			end
			return v11
		elseif Sibling1 == nil then
			while not v13.done do
				local Child = createChild(Return, v13.value, p5, v13.key)
				
				if Child == nil then
					Index += 1
					v13 = CallbackResult.next()
					continue
				else
					local C: number = A
					A = placeChild(Child, C, Index)
					if v12 == nil then
						v11 = Child
					else
						v12.sibling = Child
					end
					v12 = Child
					Index += 1
					v13 = CallbackResult.next()
				end
			end
			return v11
		else
			local v14 = nil
			while not v13.done do
				if not v14 then
					v14 = mapRemainingChildren(Return, Sibling1)
				end
				local UpdateFromMapResult = updateFromMap(v14, Return, Index, v13.value, p5, v13.key)
				
				if UpdateFromMapResult ~= nil then
					if Enabled and UpdateFromMapResult.alternate ~= nil then
						if UpdateFromMapResult.key == nil then
							v14[Index] = nil
						else
							v14[UpdateFromMapResult.key] = nil
						end
					end
					local D: number = A
					A = placeChild(UpdateFromMapResult, D, Index)
					if v12 == nil then
						v11 = UpdateFromMapResult
					else
						v12.sibling = UpdateFromMapResult
					end
					v12 = UpdateFromMapResult
				end
				Index += 1
				v13 = CallbackResult.next()
			end
			if Enabled then
				for _, Value in v14 do
					if Enabled then
						local Deletions = Return.deletions
						
						if Deletions == nil then
							Return.deletions = { Value }
							Return.flags = bit32.bor(Return.flags, Deletion)
						else
							table.insert(Deletions, Value)
						end
					end
				end
			end
			return v11
		end
	end
	
	local function reconcileSingleTextNode(Return_, Sibling, p6, p7)
		-- upvalues: HostText (upval), Enabled (copy), Deletion (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval), CreateFiberFromTextFunction (upval), deleteChild (copy)
		if Sibling == nil or Sibling.tag ~= HostText then
			if Enabled then
				local Sibling3 = Sibling
				while Sibling3 ~= nil do
					deleteChild(Return_, Sibling3)
					Sibling3 = Sibling3.sibling
				end
			end
			local FiberFromText = CreateFiberFromTextFunction(p6, Return_.mode, p7)
			FiberFromText.return_ = Return_
			
			return FiberFromText
		else
			local Sibling1 = Sibling.sibling
			
			if Enabled then
				local Sibling2 = Sibling1
				while Sibling2 ~= nil do
					deleteChild(Return_, Sibling2)
					Sibling2 = Sibling2.sibling
				end
			end
			local WorkInProgress = CreateWorkInProgressFunction(Sibling, p6)
			WorkInProgress.index = 1
			
			if ReactFeatureFlags.enableWorkLoopTrims then
				if WorkInProgress.sibling ~= nil then
					WorkInProgress.sibling = nil
				end
			else
				WorkInProgress.sibling = nil
			end
			WorkInProgress.return_ = Return_
			
			return WorkInProgress
		end
	end
	
	local function reconcileSingleElement(Return_, Sibling, Children, p8)
		-- upvalues: Fragment (upval), ReactFragmentType (upval), Enabled (copy), Deletion (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval), Dev (upval), IsCompatibleFamilyForHotReloadingFunction (upval), CreateFiberFromFragmentFunction (upval), CreateFiberFromElementFunction (upval), deleteChild (copy)
		local Key = Children.key
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			if Sibling1.key == Key then
				if Sibling1.tag == Fragment then
					if Children.type == ReactFragmentType then
						local Sibling2 = Sibling1.sibling
						
						if Enabled then
							local Sibling3 = Sibling2
							while Sibling3 ~= nil do
								deleteChild(Return_, Sibling3)
								Sibling3 = Sibling3.sibling
							end
						end
						local WorkInProgress = CreateWorkInProgressFunction(Sibling1, Children.props.children)
						WorkInProgress.index = 1
						
						if ReactFeatureFlags.enableWorkLoopTrims then
							if WorkInProgress.sibling ~= nil then
								WorkInProgress.sibling = nil
							end
						else
							WorkInProgress.sibling = nil
						end
						WorkInProgress.return_ = Return_
						
						if Dev then
							WorkInProgress._debugSource = Children._source
							WorkInProgress._debugOwner = Children._owner
						end
						return WorkInProgress
					end
				elseif Sibling1.elementType == Children.type or Dev and IsCompatibleFamilyForHotReloadingFunction(Sibling1, Children) then
					local Sibling4 = Sibling1.sibling
					
					if Enabled then
						local Sibling5 = Sibling4
						while Sibling5 ~= nil do
							deleteChild(Return_, Sibling5)
							Sibling5 = Sibling5.sibling
						end
					end
					local WorkInProgress = CreateWorkInProgressFunction(Sibling1, Children.props)
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					if ReactFeatureFlags.enableWorkLoopTrims then
						local CoerceRefResult = coerceRef(Return_, Sibling1, Children)
						
						if CoerceRefResult ~= nil or WorkInProgress.ref ~= nil then
							WorkInProgress.ref = CoerceRefResult
						end
					else
						WorkInProgress.ref = coerceRef(Return_, Sibling1, Children)
					end
					WorkInProgress.return_ = Return_
					
					if Dev then
						WorkInProgress._debugSource = Children._source
						WorkInProgress._debugOwner = Children._owner
					end
					return WorkInProgress
				end
				if not Enabled then break end
				local Sibling6 = Sibling1
				while Sibling6 ~= nil do
					deleteChild(Return_, Sibling6)
					Sibling6 = Sibling6.sibling
				end
				break
			end
			deleteChild(Return_, Sibling1)
			Sibling1 = Sibling1.sibling
		end
		if Children.type == ReactFragmentType then
			local FiberFromFragment = CreateFiberFromFragmentFunction(Children.props.children, Return_.mode, p8, Children.key)
			FiberFromFragment.return_ = Return_
			
			return FiberFromFragment
		else
			local FiberFromElement = CreateFiberFromElementFunction(Children, Return_.mode, p8)
			FiberFromElement.ref = coerceRef(Return_, Sibling, Children)
			FiberFromElement.return_ = Return_
			
			return FiberFromElement
		end
	end
	
	local function reconcileSinglePortal(Return_, Sibling, Children, p9)
		-- upvalues: HostPortal (upval), Enabled (copy), Deletion (upval), CreateWorkInProgressFunction (upval), ReactFeatureFlags (upval), CreateFiberFromPortalFunction (upval), deleteChild (copy)
		local Key = Children.key
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			if Sibling1.key == Key then
				if Sibling1.tag == HostPortal and Sibling1.stateNode.containerInfo == Children.containerInfo and Sibling1.stateNode.implementation == Children.implementation then
					local Sibling2 = Sibling1.sibling
					
					if Enabled then
						local Sibling3 = Sibling2
						while Sibling3 ~= nil do
							deleteChild(Return_, Sibling3)
							Sibling3 = Sibling3.sibling
						end
					end
					local WorkInProgress = CreateWorkInProgressFunction(Sibling1, Children.children or {})
					WorkInProgress.index = 1
					
					if ReactFeatureFlags.enableWorkLoopTrims then
						if WorkInProgress.sibling ~= nil then
							WorkInProgress.sibling = nil
						end
					else
						WorkInProgress.sibling = nil
					end
					WorkInProgress.return_ = Return_
					
					return WorkInProgress
				else
					if not Enabled then break end
					local Sibling4 = Sibling1
					while Sibling4 ~= nil do
						deleteChild(Return_, Sibling4)
						Sibling4 = Sibling4.sibling
					end
					break
				end
			end
			deleteChild(Return_, Sibling1)
			Sibling1 = Sibling1.sibling
		end
		local FiberFromPortal = CreateFiberFromPortalFunction(Children, Return_.mode, p9)
		FiberFromPortal.return_ = Return_
		
		return FiberFromPortal
	end
	
	local function reconcileChildFibers(Return, Sibling, InitResult, p10)
		-- upvalues: ReactFragmentType (upval), IsArrayFunction (upval), ReactElementType (upval), reconcileSingleElement (copy), Enabled (copy), Placement (upval), ReactPortalType (upval), reconcileSinglePortal (copy), ReactLazyType (upval), EnableLazyElements (upval), reconcileChildFibers (copy), reconcileChildrenArray (copy), reconcileSingleTextNode (copy), GetIteratorFnFunction (upval), reconcileChildrenIterator (copy), Dev (upval), GetComponentNameFunction (upval), v1 (upval), Console (upval), Deletion (upval), deleteChild (copy), placeSingleChild (copy)
		local ValueType = type(InitResult)
		
		if InitResult ~= nil and (ValueType == "table" and (InitResult.type == ReactFragmentType and InitResult.key == nil)) then
			InitResult = InitResult.props.children
			ValueType = type(InitResult)
		end
		local IsArray = IsArrayFunction(InitResult)
		
		if InitResult ~= nil and (ValueType == "table" and not IsArray) then
			local Typeof = InitResult["$$typeof"]
			
			if Typeof == ReactElementType then
				local ReconcileSingleElementResult = reconcileSingleElement(Return, Sibling, InitResult, p10)
				return placeSingleChild(ReconcileSingleElementResult)
			elseif Typeof == ReactPortalType then
				local ReconcileSinglePortalResult = reconcileSinglePortal(Return, Sibling, InitResult, p10)
				return placeSingleChild(ReconcileSinglePortalResult)
			elseif Typeof == ReactLazyType and EnableLazyElements then
				return reconcileChildFibers(Return, Sibling, InitResult._init(InitResult._payload), p10)
			end
		else
			if IsArray then
				return (reconcileChildrenArray(Return, Sibling, InitResult, p10))
			end
			if ValueType == "string" or ValueType == "number" then
				local ReconcileSingleTextNodeResult = reconcileSingleTextNode(Return, Sibling, tostring(InitResult), p10)
				return placeSingleChild(ReconcileSingleTextNodeResult)
			end
		end
		local IteratorFn = GetIteratorFnFunction(InitResult)
		
		if IteratorFn then
			return (reconcileChildrenIterator(Return, Sibling, InitResult, p10, IteratorFn))
		end
		if Dev and ValueType == "function" and Dev then
			local ComponentName = GetComponentNameFunction(Return.type) or "Component"
			
			if not v1[ComponentName] then
				v1[ComponentName] = true
				Console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
			end
		end
		if not Enabled then
			return nil
		end
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			deleteChild(Return, Sibling1)
			Sibling1 = Sibling1.sibling
		end
		return nil
	end
	
	return reconcileChildFibers
end

Module.reconcileChildFibers = ChildReconciler(true)
Module.mountChildFibers = ChildReconciler(false)

function Module:cloneChildFibers(Return_)
	-- upvalues: CreateWorkInProgressFunction (copy)
	if Return_.child == nil then return end
	local Child = Return_.child
	local WorkInProgress = CreateWorkInProgressFunction(Child, Child.pendingProps)
	Return_.child = WorkInProgress
	WorkInProgress.return_ = Return_
	while Child.sibling ~= nil do
		Child = Child.sibling
		WorkInProgress.sibling = CreateWorkInProgressFunction(Child, Child.pendingProps)
		WorkInProgress = WorkInProgress.sibling
		WorkInProgress.return_ = Return_
	end
	WorkInProgress.sibling = nil
end

function Module.resetChildFibers(p10, p11)
	-- upvalues: ResetWorkInProgressFunction (copy)
	local Child = p10.child
	while Child ~= nil do
		ResetWorkInProgressFunction(Child, p11)
		Child = Child.sibling
	end
end

return Module