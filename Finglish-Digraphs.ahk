#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent
; ═══════════════════════════════════════════════════════════
;  Finglish – تبدیل فوری حروف ترکیبی
;  Created by Arsham Tajik — https://github.com/ArshamTajik  (MIT License)
;     sh → ش    zh → ژ    kh → خ    gh → ق    ch → چ
;  اگر تبدیل نمی‌خواستی (مثلاً «سه»):
;     • درست بعد از تبدیل Backspace بزن → «ش» برمی‌گردد به «سه»
;     • یا از اول ه را با AltGr+H (Alt راست + H) بزن
;  Shift+Space → نیم‌فاصله
;  Ctrl+Alt+Shift+D → نمایش وضعیت (برای عیب‌یابی)
;  فقط وقتی کیبورد «Persian - Finglish» فعال است کار می‌کند.
; ═══════════════════════════════════════════════════════════

; کلید اول ترکیب (کد مجازی) → [حرف تکی آن کلید, حرف ترکیبی]
;   0x53 = S    0x5A = Z    0x4B = K    0x47 = G    0x43 = C
Digraphs := Map(
    0x53, ["س", "ش"],
    0x5A, ["ز", "ژ"],
    0x4B, ["ک", "خ"],
    0x47, ["گ", "ق"],
    0x43, ["چ", "چ"]
)
PrevVK := 0          ; آخرین کلیدی که بدون Shift/Alt/Ctrl زده شد
Undo := ""           ; اگر همین الان تبدیلی انجام شد، حرف تکیِ قبلی اینجاست

; ── کیبورد فعالِ پنجره‌ای که در آن تایپ می‌کنی ──
FocusedLayout() {
    size := 24 + 6 * A_PtrSize
    gti := Buffer(size, 0)
    NumPut("UInt", size, gti, 0)
    hwnd := 0
    if DllCall("GetGUIThreadInfo", "UInt", 0, "Ptr", gti)
        hwnd := NumGet(gti, 8 + A_PtrSize, "Ptr")
    if !hwnd
        hwnd := WinExist("A")
    if !hwnd
        return 0
    tid := DllCall("GetWindowThreadProcessId", "Ptr", hwnd, "Ptr", 0, "UInt")
    return DllCall("GetKeyboardLayout", "UInt", tid, "Ptr")
}

; حرفی که یک کلید در یک کیبورد مشخص تولید می‌کند
KeyChar(hkl, vk, sc) {
    state := Buffer(256, 0)
    out := Buffer(16, 0)
    n := DllCall("ToUnicodeEx", "UInt", vk, "UInt", sc, "Ptr", state
        , "Ptr", out, "Int", 8, "UInt", 4, "Ptr", hkl, "Int")
    return n >= 1 ? NumGet(out, 0, "UShort") : 0
}

; در Finglish: کلید H → ه و کلید Z → ز ؛ در هیچ کیبورد استاندارد دیگری این‌طور نیست
IsFinglish() {
    hkl := FocusedLayout()
    if !hkl
        return false
    return KeyChar(hkl, 0x48, 0x23) = 0x0647 && KeyChar(hkl, 0x5A, 0x2C) = 0x0632
}

; ── ارسال مستقیم: چند Backspace و بعد متن، به‌صورت کاراکتر یونیکد خالص ──
; از ترجمهٔ «حرف → کلید» خود AutoHotkey استفاده نمی‌کند، پس با کیبورد Finglish قاطی نمی‌شود.
SendUni(bsCount, text) {
    events := []
    loop bsCount {
        events.Push([0x08, 0, 0])
        events.Push([0x08, 0, 2])
    }
    loop parse text {
        c := Ord(A_LoopField)
        events.Push([0, c, 4])
        events.Push([0, c, 6])
    }
    isz := (A_PtrSize = 8) ? 40 : 28
    ki := (A_PtrSize = 8) ? 8 : 4
    ex := ki + ((A_PtrSize = 8) ? 16 : 12)
    buf := Buffer(isz * events.Length, 0)
    for idx, e in events {
        off := (idx - 1) * isz
        NumPut("UInt", 1, buf, off)
        NumPut("UShort", e[1], buf, off + ki)
        NumPut("UShort", e[2], buf, off + ki + 2)
        NumPut("UInt", e[3], buf, off + ki + 4)
        NumPut("UPtr", 0xFFC3D44F, buf, off + ex)
    }
    DllCall("SendInput", "UInt", events.Length, "Ptr", buf, "Int", isz)
}

NoModifiers() {
    return !GetKeyState("Shift") && !GetKeyState("Ctrl") && !GetKeyState("Alt")
        && !GetKeyState("LWin") && !GetKeyState("RWin")
}

; ── ثبت آخرین کلید (کلیدها بلاک نمی‌شوند) ──
; کلید H اینجا نادیده گرفته می‌شود چون خودِ هات‌کی H وضعیت را تنظیم می‌کند.
OnKey(ih, vk, sc) {
    global PrevVK, Undo
    ; H بدون کلید کمکی را خودِ هات‌کی H مدیریت می‌کند
    if (vk = 0x48 && NoModifiers())
        return
    ; رویدادهایی که خود اسکریپت فرستاده را نادیده بگیر
    if (vk = 0xE7 || (vk = 0x08 && sc = 0))
        return
    PrevVK := NoModifiers() ? vk : 0
    Undo := ""
}
ih := InputHook("L0 V I1")
ih.KeyOpt("{All}", "N")
ih.OnKeyDown := OnKey
ih.Start()

; کلیک ماوس یعنی مکان‌نما جابه‌جا شده → همه‌چیز باطل
ResetAll(*) {
    global PrevVK, Undo
    PrevVK := 0
    Undo := ""
}
Hotkey "~*LButton", ResetAll
Hotkey "~*RButton", ResetAll
Hotkey "~*MButton", ResetAll

#HotIf NoModifiers() && IsFinglish()

; ── کلید H (بدون Shift/Alt) ──
$vk48:: {
    global PrevVK, Undo
    if Digraphs.Has(PrevVK) {
        pair := Digraphs[PrevVK]
        PrevVK := 0
        Undo := ""
        SendUni(1, pair[2])
        Undo := pair[1]
    } else {
        PrevVK := 0
        Undo := ""
        SendUni(0, "ه")
    }
}

#HotIf

; ── Backspace درست بعد از تبدیل → برگرداندن به دو حرف جدا (مثلاً «ش» → «سه») ──
#HotIf Undo != "" && IsFinglish()
$Backspace:: {
    global PrevVK, Undo
    restore := Undo . "ه"
    Undo := ""
    PrevVK := 0
    SendUni(1, restore)
}
#HotIf

; ── Shift+Space → نیم‌فاصله ──
#HotIf IsFinglish()
$+Space:: {
    global PrevVK, Undo
    PrevVK := 0
    Undo := ""
    SendUni(0, Chr(0x200C))
}
#HotIf

; ── عیب‌یابی: Ctrl+Alt+Shift+D ──
^!+vk44:: {
    hkl := FocusedLayout()
    msg := "Finglish فعال؟  " . (IsFinglish() ? "بله ✓" : "نه ✗")
        . "`nLayout: " . Format("0x{:X}", hkl)
        . "`nH → " . Format("U+{:04X}", KeyChar(hkl, 0x48, 0x23))
        . "   Z → " . Format("U+{:04X}", KeyChar(hkl, 0x5A, 0x2C))
    ToolTip msg
    SetTimer () => ToolTip(), -5000
}

A_IconTip := "Finglish: sh→ش  zh→ژ  kh→خ  gh→ق  ch→چ"
