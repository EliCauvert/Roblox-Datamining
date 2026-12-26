-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	if type(p1) ~= "table" then
		return nil, `Type table required, got {type(p1)}.`
	end
	local Features = p1.features
	
	if type(Features) ~= "table" then
		return nil, `features field is required and must be a table, got {type(Features)}.`
	end
	local Features1 = {}
	
	for _, Feature in Features do
		if type(Feature) == "table" and type(Feature.featureName) == "string" and type(Feature.access) == "string" then
			table.insert(Features1, {
				featureName = Feature.featureName,
				access = Feature.access
			})
		end
	end
	return { features = Features1 }, nil
end