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

return function(p1)
	-- upvalues: TypedReactModule (copy), CountHookSlotsModule (copy), labelOf (copy), CountNodesModule (copy)
	local CreateElementFunction = TypedReactModule.createElement
	local Renders = {}
	local HookSlots = {}
	local CountHookSlotsModuleResult = CountHookSlotsModule()
	local self = setmetatable({}, { __mode = "k" })
	local Typeof = TypedReactModule.memo(function()
		return nil
	end)["$$typeof"]
	
	local function _(Key)
		-- upvalues: self (copy), labelOf (upval), Renders (copy), CountHookSlotsModuleResult (copy), HookSlots (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			local LabelOfResult = labelOf(Key)
			local Key1 = if LabelOfResult == nil then Key else function(p2, p3)
				-- upvalues: Renders (upval), LabelOfResult (copy), CountHookSlotsModuleResult (upval), Key (copy), HookSlots (upval)
				Renders[LabelOfResult] = (Renders[LabelOfResult] or 0) + 1
				local Call = CountHookSlotsModuleResult.calls[LabelOfResult] or 0
				local Packed = table.pack(pcall(Key, p2, p3))
				CountHookSlotsModuleResult.leave((CountHookSlotsModuleResult.enter(LabelOfResult)))
				HookSlots[LabelOfResult] = math.max(HookSlots[LabelOfResult] or 0, (CountHookSlotsModuleResult.calls[LabelOfResult] or 0) - Call)
				
				if not Packed[1] then
					error(Packed[2], 0)
				end
				return table.unpack(Packed, 2, Packed.n)
			end
			self[Key] = Key1
			
			return Key1
		else
			return SelfEntry
		end
	end
	
	local _ = nil
	
	local function v13(Callback)
		-- upvalues: self (copy), labelOf (upval), Renders (copy), CountHookSlotsModuleResult (copy), HookSlots (copy), Typeof (copy), v13 (ref), TypedReactModule (copy)
		if type(Callback) == "function" then
			local SelfEntry = self[Callback]
			
			if SelfEntry == nil then
				local LabelOfResult = labelOf(Callback)
				local Callback1 = if LabelOfResult == nil then Callback else function(p2, p3)
					-- upvalues: Renders (upval), LabelOfResult (copy), CountHookSlotsModuleResult (upval), Callback (copy), HookSlots (upval)
					Renders[LabelOfResult] = (Renders[LabelOfResult] or 0) + 1
					local Call = CountHookSlotsModuleResult.calls[LabelOfResult] or 0
					local Packed = table.pack(pcall(Callback, p2, p3))
					CountHookSlotsModuleResult.leave((CountHookSlotsModuleResult.enter(LabelOfResult)))
					HookSlots[LabelOfResult] = math.max(HookSlots[LabelOfResult] or 0, (CountHookSlotsModuleResult.calls[LabelOfResult] or 0) - Call)
					
					if not Packed[1] then
						error(Packed[2], 0)
					end
					return table.unpack(Packed, 2, Packed.n)
				end
				self[Callback] = Callback1
				
				return Callback1
			else
				return SelfEntry
			end
		elseif type(Callback) ~= "table" or Callback["$$typeof"] ~= Typeof then
			return Callback
		else
			local SelfEntry = self[Callback]
			
			if SelfEntry == nil then
				local Type = v13(Callback.type)
				local Callback2 = if Type == Callback.type then Callback else TypedReactModule.memo(Type, Callback.compare)
				self[Callback] = Callback2
				
				return Callback2
			else
				return SelfEntry
			end
		end
	end
	
	local Flag = false
	
	function TypedReactModule.createElement(Key, ...)
		-- upvalues: CreateElementFunction (copy), v13 (ref)
		return CreateElementFunction(v13(Key), ...)
	end
	
	local function stop()
		-- upvalues: Flag (ref), TypedReactModule (copy), CreateElementFunction (copy), CountHookSlotsModuleResult (copy)
		if not Flag then
			Flag = true
			TypedReactModule.createElement = CreateElementFunction
			CountHookSlotsModuleResult.stop()
		end
	end
	
	local Success, Result = pcall(CountNodesModule, p1)
	
	if not Success then
		if not Flag then
			Flag = true
			TypedReactModule.createElement = CreateElementFunction
			CountHookSlotsModuleResult.stop()
		end
		error(Result, 0)
	end
	return {
		renders = Renders,
		hookSlots = HookSlots,
		nodes = Result,
		stop = stop
	}
end