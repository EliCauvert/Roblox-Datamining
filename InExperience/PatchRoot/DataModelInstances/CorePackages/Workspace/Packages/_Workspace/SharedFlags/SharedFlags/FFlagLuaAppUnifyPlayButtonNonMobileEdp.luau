-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagUIBloxEnableActionBarButtonOverride = require(script.Parent.UIBlox).FFlagUIBloxEnableActionBarButtonOverride
local FFlagLuaAppUnifyPlayButtonAllSurfacesIxpModule = require(script.Parent.FFlagLuaAppUnifyPlayButtonAllSurfacesIxp)

return FFlagUIBloxEnableActionBarButtonOverride and (game:DefineFastFlag("LuaAppUnifyPlayButtonNonMobileEdp3", false) or FFlagLuaAppUnifyPlayButtonAllSurfacesIxpModule)