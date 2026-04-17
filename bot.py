import telebot
import os

# التوكن بتاعك
TOKEN = "8676767428:AAGuSwlfg932tOzZ-kAdtg5z2pBvG2QDZZc"
bot = telebot.TeleBot(TOKEN)

FOLDER = os.path.dirname(os.path.abspath(__file__))

# قائمة الملفات الجديدة والقديمة
FILES = {
    "Anti_Ban.lua": "🛡️ مضاد الحظر VIP",
    "Auto_Win.lua": "⚡ الفوز التلقائي اونلاين",
    "Cancel_Match.lua": "📛 الغاء المباراة اونلاين",
    "Player_Fitness.lua": "⬆️ لياقة اللاعبين اونلاين",
    "Penalty_Kick.lua": "🥅 ركلات الترجيح ضد البوت",
    "Fast_Shooting.lua": "🚀 تسديد سريع ضد البوت",
    "Freeze_GK.lua": "❄️ تجميد حارس المرمى ضد البوت",
    "Global_Squad.lua": "🌍 تشكيلة عالمي",
    "Barca_Icon.lua": "🔵 آيكون برشلونة",
    "Barca_BigTime.lua": "🔴 بيج تايم برشلونة",
    "Luck_95.lua": "🍀 حظ 95% (تفتيح باكات)",
    "Possession_100.lua": "⚽ استحواذ 100%"
}

@bot.message_handler(commands=['start'])
def start(message):
    # row_width=2 عشان يخلي كل زرارين جنب بعض وشكلهم شيك
    markup = telebot.types.ReplyKeyboardMarkup(resize_keyboard=True, row_width=2)
    buttons = [telebot.types.KeyboardButton(name) for name in FILES.values()]
    markup.add(*buttons)
    markup.add(telebot.types.KeyboardButton("❌ اغلاق"))
    
    welcome_msg = (
        "Welcome to MAHMEDTHEBLAK Bot 👑\n\n"
        "جاهز يا وحش؟ اختار السكربت اللي محتاجه وهيتبعتلك فوراً."
    )
    bot.send_message(message.chat.id, welcome_msg, reply_markup=markup)

@bot.message_handler(func=lambda message: message.text in FILES.values())
def send_file(message):
    for filename, name in FILES.items():
        if message.text == name:
            file_path = os.path.join(FOLDER, filename)
            if os.path.exists(file_path):
                with open(file_path, "rb") as f:
                    bot.send_document(message.chat.id, f, caption=f"✅ تم استخراج ملف: {name}")
            else:
                bot.reply_to(message, f"❌ الملف {filename} مش موجود في السيرفر، اتأكد انك رفعته.")
            return

print("✅ MAHMEDTHEBLAK Bot is Ready...")
bot.infinity_polling()
