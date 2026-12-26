-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.7ms ]]

local function rine(p1)
	return p1 and (#p1 > 0 and p1)
end

local function rit(p1)
	return type(p1) == "table" and p1
end

local function dont_crash(): boolean
	if math.random() <= 0.004 then
		wait()
	end
	return true
end

local function v3() end

local function _(Text: string): string
	return string.gsub(Text, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
end

local Callback1 = tostring
local CharFunction = string.char
local T = {}
local Callback = T.silent and v3 or function(Text: string, Str: string, ...)
	-- upvalues: T (copy)
	print("[HTMLParser]" .. (" [%s] "):format(Text:upper()) .. Str:format(...) .. (T.nonl or "\n"))
end
local Callback3 = T.noerr and v3 or function(p1, ...)
	-- upvalues: Callback (copy)
	Callback("e", p1, ...)
end

if not T.noout or not v3 then
	local _ = function(p1, ...)
		-- upvalues: Callback (copy)
		Callback("i", p1, ...)
	end
end
local Callback2 = T.debug and function(Text: string, ...)
	-- upvalues: Callback (copy), v3 (copy), Callback1 (copy)
	Callback("d", Text:gsub("#LINE#", (Callback1(v3(3)))), ...)
end or v3
local ElementNodeModule = require(script.ElementNode)
local VoidelementsModule = require(script.voidelements)

return {
	parse = function(p1, p2, Page_url)
		-- upvalues: T (copy), Callback1 (copy), CharFunction (copy), Callback2 (copy), Callback3 (copy), ElementNodeModule (copy), VoidelementsModule (copy)
		local T1 = (if T then #T > 0 and T else T) or ({} or {})
		T1.looplimit = T1.looplimit or 100000000
		local CallbackResult = Callback1(p1)
		local p3 = p2 or (T1.looplimit or 100000000)
		local Flag = false
		
		if not T1.keep_comments then
			CallbackResult = CallbackResult:gsub("<!%-%-.-%-%->", "")
		end
		local T2 = {}
		repeat
			if T1.keep_danger_placeholders then break end
			local T3 = {}
			local Total = 0
			repeat
				local CharResult: string = CharFunction(Total)
				if CallbackResult:match(CharResult) then
					Callback2("[FindPH]:#LINE# Text contains this byte! || i=%d", Total)
				else
					if T2["<"] and T2[">"] then
						Callback2("[FindPH]:#LINE# Done!", Total)
						break
					end
					if T3[Total] then
						Callback2("[FindPH]:#LINE# Busy! || i=%d", Total)
					else
						if T2["<"] then
							if not T2[">"] then
								T2[">"] = CharResult
							end
						else
							T2["<"] = CharResult
						end
						T3[Total] = true
						Callback2("c:{%s}||cc:{%d}||tpr[c]:{%s}", Callback1(c), CharResult:byte(), (Callback1(T2[c])))
						Callback2("busy[i]:{%s},i:{%d}", Callback1(T3[Total]), Total)
						Callback2("[FindPH]:#LINE# Success! || i=%d", Total)
					end
					Callback2("c:{%s}||cc:{%d}||tpr[c]:{%s}", c, CharResult:byte(), (Callback1(T2[c])))
					Callback2("%s", (Callback1(T3[Total])))
				end
				Total += if Total == 31 then 96 else 1
			until Total == 255
			if T2["<"] and T2[">"] then
				Callback2("[FindPH]:#LINE# Found! || '<'=%d, '>'=%d", T2["<"]:byte(), T2[">"]:byte())
			else
				Callback3("Impossible to find at least two unused byte codes in this HTML-code. We need it to escape bracket-contained placeholders inside tags.")
				Callback3("Consider enabling 'keep_danger_placeholders' option (to silence this error, if parser wasn't failed with current HTML-code) or manually replace few random bytes, to free up the codes.")
			end
			local function g(A, ...): string
				-- upvalues: T2 (copy), Flag (ref), Callback2 (upval), Callback1 (upval)
				local List = { ... }
				local Item = List[A]
				List[A] = List[A]:gsub("(.)", T2)
				
				if List[A] ~= Item then
					Flag = true
					Callback2("[g]:#LINE# orig: %s", (Callback1(Item)))
					Callback2("[g]:#LINE# replaced: %s", (Callback1(List[A])))
				end
				Callback2("[g]:#LINE# called, id: %s, arg[id]: %s, args { " .. ("{%s}, "):rep(#List):gsub(", $", "") .. " }", A, List[A], ...)
				Callback2("[g]:#LINE# concat(arg): %s", table.concat(List))
				
				return table.concat(List)
			end
			
			CallbackResult = CallbackResult:gsub("(=[%s]-)(%b'')", function(...)
				-- upvalues: g (copy)
				return g(2, ...)
			end):gsub("(=[%s]-)(%b\"\")", function(...)
				-- upvalues: g (copy)
				return g(2, ...)
			end):gsub("(<" .. (T1.tpl_skip_pattern or "[^!]") .. ")([^>]+)" .. "(>)", function(...)
				-- upvalues: g (copy)
				return g(2, ...)
			end):gsub("(" .. (T2["<"] or "__FAILED__") .. ")(" .. (T1.tpl_marker_pattern or "[^%w%s]") .. ")([%g%s]-)" .. "(%2)(>)" .. "([^>]*>)", function(...)
				-- upvalues: g (copy)
				return g(5, ...)
			end)
		until true
		local Count = 0
		local NewResult = ElementNodeModule:new(Count, (Callback1(CallbackResult)))
		NewResult.page_url = Page_url
		local Parent = NewResult
		local Flag1 = true
		local A = 1
		local T4 = {}
		while true do
			if math.random() <= 0.004 then
				wait()
			end
			if Count == p3 then
				Callback3("Main loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", p3)
				break
			end
			local StartIndex, W3
			StartIndex, A, W3 = NewResult._text:find("<([%w-]+)[^>]*>", A)
			Callback2("[MainLoop]:#LINE# openstart=%s || tpos=%s || name=%s", Callback1(StartIndex), Callback1(A), (Callback1(W3)))
			
			if not W3 then break end
			Count += 1
			local NewResult1 = ElementNodeModule:new(Count, Callback1(W3), Parent or {}, Flag1, StartIndex, A)
			NewResult1.page_url = Page_url
			Parent = NewResult1
			local Count1: number? = nil
			local Text: string = NewResult1:gettext()
			local B = 1
			while true do
				if math.random() <= 0.004 then
					wait()
				end
				if Count1 == p3 then
					Callback3("Tag parsing loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", p3)
					break
				end
				local v1 = nil
				local StartIndex1, SS3, _, SS5, SS6, SS7
				StartIndex1, B, SS3, _, SS5, SS6, SS7 = Text:find("%s+([^%s=/>]+)([%s]-)(=?)([%s]-)(['\"]?)", B)
				Callback2("[TagLoop]:#LINE# start=%s || apos=%s || k=%s || zsp='%s' || eq='%s', quote=[%s]", Callback1(StartIndex1), Callback1(B), Callback1(SS3), Callback1(SS6), Callback1(SS5), (Callback1(SS7)))
				
				if not SS3 or SS3 == "/>" or SS3 == ">" then break end
				if SS5 == "=" then
					local S: string = if SS7 == "" then "=([^%s>]*)" else SS7 .. "([^" .. SS7 .. "]*)" .. SS7
					local StartIndex2
					StartIndex2, B, v30 = Text:find(S, B)
					Callback2("[TagLoop]:#LINE# start=%s || apos=%s || v=%s || pattern=%s", Callback1(StartIndex2), Callback1(B), Callback1(v1), (Callback1(S)))
				end
				local v2 = v1 or ""
				
				if Flag then
					for i, Value in pairs(T2) do
						v2 = v2:gsub(Value, i)
						Callback2("[TagLoop]:#LINE# rv=%s || rk=%s", Callback1(Value), (Callback1(i)))
					end
				end
				Callback2("[TagLoop]:#LINE# k=%s || v=%s", Callback1(SS3), (Callback1(v2)))
				NewResult1:addattribute(SS3, v2)
				Count1 = (Count1 or 0) + 1
			end
			if VoidelementsModule[NewResult1.name:lower()] then
				Flag1 = false
				NewResult1:close()
			else
				T4[NewResult1.name] = T4[NewResult1.name] or {}
				table.insert(T4[NewResult1.name], NewResult1)
			end
			local EndIndex: number = A
			local Count11: number? = nil
			while true do
				if math.random() <= 0.004 then
					wait()
				end
				if Count11 == p3 then
					Callback3("Tag closing loop reached loop limit (%d). Consider either increasing it or checking HTML-code for syntax errors", p3)
					break
				end
				local StartIndex3, W3_1, W4
				StartIndex3, EndIndex, W3_1, W4 = NewResult._text:find("[^<]*<(/?)([%w-]+)", EndIndex)
				Callback2("[TagCloseLoop]:#LINE# closestart=%s || closeend=%s || closing=%s || closename=%s", Callback1(StartIndex3), Callback1(EndIndex), Callback1(W3_1), (Callback1(W4)))
				
				if not W3_1 or W3_1 == "" then break end
				NewResult1 = table.remove(T4[W4] or {}) or NewResult1
				local v3 = NewResult._text:find("<", StartIndex3)
				Callback2("[TagCloseLoop]:#LINE# closestart=%s", (Callback1(v3)))
				NewResult1:close(v3, EndIndex + 1)
				Parent = NewResult1.parent
				Flag1 = true
				Count11 = (Count11 or 0) + 1
			end
		end
		if Flag then
			Callback2("tpl")
			
			for i1, Value1 in pairs(T2) do
				NewResult._text = NewResult._text:gsub(Value1, i1)
			end
		end
		return NewResult
	end
}