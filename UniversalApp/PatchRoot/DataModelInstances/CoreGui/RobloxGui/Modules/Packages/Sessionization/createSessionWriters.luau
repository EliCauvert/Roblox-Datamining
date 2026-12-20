local Sessionization = require(script:FindFirstAncestor("Sessionization").Parent.Host.createLogger)("Sessionization")

local function _(Identifier, p1)
	-- upvalues: Sessionization (copy)
	local Success, Result = pcall(p1)
	
	if not Success then
		Sessionization.warning(`{Identifier}: {tostring(Result)}`, { identifier = Identifier })
	end
end

local function writerOf(p1, Callback)
	-- upvalues: Sessionization (copy)
	local Identifier = p1.identifier
	local Tag = p1.tag or Identifier
	
	return {
		set = function(p2, p3)
			-- upvalues: Identifier (copy), Callback (copy), p1 (copy), Tag (copy), Sessionization (upval)
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), p1 (upval), Identifier (upval), p3 (copy), Tag (upval), p2 (copy)
				local CallbackResult = Callback()
				local ExclusiveGroup = p1.exclusiveGroup
				
				if not p1.metadataOnly then
					if ExclusiveGroup ~= nil then
						CallbackResult.removeSessionsWithMetadataKey(ExclusiveGroup)
					end
					CallbackResult.setSession(p1.parent, Identifier, p1.dynamicTag and p3 or Tag)
				elseif not CallbackResult.sessionExists(Identifier) then return end
				if ExclusiveGroup ~= nil then
					CallbackResult.setMetadata(Identifier, ExclusiveGroup, "True")
				end
				if p1.deleteOnGameLeave then
					CallbackResult.setMetadata(Identifier, "_deleteOnGameLeave", "True")
				end
				if p2 ~= nil and p1.metadata ~= nil then
					for _, value in p1.metadata do
						local v1 = p2[value]
						
						if v1 ~= nil then
							CallbackResult.setMetadata(Identifier, value, v1)
						end
					end
				end
			end)
			
			if not Success then
				Sessionization.warning(`{Identifier}: {tostring(Result)}`, { identifier = Identifier })
			end
		end,
		setMetadata = function(Identifier1, ExclusiveGroup)
			-- upvalues: Identifier (copy), Callback (copy), Sessionization (upval)
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), Identifier (upval), Identifier1 (copy), ExclusiveGroup (copy)
				local CallbackResult = Callback()
				
				if CallbackResult.sessionExists(Identifier) then
					CallbackResult.setMetadata(Identifier, Identifier1, ExclusiveGroup)
				end
			end)
			
			if not Success then
				Sessionization.warning(`{Identifier}: {tostring(Result)}`, { identifier = Identifier })
			end
		end,
		remove = function()
			-- upvalues: Identifier (copy), Callback (copy), Sessionization (upval)
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), Identifier (upval)
				Callback().removeSession(Identifier)
			end)
			
			if not Success then
				Sessionization.warning(`{Identifier}: {tostring(Result)}`, { identifier = Identifier })
			end
		end,
		exists = function(): boolean
			-- upvalues: Callback (copy), Identifier (copy)
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), Identifier (upval)
				return Callback().sessionExists(Identifier)
			end)
			
			return Success and Result == true
		end,
		getMetadata = function(p4)
			-- upvalues: Callback (copy), Identifier (copy)
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), Identifier (upval), p4 (copy)
				return Callback().getMetadata(Identifier, p4)
			end)
			
			return if Success then Result else nil
		end
	}
end

return function(List, p2)
	-- upvalues: writerOf (copy)
	local Tbl = {}
	
	for _, value in List do
		Tbl[value.identifier] = writerOf(value, p2)
	end
	return table.freeze(Tbl)
end