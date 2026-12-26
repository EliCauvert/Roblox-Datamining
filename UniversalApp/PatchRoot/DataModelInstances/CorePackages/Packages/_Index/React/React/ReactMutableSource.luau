-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local _ = require(Parent.Shared)

return function(_source, _getVersion)
	-- upvalues: ReactGlobalsModule (copy)
	local Data = {
		_workInProgressVersionPrimary = nil,
		_workInProgressVersionSecondary = nil,
		_getVersion = _getVersion,
		_source = _source
	}
	
	if ReactGlobalsModule.__DEV__ then
		Data._currentPrimaryRenderer = nil
		Data._currentSecondaryRenderer = nil
	end
	return Data
end