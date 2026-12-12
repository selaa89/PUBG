local M = {}
local function ShowLexusVIPMenu()
    pcall(function()
        local Msg = require("client.slua.logic.common.logic_common_msg_box")
        if not Msg or not Msg.Show then return end

        local function Step_ScamAlert()
            local Msg = require("client.slua.logic.common.logic_common_msg_box")
            if Msg and Msg.Show then
                -- Deteksi bahasa
                local lang = _G.LexusLang or "ID"

                -- Title
                local title = lang == "EN"
                    and "MOD USAGE PERIOD HAS ENDED"
                    or "MASA PENGGUNAAN MOD TELAH BERAKHIR"

                -- Content
                local content = lang == "EN"
                    and
                    "YOUR MOD VERSION HAS EXPIRED!\n\nPlease contact admin for extension.\n\n WhatsApp: 085147804573\n Telegram: @ZENKOADMIN\n\n If someone sold this to you besides me, you have been scammed!"
                    or
                    "VERSI MOD ANDA TELAH KADALUARSA!\n\nSilakan inbox admin untuk diperpanjang.\n\n WA: 085147804573\n Inbox Tele: @ZENKOADMIN\n\n Jika Ada Seseorang Yang Telah Menjual Barang Ini Kepada Anda Selain Saya, Maka Selamat Anda Telah Tertipu!"

                -- Button (btn1 -> WhatsApp)
                local btn1 = lang == "EN" and "WHATSAPP" or "WHATSAPP"
                local btn2 = lang == "EN" and "CLOSE" or "TUTUP"

                Msg.Show(1, title, content,
                    function()
                        local Web = require("client.slua.logic.url.logic_webview_sdk")
                        if Web and Web.OpenURL then
                            -- Buka chat WhatsApp langsung ke nomor admin
                            Web:OpenURL("https://wa.me/6285147804573")
                        end
                    end,
                    function() end,
                    btn1, btn2
                )
            end
        end

        local function Step_SelectLanguage()
            Msg.Show(2, "SELECT LANGUAGE / PILIH BAHASA",
                "Please select your preferred language.\nSilakan pilih bahasa yang ingin Anda gunakan.",
                function()
                    _G.LexusLang = "ID"
                    Step_ScamAlert()
                end,
                function()
                    _G.LexusLang = "EN"
                    Step_ScamAlert()
                end, "BAHASA INDONESIA", "ENGLISH")
        end

        Step_SelectLanguage()
    end)
end

function Run()
    ShowLexusVIPMenu()
end

-- Alias lama tetap jalan
M.Run = Run

-- Ekspos helper internal untuk debug/manual call
_G.ZENKO = M

-- Auto-run saat file dieksekusi
local ok, err = pcall(Run)
if not ok then
    print("[Zenko] Off.lua auto-run error: " .. tostring(err))
end
