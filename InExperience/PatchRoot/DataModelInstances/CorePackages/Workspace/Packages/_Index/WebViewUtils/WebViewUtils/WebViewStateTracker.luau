-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local v1 = nil
local v2 = nil
local Flag = false
local Data = nil

local function defaultClock(): number
	return os.clock()
end

local Module = {
	_setClockForTesting = function(p1)
		-- upvalues: defaultClock (ref)
		defaultClock = p1
	end,
	markClosed = function()
		-- upvalues: Flag (ref), v1 (ref), defaultClock (ref), Data (ref)
		if Flag or v1 == nil then
			v1 = defaultClock()
		end
		Flag = false
		Data = nil
	end,
	updateMetadata = function(Url, Title, IsVisible, HasBackButton)
		-- upvalues: Data (ref)
		Data = {
			url = Url,
			title = Title,
			isVisible = IsVisible,
			hasBackButton = HasBackButton
		}
	end
}

function Module.markOpen(Url, Title, IsVisible, HasBackButton)
	-- upvalues: Flag (ref), v2 (ref), defaultClock (ref), Module (copy)
	if not Flag or v2 == nil then
		v2 = defaultClock()
	end
	Flag = true
	Module.updateMetadata(Url, Title, IsVisible, HasBackButton)
end

function Module.isOpen()
	-- upvalues: Flag (ref)
	return Flag
end

function Module.wasLastClosed()
	-- upvalues: v1 (ref), defaultClock (ref)
	return if v1 == nil then -1 else defaultClock() - v1
end

function Module.getOpenDuration()
	-- upvalues: v2 (ref), defaultClock (ref)
	return if v2 == nil then -1 else defaultClock() - v2
end

function Module.wasClosedWithin(p1): boolean
	-- upvalues: v1 (ref), defaultClock (ref)
	return v1 ~= nil and defaultClock() - v1 <= p1
end

function Module.isOpenNoLongerThan(p1, p2)
	-- upvalues: Flag (ref), v2 (ref), defaultClock (ref)
	return not (p1 and (v2 == nil or Flag and p2 <= defaultClock() - v2)) and Flag
end

function Module.getWebViewMetadata()
	-- upvalues: Data (ref)
	return Data
end

return Module