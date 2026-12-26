-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.1ms ]]

return "  interface User {\n    id: ID!\n    displayName: String!\n  }\n\n  type Player implements User {\n    id: ID!\n    displayName: String!\n    avatarHeadshot: String!\n  }\n\n  type Query {\n    me: User!\n    user(id: ID!): User!\n  }\n"