//
//  SentenceSplitter.swift
//  KhutbahTranslateApp
//
//  Created by Malmö Yrkehögskolan on 2025-11-06.
//
import Foundationenum
    SentenceSplitter
    { static func split(text: String) -> [String]
        { // naive sentence split for Arabic/Latin punctuation let separators = CharacterSet(charactersIn: ".!؟?؛\n") return text.components(separatedBy: separators) .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) } .filter { !$0.isEmpty } } }


//Localizable.strings (English) — Localizable.strings (Base or en.lproj/Localizable.strings)"app_title" = "Khutbah Translator"; "upload_docx" = "Upload DOCX"; "start_live" = "Start Live Mic"; "stop_live" = "Stop"; "listening" = "Listening…"; "translating..." = "Translating…"; "server_info" = "Open on your TV (same Wi‑Fi):"; "server_starting" = "Server starting…"; "settings" = "Settings"; "app_language" = "App Language";13.Localizable.strings (Arabic) — ar.lproj/Localizable.strings"app_title" = "مترجم الخطبة"; "upload_docx" = "رفع ملف DOCX"; "start_live" = "بدء الترجمة الحية"; "stop_live" = "إيقاف"; "listening" = "يستمع…"; "translating..." = "جارٍ الترجمة…"; "server_info" = "افتح على التلفاز (نفس شبكة الواي فاي):"; "server_starting" = "جاري تشغيل الخادم…"; "settings" = "الإعدادات"; "app_language" = "لغة التطبيق";14.Localizable.strings (Swedish) — sv.lproj/Localizable.strings"app_title" = "Khutbah-översättare"; "upload_docx" = "Ladda upp DOCX"; "start_live" = "Starta live-mikrofon"; "stop_live" = "Stoppa"; "listening" = "Lyssnar…"; "translating..." = "Översätter…"; "server_info" = "Öppna på din TV (samma Wi‑Fi):"; "server_starting" = "Server startar…"; "settings" = "Inställningar"; "app_language" = "Appspråk";
