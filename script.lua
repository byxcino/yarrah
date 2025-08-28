local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer

-- Cevap listesi
local cevaplar = {
    ["merhaba"] = "Merhaba!",
    ["selam"] = "Selam!",
    ["slm"] = "Selam!",
    ["nasılsın"] = "İyiyim, sen nasılsın?",
    ["nbr"] = "İyiyim, sen nasılsın?",
    ["iyi"] = "Süper, sevindim.",
    ["bye"] = "Görüşürüz.",
    ["görüşürüz"] = "Hoşçakal.",
    ["sa"] = "Aleyküm selam.",
    ["as"] = "Aleyküm selam."
}

-- Botun cevap yazma fonksiyonu
local function BotCevap(mesaj)
    TextChatService.TextChannels.RBXGeneral:SendAsync(mesaj)
end

-- Mesaj kontrol fonksiyonu
local function MesajKontrol(playerName, mesaj)
    if playerName ~= LocalPlayer.Name then
        local text = string.lower(mesaj)
        for kelime, cevap in pairs(cevaplar) do
            if string.find(text, kelime) then
                BotCevap(cevap)
                break
            end
        end
    end
end

-- Yeni Chat sistemine bağlan
TextChatService.OnIncomingMessage = function(message)
    if message.TextSource then
        local playerName = message.TextSource.Name
        local text = message.Text
        MesajKontrol(playerName, text)
    end
end
