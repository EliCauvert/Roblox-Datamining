local _ = script:FindFirstAncestor("PageRuntime").Parent
local ReadCommittingStoreModule = require(script.Parent.readCommittingStore)

local function _(p1)
	return if typeof(p1) == "string" and p1 ~= "" then p1 else nil
end

local function readSessionId(Session, p1, p2)
	-- upvalues: ReadCommittingStoreModule (copy)
	if Session == nil then
		return nil
	end
	local Store = Session.getStore()
	
	if p1.nextPage or p1.item ~= nil or Session.rotation ~= "perSend" then
		return Store.get()
	end
	local PrefetchPage = Session.prefetchPage
	local CommittingStoreModule = ReadCommittingStoreModule(Store)
	
	if PrefetchPage and CommittingStoreModule and CommittingStoreModule.getCommitted(false) == nil then
		local Success, Result = pcall(p2.popPrefetchSessionId, PrefetchPage)
		
		if Success and type(Result) == "string" and CommittingStoreModule.adopt(Result) then
			return Store.get()
		end
	end
	return Store.refresh()
end

return function(p1, p2, p3)
	-- upvalues: readSessionId (copy)
	local SessionId = readSessionId(p1.session, p3, p2)
	local RequestFields = p1.requestFields
	local Fields = {}
	
	if RequestFields then
		local OwnedFieldsResult = if p2.ownedFields then p2.ownedFields(p2.routeParameters, {
			cause = p3.cause,
			refresh = p3.refresh,
			nextPage = p3.nextPage,
			input = p3.input,
			item = p3.item,
			sessionId = SessionId
		}) else nil
		
		if OwnedFieldsResult then
			for i in OwnedFieldsResult do
				assert(RequestFields[i] and RequestFields[i].owned, `request field "{i}" is not a declared owned field`)
			end
		end
		local v1 = nil
		
		for i1, requestField in RequestFields do
			local Literal = nil
			
			if requestField.gate == nil or requestField.gate() then
				if requestField.session then
					Literal = SessionId
				elseif requestField.routeParameter == nil then
					if requestField.flag == nil then
						if requestField.literal == nil then
							if requestField.scopeField == nil then
								if requestField.owned then
									Literal = if OwnedFieldsResult then OwnedFieldsResult[i1] else nil
								end
							else
								local ReadScopeFieldFunction = p2.readScopeField
								local ScopeField = if ReadScopeFieldFunction then ReadScopeFieldFunction(requestField.scopeField()) else nil
								Literal = if ScopeField and requestField.key then ScopeField[requestField.key] else nil
							end
						else
							Literal = requestField.literal
						end
					else
						v1 = v1 or p2.flags()
						Literal = v1[requestField.flag]
					end
				else
					Literal = p2.routeParameters[requestField.routeParameter]
				end
			else
				Literal = nil
			end
			if Literal ~= nil and Literal ~= "" then
				Fields[i1] = Literal
			end
		end
	end
	if p1.systemInfo then
		local Success, Result = pcall(p2.systemInfo)
		
		if Success and typeof(Result) == "table" then
			for i2, value in p1.systemInfo do
				local Entry = Result[value]
				local Entry1 = if typeof(Entry) == "string" and Entry ~= "" then Entry else nil
				
				if Entry1 then
					Fields[i2] = Entry1
				end
			end
		end
	end
	return table.freeze({ fields = Fields, sessionId = SessionId })
end