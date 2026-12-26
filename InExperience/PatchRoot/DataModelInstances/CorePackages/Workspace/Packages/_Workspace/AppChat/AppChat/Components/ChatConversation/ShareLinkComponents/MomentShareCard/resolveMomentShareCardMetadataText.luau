-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function nonEmpty(p1) --[[ Line: 1 | Recovered 2 calls inlined by the compiler ]]
	return if p1 == nil or p1 == "" then nil else p1
end

return function(p1, p2, p3)
	-- upvalues: nonEmpty (copy)
	local NonEmptyResult = nonEmpty(p1)
	
	if not NonEmptyResult then
		NonEmptyResult = nonEmpty(p2)
		
		if not NonEmptyResult then
			if p3 ~= nil and p3 ~= "" then
				return p3
			end
			NonEmptyResult = nil
		end
	end
	return NonEmptyResult
end