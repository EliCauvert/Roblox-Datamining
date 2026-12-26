-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

function getMessageText(p1, p2, p3)
	return (if p2 == nil or p2 == "" then p3 elseif p1 then p2 else p3) or ""
end

return getMessageText