-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local function v0(p1): boolean --[[ Line: 3 | Recovered 3 calls inlined by the compiler ]]
	return p1.order ~= nil and (not p1.moderated and not p1.failed)
end

return function(p1, p2): boolean
	-- upvalues: v0 (copy)
	if p1.order and p2.order then
		return p1.order < p2.order
	elseif v0(p1) or v0(p2) then
		return v0(p2)
	else
		local UnixTimestamp = p1.sent and p1.sent:GetUnixTimestamp()
		local UnixTimestamp1 = p2.sent and p2.sent:GetUnixTimestamp()
		
		return if UnixTimestamp and UnixTimestamp1 and UnixTimestamp ~= UnixTimestamp1 then UnixTimestamp < UnixTimestamp1 elseif p1.id and p2.id and p1.id ~= p2.id then p2.id < p1.id else p2.moderated == true or p2.failed == true
	end
end