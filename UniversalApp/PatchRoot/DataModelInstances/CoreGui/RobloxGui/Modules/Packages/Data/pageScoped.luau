local Parent = script:FindFirstAncestor("Data").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)

return function(p1, Callback)
	-- upvalues: HostScopeModule (copy), RuntimeHostModule (copy)
	local DeclareResult = HostScopeModule.declare(p1, function()
		return {
			byEntryKey = {},
			byScope = setmetatable({}, { __mode = "k" })
		}
	end)
	
	local function _(p2, p3)
		-- upvalues: Callback (copy), RuntimeHostModule (upval)
		local CallbackResult = Callback(RuntimeHostModule.getRuntimeHost())
		p2.onDispose(function()
			-- upvalues: p3 (copy), CallbackResult (copy)
			p3(CallbackResult)
			CallbackResult.dispose()
		end)
		
		return CallbackResult
	end
	
	return {
		create = Callback,
		get = function(p2, Key)
			-- upvalues: DeclareResult (copy), Callback (copy), RuntimeHostModule (upval)
			local GetResult = DeclareResult.get()
			
			if p2 == nil then
				local ByScope = GetResult.byScope
				local ByScopeEntry = ByScope[Key]
				
				if ByScopeEntry == nil then
					local function v14(p3)
						-- upvalues: ByScope (copy), Key (copy)
						if ByScope[Key] == p3 then
							ByScope[Key] = nil
						end
					end
					
					ByScopeEntry = Callback(RuntimeHostModule.getRuntimeHost())
					Key.onDispose(function()
						-- upvalues: v14 (copy), ByScopeEntry (copy)
						v14(ByScopeEntry)
						ByScopeEntry.dispose()
					end)
					ByScope[Key] = ByScopeEntry
				end
				return ByScopeEntry
			else
				local ByEntryKey = GetResult.byEntryKey
				local Key1 = p2.key
				local ByEntryKeyEntry = ByEntryKey[Key1]
				
				if ByEntryKeyEntry == nil then
					local Scope = p2.scope
					
					local function v13(p3)
						-- upvalues: ByEntryKey (copy), Key1 (copy)
						if ByEntryKey[Key1] == p3 then
							ByEntryKey[Key1] = nil
						end
					end
					
					ByEntryKeyEntry = Callback(RuntimeHostModule.getRuntimeHost())
					Scope.onDispose(function()
						-- upvalues: v13 (copy), ByEntryKeyEntry (copy)
						v13(ByEntryKeyEntry)
						ByEntryKeyEntry.dispose()
					end)
					ByEntryKey[Key1] = ByEntryKeyEntry
				end
				return ByEntryKeyEntry
			end
		end
	}
end