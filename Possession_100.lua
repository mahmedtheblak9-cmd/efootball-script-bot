-- ==========================================
--        ⚽️ POSSESSION 100% ⚽️
-- ==========================================

-- ============================================
-- نظام التدمير الذاتي (ينتهي بعد 60 يوم)
-- ============================================
gg.setVisible(false)

local function getFirstRunDate()
    local file = io.open("/sdcard/possession_100_expiry.txt", "r")
    if file then
        local date = file:read("*all")
        file:close()
        return date
    else
        local currentDate = os.date("%Y%m%d")
        file = io.open("/sdcard/possession_100_expiry.txt", "w")
        file:write(currentDate)
        file:close()
        return currentDate
    end
end

local function daysDifference(date1, date2)
    local function toDays(yyyymmdd)
        local year = tonumber(string.sub(yyyymmdd, 1, 4))
        local month = tonumber(string.sub(yyyymmdd, 5, 6))
        local day = tonumber(string.sub(yyyymmdd, 7, 8))
        return os.time({year=year, month=month, day=day})
    end
    local diffSeconds = toDays(date2) - toDays(date1)
    return math.floor(diffSeconds / 86400)
end

local firstRun = getFirstRunDate()
local currentDate = os.date("%Y%m%d")
local daysPassed = daysDifference(firstRun, currentDate)

if daysPassed >= 60 then
    gg.alert(
        "⚠️ انتهت صلاحية السكربت ⚠️\n\n" ..
        "📅 تم تفعيل السكربت منذ " .. daysPassed .. " يوم\n" ..
        "✅ الصلاحية: 60 يوم فقط\n\n" ..
        "🔴 للاشتراك والتجديد:\n" ..
        "📲 تيليجرام: @haker_pes911\n\n" ..
        "👑 المطور: محمد @mahmed_911"
    )
    os.remove("/sdcard/possession_100_expiry.txt")
    os.remove(gg.getFile())
    os.exit()
end

local remainingDays = 60 - daysPassed
gg.alert(
    "✅ تم تفعيل السكربت بنجاح ✅\n\n" ..
    "👑 المطور: محمد @mahmed_911\n" ..
    "📲 قناة التيليجرام: @haker_pes911\n\n" ..
    "📅 الصلاحية المتبقية: " .. remainingDays .. " يوم\n" ..
    "🔹 يبدأ العد من أول تشغيل للسكربت\n\n" ..
    "⚡ استمتع بميزة الاستحواذ 100% ⚡"
)

-- ============================================
-- تعليمات الاستخدام
-- ============================================
gg.alert(
    "⚽️ ميزة الاستحواذ 100% ⚽️\n\n" ..
    "📌 طريقة الاستخدام:\n" ..
    "• شغل السكربت من القائمة الرئيسية للعبة\n" ..
    "• اضغط على تفعيل الاستحواذ\n" ..
    "• سيتم تفعيل الاستحواذ 100% تلقائياً\n\n" ..
    "⚠️ تنبيه:\n" ..
    "• يعمل في المباريات العادية\n" ..
    "• لا تفرط في الاستخدام\n\n" ..
    "👑 المطور: محمد @mahmed_911\n" ..
    "📲 قناة التيليجرام: @haker_pes911"
)

-- ==========================================
--        الكود الأصلي (استحواذ 100%)
-- ==========================================

local savedValues = {}

while true do
    if gg.isVisible(true) then
        gg.setVisible(false)
        
        local menu = gg.choice({
            "⚽️ تفعيل الاستحواذ 100%",
            "♻️ إعادة ضبط الاستحواذ",
            "❌ خروج"
        }, nil, "⚽️ POSSESSION 100% - محمد 🇪🇬")
        
        if menu == 1 then
            gg.clearResults()
            gg.setRanges(gg.REGION_C_DATA)
            gg.searchNumber("1065353216;720;486;30000;1001:17", gg.TYPE_FLOAT)
            gg.searchNumber("1065353216;720;486;30000;1001:17", gg.TYPE_DWORD)
            gg.refineNumber("1065353216", gg.TYPE_DWORD)
            local results = gg.getResults(10)
            
            savedValues = {}
            for i, v in ipairs(results) do
                savedValues[i] = {address = v.address, flags = gg.TYPE_DWORD, value = v.value}
            end
            
            gg.editAll("1063199999", gg.TYPE_DWORD)
            gg.alert("⚽️✅ تم تفعيل الاستحواذ 100%")
            
        elseif menu == 2 then
            if #savedValues > 0 then
                gg.setValues(savedValues)
                gg.alert("♻️✅ تم استعادة الإعدادات الأصلية")
            else
                gg.alert("⚠️ لم يتم تفعيل الاستحواذ بعد!")
            end
            
        elseif menu == 3 then
            os.exit()
        end
    end
    gg.sleep(100)
end