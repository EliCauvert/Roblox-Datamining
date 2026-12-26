-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CryoModule = require(script:FindFirstAncestor("UsageTracker").Parent.Cryo)
local IsReactComponentModule = require(script.Parent.isReactComponent)
local UsageGraphModule = require(script.Parent.UsageGraph)

return function(p1, p2, p3)
	-- upvalues: IsReactComponentModule (copy), CryoModule (copy), UsageGraphModule (copy)
	local JoinResults = {}
	local T = {}
	local Callback = p3 or IsReactComponentModule
	
	local function wrap(Text, List)
		-- upvalues: Callback (copy), JoinResults (copy), T (copy), wrap (copy), CryoModule (upval)
		local T1 = {}
		local T2 = {}
		
		for i, Value in List do
			if i ~= "__index" and typeof(i) == "string" then
				local Text1 = Text .. "." .. i
				
				if Callback(Value) then
					JoinResults[Text1] = {}
					T1[i] = Value
				elseif typeof(Value) == "table" and not T[Value] then
					T2[i] = wrap(Text1, Value)
				else
					T2[i] = Value
				end
				T[Value] = true
			end
		end
		return (setmetatable(T2, {
			__index = function(_, Text1)
				-- upvalues: T1 (copy), T2 (copy), Text (copy), JoinResults (upval), CryoModule (upval)
				local Entry = T1[Text1]
				
				if Entry then
					local Text2 = Text .. "." .. Text1
					local DebugInfo, DebugInfo2 = debug.info(2, "sl")
					JoinResults[Text2] = CryoModule.List.join(JoinResults[Text2], { { dmPath = DebugInfo, lineNumber = DebugInfo2 } })
					
					return Entry
				else
					return (rawget(T2, Text1))
				end
			end
		}))
	end
	
	local WrapResult = wrap(p1, p2)
	WrapResult[UsageGraphModule.UsageGraphKey] = JoinResults
	
	return WrapResult
end