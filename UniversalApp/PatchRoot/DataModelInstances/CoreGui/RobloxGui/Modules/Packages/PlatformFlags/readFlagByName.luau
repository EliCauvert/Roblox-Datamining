return function(p1)
	local Success, Result = pcall(game.GetFastFlag, game, p1)
	
	if Success and type(Result) == "boolean" then
		return true, Result
	end
	local Success1, Result1 = pcall(game.DefineFastFlag, game, p1, false)
	
	if Success1 and type(Result1) == "boolean" then
		return true, Result1
	else
		return Success1, nil
	end
end