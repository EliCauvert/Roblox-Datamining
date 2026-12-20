local _ = script:FindFirstAncestor("SessionizationDev").Parent.Parent

local function _(List, Name): boolean
	if List == nil then
		return false
	end
	for _, value in List do
		if value.name == Name then
			return true
		end
	end
	return false
end

return table.freeze({
	createFakeEngine = function()
		local config = { level1 = {} }
		local List = {}
		
		return {
			calls = List,
			getSession = function(_)
				return nil
			end,
			getMetadata = function(p1, p2)
				-- upvalues: config (copy)
				local Entry = config[p1]
				
				return if Entry == nil then nil else Entry[p2]
			end,
			sessionExists = function(p1): boolean
				-- upvalues: config (copy)
				return config[p1] ~= nil
			end,
			setSession = function(p1, Key, Name)
				-- upvalues: config (copy), List (copy)
				config[Key] = {}
				table.insert(List, `SetSession({p1}, {Key}, {Name})`)
			end,
			replaceSession = function(Key, Name)
				-- upvalues: config (copy), List (copy)
				config[Key] = {}
				table.insert(List, `ReplaceSession({Key}, {Name})`)
			end,
			removeSession = function(Key)
				-- upvalues: config (copy), List (copy)
				config[Key] = nil
				table.insert(List, `RemoveSession({Key})`)
			end,
			removeSessionsWithMetadataKey = function(p1)
				-- upvalues: config (copy), List (copy)
				for i, value in config do
					if value[p1] ~= nil then
						config[i] = nil
					end
				end
				table.insert(List, `RemoveSessionsWithMetadataKey({p1})`)
			end,
			setMetadata = function(p2, Key, p3)
				-- upvalues: config (copy), List (copy)
				local Entry = config[p2]
				
				if Entry ~= nil then
					Entry[Key] = p3
				end
				table.insert(List, `SetMetadata({p2}, {Key}, {p3})`)
			end
		}
	end,
	createLuaAppsSessionManager = function(p1, FakeEngine, Name)
		local config = { name = Name }
		local t = {}
		local Name1 = nil
		
		local function routeScoped(List)
			-- upvalues: FakeEngine (copy)
			local Flag = nil
			if List == nil then
				Flag = false
			else
				Flag = false
				
				for _, value in List do
					if value.name == "SearchPage" then
						Flag = true
						break
					end
				end
			end
			if not Flag then
				FakeEngine.removeSession("GameSearchAutocomplete")
				FakeEngine.removeSession("OmniSearch")
			end
			local Flag1 = nil
			if List == nil then
				Flag1 = false
			else
				Flag1 = false
				
				for _, value1 in List do
					if value1.name == "GameDetail" then
						Flag1 = true
						break
					end
				end
			end
			if not Flag1 then
				local Flag2 = nil
				if List == nil then
					Flag2 = false
				else
					Flag2 = false
					
					for _, value2 in List do
						if value2.name == "ExperienceDetail" then
							Flag2 = true
							break
						end
					end
				end
				if not Flag2 then
					FakeEngine.removeSession("gameDetailSource")
				end
			end
		end
		
		local function compute(p2)
			-- upvalues: p1 (copy)
			local v1 = nil
			local Config = nil
			local Level2bEntry = nil
			local v2 = nil
			local Level2aEntry = nil
			
			for i = #p2, 1, -1 do
				v2 = p2[i]
				Level2aEntry = p1.level2a[v2.name]
				Level2bEntry = p1.level2b[v2.name]
				
				if Level2aEntry ~= nil then
					v1 = { name = Level2aEntry, detail = v2.detail }
					
					if Level2bEntry == nil or Config ~= nil then break end
					Config = { name = Level2bEntry, detail = v2.detail }
					break
				end
				if Level2bEntry ~= nil and Config == nil then
					Config = { name = Level2bEntry, detail = v2.detail }
				end
			end
			local V15 = v1 or { name = "Unknown" }
			
			return V15, Config or { name = `{V15.name}Page` }
		end
		
		local function send(p3, p4, p5, p6)
			-- upvalues: FakeEngine (copy)
			if p5.name ~= p3.name or p6.name ~= p4.name then
				FakeEngine.removeSessionsWithMetadataKey("_deleteOnGameLeave")
			end
			if p5.detail ~= p3.detail or p5.name ~= p3.name then
				if FakeEngine.sessionExists("level2a") then
					FakeEngine.replaceSession("level2a", p5.name)
				else
					FakeEngine.setSession("level1", "level2a", p5.name)
				end
				if p6.name == nil and p4.name == nil then
					FakeEngine.setSession("level2a", "level2b", `{p5.name}Page`)
				end
			end
			if p6.detail ~= p4.detail or p6.name ~= p4.name then
				local Name = p6.name or `{p5.name}Page`
				
				if FakeEngine.sessionExists("level2b") then
					FakeEngine.replaceSession("level2b", Name)
					
					return
				end
				FakeEngine.setSession("level2a", "level2b", Name)
			end
		end
		
		return {
			mount = function()
				-- upvalues: routeScoped (copy), send (copy), config (ref), t (ref)
				routeScoped(nil)
				send({}, {}, config, t)
			end,
			processRoute = function(p3)
				-- upvalues: Name1 (ref), routeScoped (copy), compute (copy), send (copy), config (ref), t (ref)
				local Name = if #p3 > 0 then p3[#p3].name else nil
				
				if Name ~= Name1 then
					Name1 = Name
					routeScoped(p3)
				end
				local ComputeResult, ComputeResult2 = compute(p3)
				send(config, t, ComputeResult, ComputeResult2)
				config = ComputeResult
				t = ComputeResult2
			end
		}
	end,
	toLegacyRoute = function(List)
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, {
				name = value.identity.name,
				detail = value.detail,
				rnKey = value.key
			})
		end
		return List1
	end
})