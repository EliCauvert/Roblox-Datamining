-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, p2, Btn, Cstm)
	assert(type(p2) == "string", "Expected eventContext to be a string")
	assert(type(Btn) == "string", "Expected buttonName to be a string")
	local Data = { btn = Btn }
	
	if Cstm ~= nil then
		assert(type(Cstm) == "string", "Expected extraData to be a string")
		Data.cstm = Cstm
	end
	p1:setRBXEventStream(p2, "buttonClick", Data)
end