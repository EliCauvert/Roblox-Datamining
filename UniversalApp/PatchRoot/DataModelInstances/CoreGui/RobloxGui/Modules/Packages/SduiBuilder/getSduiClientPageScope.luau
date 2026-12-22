local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local SignalsModule = require(Parent.Signals)
local SduiBuilderPageScopes = require(Parent.Host.HostScope).declare("SduiBuilder.pageScopes", function()
	return (setmetatable({}, { __mode = "v" }))
end)

local function _(p1, Key)
	-- upvalues: SignalsModule (copy)
	local v1 = p1[Key]
	
	if v1 then
		return v1
	else
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local config = { get = Signal, set = Signal2 }
		p1[Key] = config
		
		return config
	end
end

return function(p1)
	-- upvalues: SduiBuilderPageScopes (copy), SignalsModule (copy)
	local GetResultEntry = SduiBuilderPageScopes.get()[p1]
	
	if GetResultEntry then
		return GetResultEntry
	else
		local t = {}
		local config = {
			get = function(Key)
				-- upvalues: t (copy), SignalsModule (upval)
				local Entry = t[Key]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					local config = { get = Signal, set = Signal2 }
					t[Key] = config
					Entry1 = config
				end
				return Entry1.get(false)
			end,
			set = function(Key, p2)
				-- upvalues: t (copy), SignalsModule (upval)
				local Entry = t[Key]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					local config = { get = Signal, set = Signal2 }
					t[Key] = config
					Entry1 = config
				end
				Entry1.set(p2)
			end,
			getSignal = function(Key)
				-- upvalues: t (copy), SignalsModule (upval)
				local Entry = t[Key]
				local Entry1 = nil
				
				if Entry then
					Entry1 = Entry
				else
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					local config = { get = Signal, set = Signal2 }
					t[Key] = config
					Entry1 = config
				end
				return Entry1.get
			end
		}
		SduiBuilderPageScopes.get()[p1] = config
		
		return config
	end
end