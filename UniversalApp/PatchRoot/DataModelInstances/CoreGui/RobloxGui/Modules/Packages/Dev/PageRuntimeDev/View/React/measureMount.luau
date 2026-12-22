local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
local CountHookSlotsModule = require(script.Parent.countHookSlots)
local CountNodesModule = require(script.Parent.Parent.Parent.countNodes)

local function labelOf(Key)
	local DebugInfo: string = debug.info(Key, "s")
	
	if string.find(DebugInfo, ".View.", 1, true) == nil or string.find(DebugInfo, ".Foundation.", 1, true) ~= nil then
		return nil
	else
		local Match: string? = string.match(DebugInfo, "([^%.]+)$")
		
		return if Match == nil or not string.match(Match, "View$") and not string.match(Match, "Container$") then nil else Match
	end
end

local self = setmetatable({}, { __mode = "k" })

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), CountHookSlotsModule (copy), labelOf (copy), self (copy), CountNodesModule (copy)
	local CreateElementFunction = TypedReactModule.createElement
	local Renders = {}
	local HookSlots = {}
	local Providers = {}
	local Listeners = {}
	local SizeSubscriptions = {}
	local StyleTables = {}
	local self1 = setmetatable({}, { __mode = "k" })
	local ElementProps = {}
	local self2 = setmetatable({}, { __mode = "k" })
	local v1 = nil
	local CountHookSlotsModuleResult = CountHookSlotsModule()
	local self3 = setmetatable({}, { __mode = "k" })
	local Typeof = TypedReactModule.memo(function()
		return nil
	end)["$$typeof"]
	local P2 = p2 or {}
	
	local function wrapFunction(Key, p3)
		-- upvalues: self3 (copy), P2 (copy), labelOf (upval), Renders (copy), CountHookSlotsModuleResult (copy), v1 (ref), HookSlots (copy), self2 (copy)
		local SelfEntry = self3[Key]
		
		if SelfEntry ~= nil then
			return SelfEntry
		end
		local DebugInfo: string = debug.info(Key, "s")
		local P4 = p3 or (P2[string.match(DebugInfo, "([^%.]+)$") or ""] or (P2[debug.info(Key, "n")] or labelOf(Key)))
		local Key1 = if P4 == nil then Key else function(p4, p5)
			-- upvalues: Renders (upval), P4 (copy), CountHookSlotsModuleResult (upval), v1 (upval), Key (copy), HookSlots (upval)
			Renders[P4] = (Renders[P4] or 0) + 1
			local Call = CountHookSlotsModuleResult.calls[P4] or 0
			local v2 = v1
			v1 = P4
			local Packed = table.pack(pcall(Key, p4, p5))
			v1 = v2
			CountHookSlotsModuleResult.leave((CountHookSlotsModuleResult.enter(P4)))
			HookSlots[P4] = math.max(HookSlots[P4] or 0, (CountHookSlotsModuleResult.calls[P4] or 0) - Call)
			
			if not Packed[1] then
				error(Packed[2], 0)
			end
			return table.unpack(Packed, 2, Packed.n)
		end
		self3[Key] = Key1
		
		if P4 ~= nil then
			self2[Key1] = P4
		end
		return Key1
	end
	
	local _ = nil
	
	local function v23(Callback, p3)
		-- upvalues: P2 (copy), wrapFunction (copy), Typeof (copy), self3 (copy), v23 (ref), TypedReactModule (copy), self2 (copy)
		local P7 = p3 or P2[Callback]
		
		if type(Callback) == "function" then
			return (wrapFunction(Callback, P7))
		elseif type(Callback) ~= "table" or Callback["$$typeof"] ~= Typeof then
			return Callback
		else
			local SelfEntry = self3[Callback]
			
			if SelfEntry == nil then
				local Type = v23(Callback.type, P7)
				local Callback1 = if Type == Callback.type then Callback else TypedReactModule.memo(Type, Callback.compare)
				self3[Callback] = Callback1
				self2[Callback1] = self2[Type]
				
				return Callback1
			else
				return SelfEntry
			end
		end
	end
	
	local Flag = false
	local CreateElement = nil
	
	CreateElement = function(p3, List, ...)
		-- upvalues: Flag (ref), CreateElementFunction (copy), v1 (ref), Providers (copy), Listeners (copy), TypedReactModule (upval), SizeSubscriptions (copy), self1 (copy), StyleTables (copy), v23 (ref), self2 (copy), ElementProps (copy)
		if Flag then
			return CreateElementFunction(p3, List, ...)
		end
		if v1 ~= nil and type(p3) == "table" and p3._context ~= nil then
			Providers[v1] = (Providers[v1] or 0) + 1
		end
		if v1 ~= nil and type(p3) == "string" and type(List) == "table" then
			for i in List do
				if type(i) == "table" then
					Listeners[v1] = (Listeners[v1] or 0) + 1
				end
			end
		end
		if v1 ~= nil and type(List) == "table" and (List[TypedReactModule.Change.AbsoluteSize] ~= nil or List.onAbsoluteSizeChanged ~= nil) then
			SizeSubscriptions[v1] = (SizeSubscriptions[v1] or 0) + 1
		end
		if v1 ~= nil and type(List) == "table" and type(List.style) == "table" and not self1[List.style] then
			self1[List.style] = true
			StyleTables[v1] = (StyleTables[v1] or 0) + 1
		end
		local v2 = v23(p3)
		local SelfEntry = self2[v2]
		
		if SelfEntry ~= nil then
			ElementProps[SelfEntry] = List
		end
		return CreateElementFunction(v2, List, ...)
	end
	
	TypedReactModule.createElement = CreateElement
	
	local function stop()
		-- upvalues: Flag (ref), self (upval), CreateElement (ref), CreateElementFunction (copy), TypedReactModule (copy), CountHookSlotsModuleResult (copy)
		if not Flag then
			Flag = true
			self[CreateElement] = CreateElementFunction
			
			if TypedReactModule.createElement == CreateElement then
				local CreateElement1 = CreateElementFunction
				while self[CreateElement1] ~= nil do
					CreateElement1 = self[CreateElement1]
				end
				TypedReactModule.createElement = CreateElement1
			end
			CountHookSlotsModuleResult.stop()
		end
	end
	
	local Success, Result = pcall(CountNodesModule, p1)
	
	if not Success then
		if not Flag then
			Flag = true
			self[CreateElement] = CreateElementFunction
			
			if TypedReactModule.createElement == CreateElement then
				local CreateElement1 = CreateElementFunction
				while self[CreateElement1] ~= nil do
					CreateElement1 = self[CreateElement1]
				end
				TypedReactModule.createElement = CreateElement1
			end
			CountHookSlotsModuleResult.stop()
		end
		error(Result, 0)
	end
	return {
		renders = Renders,
		hookSlots = HookSlots,
		providers = Providers,
		listeners = Listeners,
		sizeSubscriptions = SizeSubscriptions,
		styleTables = StyleTables,
		elementProps = ElementProps,
		effects = CountHookSlotsModuleResult.effects,
		nodes = Result,
		stop = stop
	}
end