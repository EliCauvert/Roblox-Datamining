-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Parent)
	local Parents = { Parent }
	local Parent1 = Parent
	while Parent1.Parent do
		table.insert(Parents, Parent1.Parent)
		Parent1 = Parent1.Parent
	end
	return Parents
end