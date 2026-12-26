-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script.Parent.Parent.dependencies).Rodux.makeActionCreator(script.Name, function(p1)
	assert(type(p1) == "table", string.format("SetIsPhoneVerified action expects params to be a table, was %s", (type(p1))))
	
	return p1
end)