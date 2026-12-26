-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {}
Module.__index = Module

function Module.new(_enableNewFont)
	-- upvalues: Module (copy)
	local Data = { _enableNewFont = _enableNewFont }
	setmetatable(Data, Module)
	
	return Data
end

function Module.getDefault(p1)
	return if p1._enableNewFont then Enum.Font.BuilderSans else Enum.Font.Gotham
end

function Module.getMedium(p1)
	return if p1._enableNewFont then Enum.Font.BuilderSansMedium else Enum.Font.GothamMedium
end

function Module.getBlack(p1)
	return if p1._enableNewFont then Enum.Font.BuilderSansExtraBold else Enum.Font.GothamBlack
end

function Module.getBold(p1)
	return if p1._enableNewFont then Enum.Font.BuilderSansBold else Enum.Font.GothamBold
end

function Module.getSemibold(p1)
	return if p1._enableNewFont then Enum.Font.BuilderSansMedium else Enum.Font.GothamMedium
end

Module.default = Module.new(true)

return Module