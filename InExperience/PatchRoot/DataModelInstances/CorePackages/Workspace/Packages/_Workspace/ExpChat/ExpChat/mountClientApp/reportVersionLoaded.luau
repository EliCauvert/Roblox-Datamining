-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	p1.reportCounter(string.format("ExpChatV%sCount", (string.gsub(p2 or "0", "%p", { ["."] = "_" }))))
end