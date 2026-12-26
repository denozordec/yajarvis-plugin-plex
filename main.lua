local function command(text)
    if text == "проверка плагина плекс" then
        return "Плагин Плекс загружен"
    end
end

local function voice_command(request)
    local answer = command(request.text)
    if answer then
        return { status = "handled", answer = answer }
    end
    return { status = "declined" }
end

return { command = command, voice_command = voice_command }
