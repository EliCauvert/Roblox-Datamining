local PageFixturesModule = require(script.Parent.pageFixtures)

return function(p1)
	-- upvalues: PageFixturesModule (copy)
	local Copy = table.clone(require(script.Parent.fixtures))
	
	for i, value in PageFixturesModule(p1) do
		Copy[i] = value
	end
	return Copy
end