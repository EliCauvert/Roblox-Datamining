local list = {
	"Ada", "Bo", "Cy", "Dee", "Eli", "Fay", "Gus", "Hal", "Ivy", "Jo", "Kai", "Lou"
}
local Repeated = string.rep("UnknownPlayerWithAVeryLongDisplayName", 6)

return {
	build = function(p1, p2)
		-- upvalues: list (copy)
		local List = {}
		
		if p1 <= #p2 then
			for i = 1, p1 do
				table.insert(List, {
					isReal = true,
					userId = p2[i].userId,
					displayName = p2[i].displayName
				})
			end
			return List
		else
			for i1 = 1, p1 do
				table.insert(List, {
					isReal = false,
					userId = -1000000000 - i1,
					displayName = `Fake {list[i1] or `Fake{i1}`}`
				})
			end
			return List
		end
	end,
	buildUnknown = function()
		-- upvalues: Repeated (copy)
		return {
			userId = -1000000001,
			isReal = false,
			displayName = Repeated
		}
	end,
	isFakeUserId = function(p3: number): boolean
		return p3 <= -1000000000
	end
}