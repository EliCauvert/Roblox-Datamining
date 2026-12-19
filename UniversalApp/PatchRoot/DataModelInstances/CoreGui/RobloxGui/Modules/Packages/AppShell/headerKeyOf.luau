return function(List, Key)
	for _, value in List do
		for i, subtabState in value.subtabStates do
			for _, value1 in subtabState.visited do
				if value1.key == Key then
					return i
				end
			end
		end
	end
	return Key
end