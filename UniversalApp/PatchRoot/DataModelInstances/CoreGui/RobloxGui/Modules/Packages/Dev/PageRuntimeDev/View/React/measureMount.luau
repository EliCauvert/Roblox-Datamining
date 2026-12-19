local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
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
	-- upvalues: TypedReactModule (copy), labelOf (copy), CountNodesModule (copy)
	local CreateElementFunction = TypedReactModule.createElement
	local Renders = {}
	local self = setmetatable({}, { __mode = "k" })
	local Typeof = TypedReactModule.memo(function()
		return nil
	end)["$$typeof"]
	
	local function _(Key)
		-- upvalues: self (copy), labelOf (upval), Renders (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			local LabelOfResult = labelOf(Key)
			local Key1 = if LabelOfResult == nil then Key else function(p2, p3)
				-- upvalues: Renders (upval), LabelOfResult (copy), Key (copy)
				Renders[LabelOfResult] = (Renders[LabelOfResult] or 0) + 1
				
				return Key(p2, p3)
			end
			self[Key] = Key1
			
			return Key1
		else
			return SelfEntry
		end
	end
	
	local _ = nil
	
	local function v10(Callback)
		-- upvalues: self (copy), labelOf (upval), Renders (copy), Typeof (copy), v10 (ref), TypedReactModule (copy)
		if type(Callback) == "function" then
			local SelfEntry = self[Callback]
			
			if SelfEntry == nil then
				local LabelOfResult = labelOf(Callback)
				local Callback1 = if LabelOfResult == nil then Callback else function(p2, p3)
					-- upvalues: Renders (upval), LabelOfResult (copy), Callback (copy)
					Renders[LabelOfResult] = (Renders[LabelOfResult] or 0) + 1
					
					return Callback(p2, p3)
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
				local Type = v10(Callback.type)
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
		-- upvalues: CreateElementFunction (copy), v10 (ref)
		return CreateElementFunction(v10(Key), ...)
	end
	
	local function stop()
		-- upvalues: Flag (ref), TypedReactModule (copy), CreateElementFunction (copy)
		if not Flag then
			Flag = true
			TypedReactModule.createElement = CreateElementFunction
		end
	end
	
	local Success, Result = pcall(CountNodesModule, p1)
	
	if not Success then
		if not Flag then
			Flag = true
			TypedReactModule.createElement = CreateElementFunction
		end
		error(Result, 0)
	end
	return { renders = Renders, nodes = Result, stop = stop }
end