local plugin = dofile("main.lua")
local prefix = "проверка плагина плекс"

local function voice(text)
    return plugin.voice_command({ source = "assistant", phrase = prefix, text = text })
end

local reply = voice(prefix)
assert(reply.status == "handled")
assert(reply.answer == "Плагин Плекс загружен")
assert(plugin.command(prefix) == reply.answer)

for _, text in ipairs({
    prefix .. " в гостиной",
    "включи свет",
    "включи подсветку",
    "включи дюну 2021 года",
    "подбери комедию на вечер",
}) do
    assert(plugin.command(text) == nil, text)
    assert(voice(text).status == "declined", text)
end

print("OK")
