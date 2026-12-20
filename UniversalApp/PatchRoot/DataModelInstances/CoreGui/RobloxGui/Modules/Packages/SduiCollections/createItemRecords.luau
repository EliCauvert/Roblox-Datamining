local SignalsModule = require(script:FindFirstAncestor("SduiCollections").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local t = {}
	local OnItemInstanceChangedFunction = p1.onItemInstanceChanged
	local NodeByIdentityFunction = p1.nodeByIdentity
	
	return {
		itemRecords = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), t (ref), OnItemInstanceChangedFunction (copy)
			local AutomaticSizeResult = if p1.automaticSize then p1.automaticSize(p2) else nil
			local TagsResult = if p1.tags then p1.tags(p2) else nil
			local ZIndexOfFunction = p1.zIndexOf
			local t1 = {}
			local t2 = t
			t = t1
			
			return {
				count = #p1.items(p2),
				at = function(Index)
					-- upvalues: t1 (copy), ZIndexOfFunction (copy), TagsResult (copy), t2 (copy), AutomaticSizeResult (copy), OnItemInstanceChangedFunction (upval)
					local Entry = t1[Index]
					
					if Entry == nil then
						local ZIndexOfResult = if ZIndexOfFunction then ZIndexOfFunction(Index) else nil
						local TagsResultEntry = if TagsResult then TagsResult[Index] else nil
						local Entry1 = t2[Index]
						local Entry11 = if Entry1 and Entry1.zIndex == ZIndexOfResult and Entry1.automaticSize == AutomaticSizeResult and Entry1.tag == TagsResultEntry then Entry1 else {
							index = Index,
							zIndex = ZIndexOfResult,
							automaticSize = AutomaticSizeResult,
							tag = TagsResultEntry,
							ref = function(p3)
								-- upvalues: OnItemInstanceChangedFunction (upval), Index (copy)
								if OnItemInstanceChangedFunction then
									OnItemInstanceChangedFunction(Index, p3)
								end
							end
						}
						t1[Index] = Entry11
						
						return Entry11
					else
						return Entry
					end
				end
			}
		end),
		nodeByIdentity = NodeByIdentityFunction,
		nodeOf = function(p2, p3)
			-- upvalues: NodeByIdentityFunction (copy)
			return NodeByIdentityFunction(p3)[tostring(p2)]
		end
	}
end