-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Text): number?
	if utf8.len(Text) == nil then
		return nil
	else
		return utf8.len(utf8.nfcnormalize(Text))
	end
end