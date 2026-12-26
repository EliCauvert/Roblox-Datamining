-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local function validateNumber(ViewportFraction: number, ViewportFractionName) --[[ Line: 10 | Recovered 2 calls inlined by the compiler ]]
	assert(ViewportFraction >= 0 and ViewportFraction < math.huge, `{ViewportFractionName} must be a finite non-negative number`)
end

local Methods = {
	validate = function(p1: number, p2)
		-- upvalues: validateNumber (copy)
		local p3 = p2 or "ReachedThreshold"
		
		if type(p1) == "number" then
			validateNumber(p1, p3)
		else
			assert(type(p1) == "table", `{p3} must be a number or viewport-fraction table`)
			assert(type(p1.viewportFraction) == "number", `{p3}.viewportFraction must be a number`)
			local ViewportFraction: number = p1.viewportFraction
			validateNumber(ViewportFraction, `{p3}.viewportFraction`)
		end
	end
}

if require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084 then
	function Methods.equal(p1, p2): boolean
		return p1 == p2 or type(p1) == "table" and type(p2) == "table" and p1.viewportFraction == p2.viewportFraction
	end
end
function Methods.resolve(p1, Scale, p2)
	local p3 = p1 or p2
	
	return if type(p3) == "number" then p3 else p3.viewportFraction * Scale
end

return table.freeze(Methods)