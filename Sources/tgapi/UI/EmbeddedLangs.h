#import <Foundation/Foundation.h>

static inline NSDictionary *GetAllTranslations(NSString *code) {
  if ([code isEqualToString:@"tr"]) {
    return @{
      @"SHOW_IOS_RESTRICTED_TITLE" : @"App Store Tarafından Gizlenen Sohbetleri Göster",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"App Store kuralları gereği yalnızca iPhone'da gizlenen kanal ve gönderileri açar. Etkinleştirdikten sonra uygulamayı yeniden başlatın.",
      @"GHOST_MODE_SECTION_HEADER" : @"Hayalet Modu",
      @"READ_RECEIPT_SECTION_HEADER" : @"Okundu Bilgileri",
      @"MISC_SECTION_HEADER" : @"Gizlilik ve Ekstralar",
      @"FILE_FIXER_SECTION_HEADER" : @"Dosya Seçici Düzeltmesi",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Sahte Konum",
      @"LANGUAGE_SECTION_HEADER" : @"Dil",
      @"CREDITS_SECTION_HEADER" : @"Emeği Geçenler",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Çevrim İçi Durumunu Gizle",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Çevrim içi olduğunuzun başkaları tarafından görülmesini engeller.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Yazıyor Durumunu Gizle",
      @"DISABLE_TYPING_STATUS_SUBTITLE" :
          @"Mesaj yazarken 'yazıyor…' göstergesini gizler.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"Video Kaydetme Durumunu Gizle",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Video kaydederken göstergeyi gizler.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"Video Yükleme Durumunu Gizle",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Video yüklerken göstergeyi gizler.",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Ses Kaydı Durumunu Gizle",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Sesli mesaj kaydederken göstergeyi gizler.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Ses Yükleme Durumunu Gizle",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Sesli mesaj yüklerken göstergeyi gizler.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"Fotoğraf Yükleme Durumunu Gizle",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Fotoğraf yüklerken göstergeyi gizler.",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"Dosya Yükleme Durumunu Gizle",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Dosya yüklerken göstergeyi gizler.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Konum Seçme Durumunu Gizle",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Paylaşılacak konum seçilirken göstergeyi gizler.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Kişi Seçme Durumunu Gizle",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"Paylaşılacak kişi seçilirken göstergeyi gizler.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Oyun Oynama Durumunu Gizle",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Uygulama içi oyun oynarken göstergeyi gizler.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Yuvarlak Video Kaydetme Durumunu Gizle",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Yuvarlak video mesajı kaydederken göstergeyi gizler.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Yuvarlak Video Yükleme Durumunu Gizle",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Yuvarlak video mesajı yüklerken göstergeyi gizler.",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Grup Aramasında Konuşma Durumunu Gizle",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Grup aramasında konuşurken göstergeyi gizler.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Çıkartma Seçme Durumunu Gizle",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Çıkartma seçerken göstergeyi gizler.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Emoji Etkileşim Durumunu Gizle",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Emojilerle etkileşime girerken göstergeyi gizler.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Emoji Tepki Durumunu Gizle",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Bir mesaja emoji ile tepki verirken göstergeyi gizler.",
      @"READ_RECEIPTS" : @"Okundu Bilgileri",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"Mesaj Okundu Bilgisini Kapat",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Mesajlarını okuduğunuzu başkaları göremez.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"Hikaye Görüntülenme Bilgisini Kapat",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Hikayelerini izlediğinizi başkaları göremez.",
      @"MISC" : @"Gizlilik ve Ekstralar",
      @"DISABLE_ALL_ADS_TITLE" : @"Tüm Reklamları Kapat",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Uygulamadaki sponsorlu mesajları ve promosyon içeriklerini kaldırır.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"Kısıtlı Medyayı Kaydet",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Yönlendirme kısıtlamalarını atlayın — korumalı sohbetlerden ve "
          @"kanallardan medya kaydedin ve yönlendirin.",
      @"ANTI_REVOKE_TITLE" : @"Silinen Mesajları Sakla",
      @"ANTI_REVOKE_SUBTITLE" :
          @"Gönderen kişi sildikten sonra bile mesajları sohbetinizde tutun. "
          @"Silinen mesajlar sizin için görünür kalır.",
      @"ANTI_EDIT_TITLE" : @"Düzenleme Geçmişi",
      @"ANTI_EDIT_SUBTITLE" :
          @"Son düzenlenen metni görünür tutun ve önceki sürümleri kaydedin. "
          @"Geçmişi görmek için düzenlenmiş mesajlardaki kalem simgesine dokunun.",
      @"ANTI_SCREENSHOT_TITLE" : @"Ekran Görüntüsü Bildirimlerini Kapat",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Gizli sohbetlerde ve korumalı kanallarda karşı tarafa bildirim "
          @"gitmeden ekran görüntüsü alın.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Kaybolan Medyaları Serbestçe Görüntüle",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Kendi kendini imha etme zamanlayıcısını tetiklemeden tek seferlik "
          @"ve kaybolan fotoğraf/videoları açın. Medya yerel olarak görünür kalır.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Otomatik Silinen Mesajları Sakla",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Otomatik silme özelliği olan sohbetlerdeki (1 gün, 7 gün vb.) "
          @"mesajların silinmesini önleyin. Süre dolsa bile mesajlar görünür kalır.",
      @"FIX_FILE_PICKER_TITLE" : @"Dosya Seçiciyi Düzelt",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Harici yüklenen (sideloaded) sürümlerde Dosyalar uygulamasından "
          @"dosya seçememe sorununu düzeltir.",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Dosya Seçici Önbelleğini Temizle",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Dosya Seçici, dosyaları geçici bir dizine kopyalar. Depolama alanını "
          @"boşaltmak için önbelleği temizlemek üzere buraya dokunun.",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Onayla",
      @"CACHE_CLEAR_WARNING_MESSAGE" :
          @"Dosya seçici önbelleğini temizlemek istediğinizden emin misiniz?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Sahte Konumu Etkinleştir",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Cihazınızın GPS'ini geçersiz kılın ve bunun yerine özel bir konum paylaşın.",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Sahte Konum Seç",
      @"APPLY" : @"Uygula",
      @"APPLY_CHANGES" :
          @"Değişikliklerin uygulanması için uygulama kapanıp yeniden başlatılacak. Devam edilsin mi?",
      @"OK" : @"Tamam",
      @"CANCEL" : @"İptal",
      @"DISCLAIMER" : @"Yasal Uyarı",
      @"AUTHOR_MESSAGE" :
          @"Lead, Telegram için bağımsız bir eklentidir. Telegram FZ-LLC ile bağlantılı değildir ve onun tarafından onaylanmamıştır; Telegram adı ve logosu sahiplerine aittir.\n\nEklenti yalnızca cihazınızda çalışır ve geliştiriciye hiçbir şey göndermez. Kullanarak Telegram kurallarına uymaktan ve hesabınız için olası sonuçlardan siz sorumlu olursunuz.\n\nHata mı buldunuz ya da bir fikriniz mi var? @Leadgramm’a yazın.",
    };
  }

  if ([code isEqualToString:@"ar"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"سجل التعديلات",
      @"ANTI_EDIT_SUBTITLE" : @"يبقي آخر نص معدَّل ظاهرًا ويحفظ الإصدارات السابقة.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"يخفي المؤشر عند رفع رسالة فيديو دائرية.",
      @"DISCLAIMER" : @"إخلاء المسؤولية",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"إظهار المحادثات المحجوبة بسبب App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"يفتح القنوات والمنشورات المخفية على iPhone فقط بسبب قواعد App Store. أعد تشغيل التطبيق بعد التفعيل.",
      @"GHOST_MODE_SECTION_HEADER" : @"وضع الشبح",
      @"READ_RECEIPT_SECTION_HEADER" : @"إيصالات القراءة",
      @"MISC_SECTION_HEADER" : @"متنوع",
      @"FILE_FIXER_SECTION_HEADER" : @"إصلاح منتقي الملفات",
      @"FAKE_LOCATION_SECTION_HEADER" : @"موقع وهمي",
      @"LANGUAGE_SECTION_HEADER" : @"اللغة",
      @"CREDITS_SECTION_HEADER" : @"الاعتمادات",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"تعطيل حالة الإنترنت",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" : @"عدم عرض حالتك كأونلاين.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"تعطيل حالة الكتابة",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"عدم عرض أنك تقوم بكتابة رسالة.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"تعطيل حالة تسجيل الفيديو",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم بتسجيل فيديو.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"تعطيل حالة تحميل الفيديو",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" : @"إخفاء عند تحميل فيديو",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"تعطيل تسجيل الرسائل الصوتية",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم بتسجيل رسالة صوتية.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"تعطيل حالة تحميل الرسائل الصوتية",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم بتحميل رسالة صوتية.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"تعطيل حالة تحميل الصور",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" : @"إخفاء عند تحميل صورة",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"تعطيل حالة تحميل الملفات",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم بتحميل ملف.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"تعطيل اختيار الموقع",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم باختيار موقع.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"تعطيل اختيار جهة الاتصال",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"عدم عرض أنك تقوم باختيار جهة اتصال.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"تعطيل حالة اللعب",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" : @"عدم عرض أنك تلعب لعبة.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"تعطيل تسجيل الفيديو الدائري",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم بتسجيل فيديو دائري.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"تعطيل حالة تحميل الفيديو الدائري",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"تعطيل التحدث في المكالمات الجماعية",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"عدم عرض أنك تتحدث في مكالمة جماعية.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" : @"تعطيل اختيار الملصق",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"عدم عرض أنك تقوم باختيار ملصق.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" : @"تعطيل التفاعل مع الإيموجي",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"عدم عرض أنك تتفاعل مع إيموجي.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" : @"تعطيل إقرار الإيموجي",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"عدم عرض أنك قمت بإقرار الإيموجي.",
      @"READ_RECEIPTS" : @"إيصالات القراءة",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"تعطيل إيصالات قراءة الرسائل",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" : @"عدم إظهار أنك قرأت الرسالة.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"تعطيل إيصالات قراءة القصص",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" : @"عدم إظهار أنك شاهدت القصة.",
      @"MISC" : @"متفرقات",
      @"DISABLE_ALL_ADS_TITLE" : @"تعطيل جميع الإعلانات",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"إزالة الإعلانات والمحتوى الترويجي من التطبيق.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"تمكين حفظ المحتوى المحمي",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"تجاوز القيود وحفظ المحتوى المحمي.",
      @"ANTI_REVOKE_TITLE" : @"مانع حذف الرسائل",
      @"ANTI_REVOKE_SUBTITLE" :
          @"إبقاء الرسائل في المحادثة حتى بعد حذفها من قِبَل المُرسِل.",
      @"ANTI_SCREENSHOT_TITLE" : @"إخفاء إشعار لقطة الشاشة",
      @"ANTI_SCREENSHOT_SUBTITLE" : @"منع إرسال إشعار التقاط لقطة الشاشة في "
                                    @"المحادثات السرية والقنوات المحمية.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"عرض الوسائط المختفية بحرية",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" : @"فتح الصور/الفيديوهات التي تختفي لمرة "
                                       @"واحدة دون تشغيل مؤقت التدمير الذاتي.",
      @"ANTI_AUTO_DELETE_TITLE" : @"حفظ الرسائل ذات الحذف التلقائي",
      @"ANTI_AUTO_DELETE_SUBTITLE" : @"منع حذف الرسائل في المحادثات ذات الحذف "
                                     @"التلقائي (يوم واحد، 7 أيام، إلخ).",
      @"FIX_FILE_PICKER_TITLE" : @"إصلاح منتقي الملفات",
      @"FIX_FILE_PICKER_SUBTITLE" : @"يصلح المشكلة التي تمنع اختيار الملفات من "
                                    @"تطبيق الملفات في النسخ الجانبية",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"مسح ذاكرة منتقي الملفات المؤقتة",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"لأن منتقي الملفات ينسخ الملفات إلى مجلد مؤقت، يجب مسحها يدوياً",
      @"CACHE_CLEAR_WARNING_TITLE" : @"تأكيد",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"هل أنت متأكد؟",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"تمكين تزييف الموقع",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"يسمح لك بتزييف موقع GPS الخاص بجهازك",
      @"SELECT_FAKE_LOCATION_TITLE" : @"اختر الموقع",
      @"APPLY" : @"تطبيق",
      @"APPLY_CHANGES" : @"هل أنت متأكد أنك تريد تطبيق هذه التغييرات؟",
      @"OK" : @"موافق",
      @"CANCEL" : @"إلغاء",
      @"AUTHOR_MESSAGE" :
          @"Lead إضافة مستقلة لتيليجرام، وهي غير تابعة لشركة Telegram FZ-LLC ولا معتمدة منها؛ اسم تيليجرام وشعاره ملك لأصحابهما.\n\nتعمل الإضافة على جهازك فقط ولا ترسل أي شيء إلى المطوّر. باستخدامها تكون مسؤولًا عن الالتزام بقواعد تيليجرام وعن أي عواقب محتملة على حسابك.\n\nوجدت خطأ أو لديك فكرة؟ راسلنا على @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"ja"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"編集履歴",
      @"ANTI_EDIT_SUBTITLE" : @"最新の編集テキストを表示したまま、以前のバージョンを保存します。",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"丸いビデオメッセージのアップロード中のインジケーターを隠します。",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"App Storeでブロックされたチャットを表示",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"App Storeの規約によりiPhoneでのみ非表示のチャンネルや投稿を開きます。オンにした後はアプリを再起動してください。",
      @"GHOST_MODE_SECTION_HEADER" : @"ゴーストモード",
      @"READ_RECEIPT_SECTION_HEADER" : @"既読通知",
      @"MISC_SECTION_HEADER" : @"その他",
      @"FILE_FIXER_SECTION_HEADER" : @"ファイル選択の修正",
      @"FAKE_LOCATION_SECTION_HEADER" : @"位置情報の偽装",
      @"LANGUAGE_SECTION_HEADER" : @"言語",
      @"CREDITS_SECTION_HEADER" : @"クレジット",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"オンライン表示を無効化",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"他のユーザーにオンライン状態を表示しません。",
      @"DISABLE_TYPING_STATUS_TITLE" : @"入力中表示を無効化",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"メッセージ入力中の表示を隠します。",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"動画録画中表示を無効化",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"動画を録画中であることを隠します。",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" :
          @"動画アップロード中表示を無効化",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"動画をアップロード中であることを隠します",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"ボイスメッセージ録音中表示を無効化",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"ボイスメッセージを録音中であることを隠します。",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"ボイスメッセージアップロード中表示を無効化",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"ボイスメッセージをアップロード中であることを隠します。",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" :
          @"写真アップロード中表示を無効化",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"写真をアップロード中であることを隠します",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" :
          @"ファイルアップロード中表示を無効化",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"ファイルをアップロード中であることを隠します。",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"位置情報選択中表示を無効化",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"位置情報を選択中であることを隠します。",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"連絡先選択中表示を無効化",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"連絡先を選択中であることを隠します。",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"ゲームプレイ中表示を無効化",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"ゲームプレイ中であることを隠します。",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"ラウンド動画録画中表示を無効化",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"ラウンド動画を録画中であることを隠します。",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"ラウンド動画アップロード中表示を無効化",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"グループ通話発言中表示を無効化",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"グループ通話で発言中であることを隠します。",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"ステッカー選択中表示を無効化",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"ステッカーを選択中であることを隠します。",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" : @"絵文字操作中表示を無効化",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"絵文字を操作中であることを隠します。",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"絵文字リアクション表示を無効化",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"メッセージに絵文字でリアクションしたことを隠します。",
      @"READ_RECEIPTS" : @"既読通知",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"メッセージ既読通知を無効化",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"メッセージを読んだことを相手に通知しません。",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"ストーリー既読通知を無効化",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"ストーリーを見たことを相手に通知しません。",
      @"MISC" : @"その他",
      @"DISABLE_ALL_ADS_TITLE" : @"全ての広告を無効化",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"アプリからプロモーションコンテンツと広告を削除します。",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"保護されたコンテンツの保存を許可",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"保存が制限されているコンテンツも保存できるようにします。",
      @"ANTI_REVOKE_TITLE" : @"メッセージ削除防止",
      @"ANTI_REVOKE_SUBTITLE" :
          @"送信者がメッセージを削除してもチャットに残します。",
      @"ANTI_SCREENSHOT_TITLE" : @"スクリーンショット通知を隠す",
      @"ANTI_SCREENSHOT_SUBTITLE" : @"シークレットチャットや保護チャンネルでの"
                                    @"スクリーンショット通知を送信しません。",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"消えるメディアを自由に表示",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"自壊タイマーを起動せずに1回限りの写真/動画を開く。",
      @"ANTI_AUTO_DELETE_TITLE" : @"自動削除メッセージを保存",
      @"ANTI_AUTO_DELETE_SUBTITLE" : @"自動削除（1日、7日など）のあるチャットで"
                                     @"メッセージが削除されるのを防ぐ。",
      @"FIX_FILE_PICKER_TITLE" : @"ファイルピッカーを修正",
      @"FIX_FILE_PICKER_SUBTITLE" : @"サイドロード版でファイルアプリからファイ"
                                    @"ルを選択できない問題を修正します。",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" :
          @"ファイルピッカーのキャッシュをクリア",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"ファイルピッカーはファイルを一時ディレクトリにコピーするため、手動"
          @"でクリアする必要があります。",
      @"CACHE_CLEAR_WARNING_TITLE" : @"確認",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"本当によろしいですか？",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"位置情報の偽装を有効化",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"デバイスのGPS位置情報を偽装することができます",
      @"SELECT_FAKE_LOCATION_TITLE" : @"位置情報を選択",
      @"APPLY" : @"適用",
      @"APPLY_CHANGES" : @"これらの変更を適用してもよろしいですか",
      @"OK" : @"OK",
      @"CANCEL" : @"キャンセル",
      @"DISCLAIMER" : @"免責事項",
      @"AUTHOR_MESSAGE" :
          @"Lead は Telegram 向けの独立したツイークで、Telegram FZ-LLC とは関係がなく、承認も受けていません。Telegram の名称とロゴは各所有者に帰属します。\n\nツイークはお使いの端末上でのみ動作し、開発者には何も送信しません。ご利用の際は、Telegram の規約を守ること、およびアカウントに生じうる結果について、ご自身で責任を負うものとします。\n\nバグやアイデアは @Leadgramm までお寄せください。",
    };
  }
  if ([code isEqualToString:@"pt-BR"]) {
    return @{
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Mostrar chats bloqueados pela App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Abre canais e publicações ocultos apenas no iPhone por regras da App Store. Reinicie o aplicativo depois de ativar.",
      @"GHOST_MODE_SECTION_HEADER" : @"Modo Fantasma",
      @"READ_RECEIPT_SECTION_HEADER" : @"Confirmações de leitura",
      @"MISC_SECTION_HEADER" : @"Privacidade e extras",
      @"FILE_FIXER_SECTION_HEADER" : @"Correção do seletor de arquivos",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Localização falsa",
      @"LANGUAGE_SECTION_HEADER" : @"Idioma",
      @"CREDITS_SECTION_HEADER" : @"Créditos",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Ocultar status online",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" : @"Impede que outras pessoas vejam quando você está online.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Ocultar status de digitação",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"Oculta o indicador de “digitando…” enquanto você escreve uma mensagem.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"Ocultar status de gravação de vídeo",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você grava um vídeo.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"Ocultar status de envio de vídeo",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você envia um vídeo.",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" : @"Ocultar status de gravação de voz",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você grava uma mensagem de voz.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" : @"Ocultar status de envio de voz",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você envia uma mensagem de voz.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"Ocultar status de envio de foto",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você envia uma foto.",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"Ocultar status de envio de arquivo",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você envia um arquivo.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"Ocultar status de escolha de localização",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você escolhe uma localização para compartilhar.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Ocultar status de escolha de contato",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" : @"Oculta o indicador enquanto você escolhe um contato para compartilhar.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Ocultar status de jogo",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você joga um jogo inline.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" : @"Ocultar status de gravação de vídeo circular",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você grava uma mensagem de vídeo circular.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" : @"Ocultar status de envio de vídeo circular",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você envia uma mensagem de vídeo circular.",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" : @"Ocultar status de fala em chamada em grupo",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você fala em uma chamada em grupo.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" : @"Ocultar status de escolha de figurinha",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você escolhe uma figurinha.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" : @"Ocultar status de interação com emoji",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" : @"Oculta o indicador enquanto você interage com um emoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" : @"Ocultar status de reação com emoji",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" : @"Oculta o indicador quando você reage a uma mensagem com emoji.",
      @"READ_RECEIPTS" : @"Confirmações de leitura",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"Desativar confirmação de leitura de mensagens",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" : @"Outras pessoas não verão que você leu as mensagens delas.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"Desativar confirmação de visualização de Stories",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" : @"Outras pessoas não verão que você visualizou os Stories delas.",
      @"MISC" : @"Privacidade e extras",
      @"DISABLE_ALL_ADS_TITLE" : @"Desativar todos os anúncios",
      @"DISABLE_ALL_ADS_SUBTITLE" : @"Remove mensagens patrocinadas e conteúdo promocional do aplicativo.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"Salvar mídia restrita",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" : @"Ignora restrições de encaminhamento para salvar e encaminhar mídia de chats e canais protegidos.",
      @"ANTI_REVOKE_TITLE" : @"Salvar mensagens apagadas",
      @"ANTI_REVOKE_SUBTITLE" : @"Mantém as mensagens no chat mesmo depois que o remetente as apaga. As mensagens apagadas continuam visíveis para você.",
      @"ANTI_EDIT_TITLE" : @"Histórico de edições",
      @"ANTI_EDIT_SUBTITLE" : @"Mantém visível o texto editado mais recente e salva as versões anteriores. Toque no ícone de lápis das mensagens editadas para ver o histórico.",
      @"ANTI_SCREENSHOT_TITLE" : @"Desativar notificações de captura de tela",
      @"ANTI_SCREENSHOT_SUBTITLE" : @"Faça capturas de tela em chats secretos e canais protegidos sem enviar uma notificação para a outra pessoa.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Ver mídia temporária livremente",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" : @"Abra fotos e vídeos de visualização única ou temporários sem acionar o temporizador de autodestruição. A mídia permanece visível localmente.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Salvar mensagens com exclusão automática",
      @"ANTI_AUTO_DELETE_SUBTITLE" : @"Impede que mensagens em chats com exclusão automática (1 dia, 7 dias etc.) sejam apagadas. Elas continuam visíveis mesmo após o tempo expirar.",
      @"FIX_FILE_PICKER_TITLE" : @"Corrigir seletor de arquivos",
      @"FIX_FILE_PICKER_SUBTITLE" : @"Corrige o problema que impede selecionar arquivos no app Arquivos em versões instaladas por sideload.",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Limpar cache do seletor de arquivos",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" : @"O seletor de arquivos copia arquivos para uma pasta temporária. Toque aqui para limpar o cache e liberar espaço.",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Confirmar",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"Tem certeza de que deseja limpar o cache do seletor de arquivos?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Ativar localização falsa",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" : @"Substitui a localização GPS do dispositivo e permite compartilhar uma localização personalizada.",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Selecionar localização falsa",
      @"APPLY" : @"Aplicar",
      @"APPLY_CHANGES" : @"O aplicativo será fechado e reiniciado para aplicar as alterações. Continuar?",
      @"OK" : @"OK",
      @"CANCEL" : @"Cancelar",
      @"DISCLAIMER" : @"Aviso legal",
      @"AUTHOR_MESSAGE" : @"Este tweak para Telegram destina-se apenas a uso pessoal e educacional. Não somos afiliados ao Telegram de nenhuma forma. Todas as marcas registradas, incluindo o nome e o logotipo do Telegram, pertencem aos seus respectivos proprietários. Não use isto para violar regras ou os termos do Telegram — não nos responsabilizamos por eventuais consequências. Use por sua conta e risco.\n\nE, se você gostar, diga alguma coisa. O desenvolvedor realmente aprecia o feedback.\n\nSe quiser apoiar o projeto, entre em contato pelo Telegram.",
    };
  }
  if ([code isEqualToString:@"en"]) {
    return @{
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Show App Store-Blocked Chats",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Opens channels and posts hidden only on iPhone by App Store rules. Restart the app after turning it on.",
      @"GHOST_MODE_SECTION_HEADER" : @"Ghost Mode",
      @"READ_RECEIPT_SECTION_HEADER" : @"Read Receipts",
      @"MISC_SECTION_HEADER" : @"Privacy & Extras",
      @"FILE_FIXER_SECTION_HEADER" : @"File Picker Fix",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Fake Location",
      @"LANGUAGE_SECTION_HEADER" : @"Language",
      @"CREDITS_SECTION_HEADER" : @"Credits",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Hide Online Status",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Prevent others from seeing when you are online.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Hide Typing Status",
      @"DISABLE_TYPING_STATUS_SUBTITLE" :
          @"Hide the 'typing…' indicator when composing a message.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"Hide Recording Video Status",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Hide the indicator when recording a video.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"Hide Uploading Video Status",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Hide the indicator when uploading a video.",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Hide Voice Recording Status",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Hide the indicator when recording a voice message.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Hide Voice Uploading Status",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Hide the indicator when uploading a voice message.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"Hide Uploading Photo Status",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Hide the indicator when uploading a photo.",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"Hide Uploading File Status",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Hide the indicator when uploading a file.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Hide Choosing Location Status",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Hide the indicator when choosing a location to share.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Hide Choosing Contact Status",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"Hide the indicator when selecting a contact to share.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Hide Playing Game Status",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Hide the indicator when playing an inline game.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Hide Recording Round Video Status",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Hide the indicator when recording a round video message.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Hide Uploading Round Video Status",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Hide the indicator when uploading a round video message.",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Hide Speaking in Group Call Status",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Hide the indicator when speaking in a group call.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Hide Choosing Sticker Status",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Hide the indicator when picking a sticker.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Hide Emoji Interaction Status",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Hide the indicator when interacting with emoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Hide Emoji Reaction Status",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Hide the indicator when reacting with emoji to a message.",
      @"READ_RECEIPTS" : @"Read Receipts",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"Disable Message Read Receipts",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Others won't see that you've read their messages.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"Disable Story View Receipts",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Others won't see that you've viewed their stories.",
      @"MISC" : @"Privacy & Extras",
      @"DISABLE_ALL_ADS_TITLE" : @"Disable All Ads",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Remove sponsored messages and promotional content from the app.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"Save Restricted Media",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Bypass forwarding restrictions — save and forward media from "
          @"protected chats and channels.",
      @"ANTI_REVOKE_TITLE" : @"Save Deleted Messages",
      @"ANTI_REVOKE_SUBTITLE" :
          @"Keep messages in your chat even after the sender deletes them. "
          @"Deleted messages stay visible to you.",
      @"ANTI_EDIT_TITLE" : @"Edit History",
      @"ANTI_EDIT_SUBTITLE" :
          @"Keep the latest edited text visible and save previous versions. "
          @"Tap the pencil icon on edited messages to view history.",
      @"ANTI_SCREENSHOT_TITLE" : @"Disable Screenshot Notifications",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Take screenshots in secret chats and protected channels without "
          @"sending a notification to the other person.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"View Disappearing Media Freely",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Open one-time and disappearing photos/videos without triggering "
          @"the self-destruct timer. The media stays visible locally.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Save Auto-Delete Messages",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Prevent messages in chats with auto-delete (1 day, 7 days, etc.) "
          @"from being deleted. Messages stay visible even after the timer "
          @"expires.",
      @"FIX_FILE_PICKER_TITLE" : @"Fix File Picker",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Fixes the issue where you can't pick files from the Files app on "
          @"sideloaded versions.",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Clear File Picker Cache",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"File Picker copies files to a temp directory. Tap here to clear "
          @"that cache and free up storage.",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Confirm",
      @"CACHE_CLEAR_WARNING_MESSAGE" :
          @"Are you sure you want to clear the file picker cache?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Enable Location Spoofing",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Override your device's GPS and share a custom location instead.",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Select Fake Location",
      @"APPLY" : @"Apply",
      @"APPLY_CHANGES" :
          @"The app will close and restart to apply your changes. Continue?",
      @"OK" : @"OK",
      @"CANCEL" : @"Cancel",
      @"DISCLAIMER" : @"Disclaimer",
      @"AUTHOR_MESSAGE" :
          @"Lead is an independent Telegram tweak. It isn't affiliated with or endorsed by Telegram FZ-LLC; the Telegram name and logo belong to their owners.\n\nThe tweak works only on your device and sends nothing to the developer. By using it, you're responsible for following Telegram's rules and for any consequences for your account.\n\nFound a bug or have an idea? Write to @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"es"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"Historial de ediciones",
      @"ANTI_EDIT_SUBTITLE" : @"Mantiene visible el último texto editado y guarda las versiones anteriores.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Oculta el indicador al subir un videomensaje.",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Mostrar chats bloqueados por App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Abre canales y publicaciones ocultos solo en iPhone por las normas de App Store. Reinicia la app tras activarlo.",
      @"GHOST_MODE_SECTION_HEADER" : @"Modo Fantasma",
      @"READ_RECEIPT_SECTION_HEADER" : @"Confirmaciones de Lectura",
      @"MISC_SECTION_HEADER" : @"Misceláneo",
      @"FILE_FIXER_SECTION_HEADER" : @"Reparador de Selector de Archivos",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Ubicación Falsa",
      @"LANGUAGE_SECTION_HEADER" : @"Idioma",
      @"CREDITS_SECTION_HEADER" : @"Créditos",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Desactivar estado en línea",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" : @"No mostrar que estás en línea.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Desactivar estado de escritura",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"No mostrar que estás escribiendo.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" :
          @"Desactivar estado de grabación de video",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"No mostrar que estás grabando un video.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" :
          @"Desactivar estado de carga de video",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" : @"Ocultar al subir un video",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Desactivar grabación de mensajes de voz",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"No mostrar que estás grabando un mensaje de voz.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Desactivar estado de carga de mensaje de voz",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"No mostrar que estás subiendo un mensaje de voz.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" :
          @"Desactivar estado de carga de foto",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" : @"Ocultar al subir una foto",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" :
          @"Desactivar estado de carga de archivo",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"No mostrar que estás subiendo un archivo.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Desactivar selección de ubicación",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"No mostrar que estás eligiendo una ubicación.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Desactivar selección de contacto",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"No mostrar que estás eligiendo un contacto.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Desactivar estado de juego",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"No mostrar que estás jugando.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Desactivar grabación de video redondo",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"No mostrar que estás grabando un video redondo.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Desactivar estado de carga de video redondo",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Desactivar estado de habla en llamada grupal",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"No mostrar que estás hablando en una llamada grupal.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Desactivar selección de stickers",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"No mostrar que estás eligiendo un sticker.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Desactivar interacción con emojis",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"No mostrar que estás interactuando con un emoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Desactivar reconocimiento de emojis",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"No mostrar que has reconocido un emoji.",
      @"READ_RECEIPTS" : @"Recibos de lectura",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" :
          @"Desactivar recibos de lectura de mensajes",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"No mostrar que has leído el mensaje.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" :
          @"Desactivar recibos de lectura de historias",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"No mostrar que has visto la historia.",
      @"MISC" : @"Varios",
      @"DISABLE_ALL_ADS_TITLE" : @"Desactivar todos los anuncios",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Eliminar los anuncios y el contenido patrocinado de la aplicación.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"Activar guardado de contenido protegido",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Eludir restricciones para guardar contenido protegido.",
      @"ANTI_REVOKE_TITLE" : @"Anti-Revocación",
      @"ANTI_REVOKE_SUBTITLE" :
          @"Mantén los mensajes en el chat aunque el remitente los elimine.",
      @"ANTI_SCREENSHOT_TITLE" : @"Ocultar aviso de captura",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Evita notificaciones de captura de pantalla en chats secretos y "
          @"canales protegidos.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Ver medios que desaparecen libremente",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Abrir fotos/videos que desaparecen sin activar el temporizador.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Guardar mensajes de auto-eliminación",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Evita que se eliminen los mensajes en chats con auto-eliminación "
          @"(1 día, 7 días, etc.).",
      @"FIX_FILE_PICKER_TITLE" : @"Reparar Selector de Archivos",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Soluciona el problema que impide seleccionar archivos desde la app "
          @"Archivos en versiones instaladas manualmente",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" :
          @"Borrar Caché del Selector de Archivos",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Como el selector copia los archivos a un directorio temporal, "
          @"debemos borrarlos manualmente",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Confirmar",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"¿Estás seguro?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Activar Ubicación Falsa",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Permite falsificar la ubicación GPS del dispositivo",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Seleccionar Ubicación",
      @"APPLY" : @"Aplicar",
      @"APPLY_CHANGES" : @"¿Estás seguro de que quieres aplicar estos cambios?",
      @"OK" : @"Aceptar",
      @"CANCEL" : @"Cancelar",
      @"DISCLAIMER" : @"Aviso legal",
      @"AUTHOR_MESSAGE" :
          @"Lead es un tweak independiente para Telegram. No está afiliado ni respaldado por Telegram FZ-LLC; el nombre y el logotipo de Telegram pertenecen a sus propietarios.\n\nEl tweak funciona solo en tu dispositivo y no envía nada al desarrollador. Al usarlo, tú eres responsable de cumplir las normas de Telegram y de las posibles consecuencias para tu cuenta.\n\n¿Encontraste un error o tienes una idea? Escribe a @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"it"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"Cronologia modifiche",
      @"ANTI_EDIT_SUBTITLE" : @"Mantiene visibile l’ultimo testo modificato e salva le versioni precedenti.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Nasconde l’indicatore durante il caricamento di un videomessaggio.",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Mostra chat bloccate da App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Apre canali e post nascosti solo su iPhone dalle regole di App Store. Riavvia l'app dopo averlo attivato.",
      @"GHOST_MODE_SECTION_HEADER" : @"Modalità Fantasma",
      @"READ_RECEIPT_SECTION_HEADER" : @"Conferme di lettura",
      @"MISC_SECTION_HEADER" : @"Varie",
      @"FILE_FIXER_SECTION_HEADER" : @"Correzione selezione file",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Posizione falsa",
      @"LANGUAGE_SECTION_HEADER" : @"Lingua",
      @"CREDITS_SECTION_HEADER" : @"Crediti",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Disattiva stato online",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Impedisci agli altri di vederti online.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Disattiva stato di digitazione",
      @"DISABLE_TYPING_STATUS_SUBTITLE" :
          @"Nascondi quando stai scrivendo messaggi.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" :
          @"Disattiva stato di registrazione video",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Nascondi quando stai registrando un video.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" :
          @"Disattiva stato di caricamento video",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Nascondi quando stai caricando un video",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Disattiva stato di registrazione messaggio vocale",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Nascondi quando stai registrando un messaggio vocale.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Disattiva stato di caricamento messaggio vocale",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Nascondi quando stai caricando un messaggio vocale.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" :
          @"Disattiva stato di caricamento foto",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Nascondi quando stai caricando una foto",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" :
          @"Disattiva stato di caricamento file",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Nascondi quando stai caricando un file.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Disattiva stato di selezione posizione",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Nascondi quando stai scegliendo una posizione.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Disattiva selezione contatto",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"Nascondi quando stai scegliendo un contatto.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Disattiva stato di gioco",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Nascondi quando stai giocando.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Disattiva stato di registrazione video rotondo",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Nascondi quando stai registrando un video rotondo.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Disattiva stato di caricamento video rotondo",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Disattiva stato di parola in chiamata di gruppo",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Nascondi quando stai parlando in una chiamata di gruppo.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Disattiva stato di selezione sticker",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Nascondi quando stai scegliendo uno sticker.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Disattiva stato di interazione con emoji",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Nascondi quando interagisci con un'emoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Disattiva stato di reazione con emoji",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Nascondi quando reagisci con un'emoji a un messaggio.",
      @"READ_RECEIPTS" : @"Conferme di lettura",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" :
          @"Disattiva conferme di lettura messaggi",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Impedisci agli altri di vedere che hai letto i loro messaggi.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" :
          @"Disattiva conferme di lettura storie",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Impedisci agli altri di vedere che hai visualizzato le loro "
          @"storie.",
      @"MISC" : @"Varie",
      @"DISABLE_ALL_ADS_TITLE" : @"Disattiva tutti gli annunci",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Rimuove contenuti promozionali e annunci dall'app.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"Consenti salvataggio contenuti protetti",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Bypassa le restrizioni sul salvataggio dei contenuti protetti.",
      @"ANTI_REVOKE_TITLE" : @"Anti-Revoca",
      @"ANTI_REVOKE_SUBTITLE" : @"Mantieni i messaggi nella chat anche dopo "
                                @"che il mittente li elimina.",
      @"ANTI_SCREENSHOT_TITLE" : @"Nascondi notifica screenshot",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Impedisce l'invio di notifiche di screenshot nelle chat private e "
          @"nei canali protetti.",
      @"ANTI_SELF_DESTRUCT_TITLE" :
          @"Visualizza media che scompaiono liberamente",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" : @"Apri foto/video che scompaiono senza "
                                       @"attivare il timer di autodistruzione.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Salva messaggi ad auto-eliminazione",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Impedisce l'eliminazione dei messaggi nelle chat con "
          @"auto-eliminazione (1 giorno, 7 giorni, ecc.).",
      @"FIX_FILE_PICKER_TITLE" : @"Correggi selezione file",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Corregge il problema per cui non puoi selezionare file dall'app "
          @"File nelle versioni sideloaded",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Svuota cache selezione file",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Poiché il selettore file copia i file in una directory temporanea, "
          @"dobbiamo svuotarla manualmente",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Conferma",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"Sei sicuro?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Abilita falsificazione posizione",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Ti consente di falsificare la posizione GPS del dispositivo",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Seleziona posizione",
      @"APPLY" : @"Applica",
      @"APPLY_CHANGES" : @"Sei sicuro di voler applicare queste modifiche?",
      @"OK" : @"Ok",
      @"CANCEL" : @"Annulla",
      @"DISCLAIMER" : @"Avvertenza",
      @"AUTHOR_MESSAGE" :
          @"Lead è un tweak indipendente per Telegram. Non è affiliato né approvato da Telegram FZ-LLC; il nome e il logo di Telegram appartengono ai rispettivi proprietari.\n\nIl tweak funziona solo sul tuo dispositivo e non invia nulla allo sviluppatore. Usandolo, sei tu responsabile del rispetto delle regole di Telegram e delle eventuali conseguenze per il tuo account.\n\nHai trovato un bug o hai un’idea? Scrivi a @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"cn"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"编辑历史",
      @"ANTI_EDIT_SUBTITLE" : @"保留最新编辑的文本并保存之前的版本。",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"上传圆形视频消息时隐藏提示。",
      @"DISCLAIMER" : @"免责声明",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"显示被 App Store 屏蔽的聊天",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"打开仅因 App Store 规则在 iPhone 上被隐藏的频道和帖子。开启后请重启应用。",
      @"GHOST_MODE_SECTION_HEADER" : @"隐身模式",
      @"READ_RECEIPT_SECTION_HEADER" : @"阅读回执",
      @"MISC_SECTION_HEADER" : @"其他",
      @"FILE_FIXER_SECTION_HEADER" : @"文件选择器修复",
      @"FAKE_LOCATION_SECTION_HEADER" : @"虚拟位置",
      @"LANGUAGE_SECTION_HEADER" : @"语言",
      @"CREDITS_SECTION_HEADER" : @"致谢",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"隐藏在线状态",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" : @"防止他人看到你在线。",
      @"DISABLE_TYPING_STATUS_TITLE" : @"隐藏输入状态",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"隐藏你正在输入的信息状态。",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"隐藏视频录制状态",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"隐藏你正在录制视频时的状态。",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"隐藏视频上传状态",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" : @"上传视频时隐藏状态",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" : @"隐藏语音消息录制状态",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"隐藏你正在录制语音消息时的状态。",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" : @"隐藏语音消息上传状态",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"隐藏你正在上传语音消息时的状态。",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"隐藏照片上传状态",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" : @"上传照片时隐藏状态",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"隐藏文件上传状态",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" : @"隐藏你正在上传文件的状态。",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"隐藏选择位置状态",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"隐藏你正在选择位置的状态。",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"隐藏选择联系人状态",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" : @"隐藏你正在选择联系人的状态。",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"隐藏游戏状态",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" : @"隐藏你正在玩游戏的状态。",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" : @"隐藏圆形视频录制状态",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"隐藏你正在录制圆形视频的状态。",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" : @"隐藏圆形视频上传状态",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" : @"隐藏群组通话发言状态",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"隐藏你在群组通话中发言时的状态。",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" : @"隐藏选择贴纸状态",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"隐藏你正在选择贴纸的状态。",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" : @"隐藏表情互动状态",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"隐藏你与表情互动时的状态。",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" : @"隐藏表情反应状态",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"隐藏你用表情回应消息时的状态。",
      @"READ_RECEIPTS" : @"已读回执",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"关闭消息已读回执",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" : @"防止他人知道你已阅读消息。",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"关闭故事已读回执",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" : @"防止他人知道你已查看故事。",
      @"MISC" : @"其他",
      @"DISABLE_ALL_ADS_TITLE" : @"关闭所有广告",
      @"DISABLE_ALL_ADS_SUBTITLE" : @"移除应用中的广告和推广内容。",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"允许保存受保护内容",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"绕过限制，保存受保护的内容。",
      @"ANTI_REVOKE_TITLE" : @"防撤回消息",
      @"ANTI_REVOKE_SUBTITLE" : @"即使发送者删除了消息，也将其保留在聊天中。",
      @"ANTI_SCREENSHOT_TITLE" : @"隐藏截屏通知",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"在私密聊天和受保护频道中截图时不发送通知。",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"自由查看消失的媒体",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"打开一次性消失的照片/视频而不触发自毁计时器。",
      @"ANTI_AUTO_DELETE_TITLE" : @"保存自动删除消息",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"防止在启用自动删除（1天、7天等）的聊天中消息被删除。",
      @"FIX_FILE_PICKER_TITLE" : @"修复文件选择器",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"修复在侧载版本中无法从文件应用选择文件的问题",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"清除文件选择器缓存",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"由于文件选择器会将文件复制到临时目录，需要手动清除",
      @"CACHE_CLEAR_WARNING_TITLE" : @"确认",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"你确定吗？",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"启用虚拟位置",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" : @"允许伪装设备的 GPS 位置",
      @"SELECT_FAKE_LOCATION_TITLE" : @"选择位置",
      @"APPLY" : @"应用",
      @"APPLY_CHANGES" : @"您确定要应用这些更改吗？",
      @"OK" : @"确定",
      @"CANCEL" : @"取消",
      @"AUTHOR_MESSAGE" :
          @"Lead 是一个独立的 Telegram 插件，与 Telegram FZ-LLC 无关，也未获其认可；Telegram 的名称和标志归其所有者所有。\n\n插件只在你的设备上运行，不会向开发者发送任何内容。使用它即表示你自行负责遵守 Telegram 的规则，并承担账号可能面临的后果。\n\n发现问题或有想法？请联系 @Leadgramm。",
    };
  }
  if ([code isEqualToString:@"ru"]) {
    return @{
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Скрывать индикатор при загрузке видеосообщения.",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Показывать чаты, скрытые App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Открывает каналы и посты, скрытые только на iPhone по правилам App Store. После включения перезапусти приложение.",
      @"GHOST_MODE_SECTION_HEADER" : @"Режим призрака",
      @"READ_RECEIPT_SECTION_HEADER" : @"Отчёты о прочтении",
      @"MISC_SECTION_HEADER" : @"Приватность и функции",
      @"FILE_FIXER_SECTION_HEADER" : @"Исправление выбора файлов",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Фейковая геолокация",
      @"LANGUAGE_SECTION_HEADER" : @"Язык",
      @"CREDITS_SECTION_HEADER" : @"Благодарности",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Скрыть онлайн-статус",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Не показывать другим, что вы в сети.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Скрыть статус набора",
      @"DISABLE_TYPING_STATUS_SUBTITLE" :
          @"Не показывать, что вы печатаете сообщение.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"Скрыть статус записи видео",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Не показывать, что вы записываете видео.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"Скрыть статус загрузки видео",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Скрывать при загрузке видео",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Скрыть запись голосового сообщения",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Не показывать, что вы записываете голосовое сообщение.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Скрыть загрузку голосового сообщения",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Не показывать, что вы загружаете голосовое сообщение.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"Скрыть статус загрузки фото",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Скрывать при загрузке фото",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"Скрыть статус загрузки файла",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Не показывать, что вы загружаете файл.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"Скрыть выбор локации",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Не показывать, что вы выбираете местоположение.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Скрыть выбор контакта",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"Не показывать, что вы выбираете контакт.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Скрыть игру",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Не показывать, что вы играете в игру.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Скрыть запись круглого видео",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Не показывать, что вы записываете круглое видео.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Скрыть загрузку круглого видео",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Скрыть голос в групповом звонке",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Не показывать, что вы говорите в групповом звонке.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" : @"Скрыть выбор стикера",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Не показывать, что вы выбираете стикер.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Скрыть взаимодействие с эмодзи",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Не показывать, что вы взаимодействуете с эмодзи.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" : @"Скрыть реакцию эмодзи",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Не показывать, что вы реагируете на сообщение эмодзи.",
      @"READ_RECEIPTS" : @"Отчёты о прочтении",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" :
          @"Отключить отчёты о прочтении сообщений",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Не сообщать, что вы прочитали сообщение.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" :
          @"Отключить отчёты о прочтении историй",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Не сообщать, что вы просмотрели историю.",
      @"MISC" : @"Разное",
      @"DISABLE_ALL_ADS_TITLE" : @"Отключить всю рекламу",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Убирает спонсорские сообщения и рекламный контент из приложения.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"Сохранение медиа из закрытых чатов",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Обходит запрет пересылки — сохраняй и пересылай медиа из "
          @"защищённых каналов и чатов.",
      @"ANTI_REVOKE_TITLE" : @"Сохранять удалённые сообщения",
      @"ANTI_REVOKE_SUBTITLE" : @"Сообщения остаются у вас в чате даже после "
                                @"того, как отправитель их удалил.",
      @"ANTI_EDIT_TITLE" : @"История редактирований",
      @"ANTI_EDIT_SUBTITLE" : @"Показывает новый текст после правки, но "
                              @"сохраняет прошлые версии. Нажмите на "
                              @"карандаш у сообщения, чтобы открыть историю.",
      @"ANTI_SCREENSHOT_TITLE" : @"Скриншоты без уведомлений",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Делайте скриншоты в секретных чатах и защищённых каналах — без "
          @"уведомления собеседника.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Просмотр исчезающих медиафайлов",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Открывайте одноразовые и исчезающие фото/видео без запуска таймера "
          @"самоуничтожения. Медиафайл остаётся доступным локально.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Сохранять авто-удаляемые сообщения",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Предотвращает удаление сообщений в чатах с авто-удалением (1 день, "
          @"7 дней и т.д.). Сообщения остаются видимыми даже после истечения "
          @"таймера.",
      @"FIX_FILE_PICKER_TITLE" : @"Исправить выбор файлов",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Исправляет ошибку, из-за которой невозможно выбрать файлы из "
          @"приложения 'Файлы' на установленных вручную версиях",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Очистить кэш выбора файлов",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Поскольку файлы копируются в временную папку, кэш нужно очищать "
          @"вручную",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Подтвердить",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"Вы уверены?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Включить фейковую геолокацию",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Позволяет подделывать GPS-локацию устройства",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Выбрать местоположение",
      @"APPLY" : @"Применить",
      @"APPLY_CHANGES" : @"Вы уверены, что хотите применить эти изменения?",
      @"OK" : @"Ок",
      @"CANCEL" : @"Отмена",
      @"DISCLAIMER" : @"Отказ от ответственности",
      @"AUTHOR_MESSAGE" :
          @"Lead — независимый твик для Telegram. Он не связан с Telegram FZ-LLC и не одобрен ею; название и логотип Telegram принадлежат их владельцам.\n\nТвик работает только на вашем устройстве и ничего не передаёт разработчику. Пользуясь им, вы сами отвечаете за соблюдение правил Telegram и возможные последствия для аккаунта.\n\nНашли баг или есть идея — пишите в @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"fr"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"Historique des modifications",
      @"ANTI_EDIT_SUBTITLE" : @"Garde visible le dernier texte modifié et enregistre les versions précédentes.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Masque l’indicateur lors de l’envoi d’une vidéo ronde.",
      @"DISCLAIMER" : @"Avertissement",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Afficher les chats bloqués par l'App Store",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Ouvre les canaux et publications masqués uniquement sur iPhone par les règles de l'App Store. Redémarrez l'app après l'activation.",
      @"GHOST_MODE_SECTION_HEADER" : @"Mode Fantôme",
      @"READ_RECEIPT_SECTION_HEADER" : @"Accusés de Lecture",
      @"MISC_SECTION_HEADER" : @"Divers",
      @"FILE_FIXER_SECTION_HEADER" : @"Correcteur de Sélecteur de Fichiers",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Fausse Localisation",
      @"LANGUAGE_SECTION_HEADER" : @"Langue",
      @"CREDITS_SECTION_HEADER" : @"Crédits",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Désactiver le statut en ligne",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en ligne.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Désactiver le statut de saisie",
      @"DISABLE_TYPING_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train d'écrire.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" :
          @"Désactiver le statut d'enregistrement vidéo",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train d'enregistrer une vidéo.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" :
          @"Désactiver le statut de téléchargement de vidéo",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Masquer lors du téléchargement d'une vidéo",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Désactiver l'enregistrement de messages vocaux",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train d'enregistrer un message "
          @"vocal.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Désactiver le statut de téléchargement de message vocal",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de télécharger un message "
          @"vocal.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" :
          @"Désactiver le statut de téléchargement de photo",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Masquer lors du téléchargement d'une photo",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" :
          @"Désactiver le statut de téléchargement de fichier",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de télécharger un fichier.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Désactiver le choix du lieu",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de choisir un lieu.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Désactiver le choix du contact",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de choisir un contact.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Désactiver le statut de jeu",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de jouer.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Désactiver l'enregistrement de vidéo ronde",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train d'enregistrer une vidéo "
          @"ronde.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Désactiver le statut de téléchargement de vidéo ronde",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Désactiver le statut de parole dans les appels de groupe",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous parlez dans un appel de groupe.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Désactiver le choix de stickers",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous êtes en train de choisir un sticker.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Désactiver l'interaction avec les émojis",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous interagissez avec un émoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Désactiver la reconnaissance des émojis",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Ne pas afficher que vous avez reconnu un émoji.",
      @"READ_RECEIPTS" : @"Accusés de réception",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" :
          @"Désactiver les accusés de réception de message",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Ne pas afficher que vous avez lu le message.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" :
          @"Désactiver les accusés de réception des stories",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Ne pas afficher que vous avez vu la story.",
      @"MISC" : @"Divers",
      @"DISABLE_ALL_ADS_TITLE" : @"Désactiver toutes les publicités",
      @"DISABLE_ALL_ADS_SUBTITLE" : @"Supprimer les publicités et le contenu "
                                    @"sponsorisé de l'application.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"Activer l'enregistrement de contenu protégé",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Contournement des restrictions pour enregistrer le contenu "
          @"protégé.",
      @"ANTI_REVOKE_TITLE" : @"Anti-Révocation",
      @"ANTI_REVOKE_SUBTITLE" : @"Conserve les messages dans le chat même "
                                @"après leur suppression par l'expéditeur.",
      @"ANTI_SCREENSHOT_TITLE" : @"Masquer la notif. capture",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"Empêche l'envoi de notification lors de captures dans les chats "
          @"secrets et chaînes protégées.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Voir les médias éphémères librement",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Ouvrir les photos/vidéos éphémères sans déclencher le minuteur "
          @"d'autodestruction.",
      @"ANTI_AUTO_DELETE_TITLE" :
          @"Sauvegarder les messages à suppression automatique",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"Empêche la suppression des messages dans les chats avec "
          @"suppression automatique (1 jour, 7 jours, etc.).",
      @"FIX_FILE_PICKER_TITLE" : @"Corriger le Sélecteur de Fichiers",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"Corrige le problème empêchant la sélection de fichiers depuis "
          @"l’app Fichiers sur les versions installées manuellement",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" :
          @"Vider le Cache du Sélecteur de Fichiers",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Comme le sélecteur copie les fichiers dans un dossier temporaire, "
          @"il faut le vider manuellement",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Confirmer",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"Êtes-vous sûr ?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Activer la Fausse Localisation",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Permet de simuler la localisation GPS de votre appareil",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Sélectionner une Localisation",
      @"APPLY" : @"Appliquer",
      @"APPLY_CHANGES" :
          @"Êtes-vous sûr de vouloir appliquer ces changements ?",
      @"OK" : @"OK",
      @"CANCEL" : @"Annuler",
      @"AUTHOR_MESSAGE" :
          @"Lead est un tweak indépendant pour Telegram. Il n’est ni affilié à Telegram FZ-LLC ni approuvé par elle ; le nom et le logo de Telegram appartiennent à leurs propriétaires.\n\nLe tweak fonctionne uniquement sur votre appareil et n’envoie rien au développeur. En l’utilisant, vous êtes responsable du respect des règles de Telegram et des conséquences éventuelles pour votre compte.\n\nUn bug ou une idée ? Écrivez à @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"vn"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"Lịch sử chỉnh sửa",
      @"ANTI_EDIT_SUBTITLE" : @"Giữ văn bản đã sửa mới nhất và lưu các phiên bản trước.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"Ẩn chỉ báo khi tải lên tin nhắn video tròn.",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"Hiện trò chuyện bị App Store chặn",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"Mở các kênh và bài đăng chỉ bị ẩn trên iPhone theo quy định của App Store. Khởi động lại ứng dụng sau khi bật.",
      @"GHOST_MODE_SECTION_HEADER" : @"Chế độ ma",
      @"READ_RECEIPT_SECTION_HEADER" : @"Trạng thái đã đọc",
      @"MISC_SECTION_HEADER" : @"Khác",
      @"FILE_FIXER_SECTION_HEADER" : @"Sửa lỗi chọn tệp",
      @"FAKE_LOCATION_SECTION_HEADER" : @"Vị trí giả",
      @"LANGUAGE_SECTION_HEADER" : @"Ngôn ngữ",
      @"CREDITS_SECTION_HEADER" : @"Ghi công",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"Tắt trạng thái online",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" :
          @"Ngăn người khác thấy bạn đang online.",
      @"DISABLE_TYPING_STATUS_TITLE" : @"Tắt trạng thái đang nhập",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"Ẩn khi bạn đang soạn tin nhắn.",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" :
          @"Tắt trạng thái đang quay video",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang quay video.",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" :
          @"Tắt trạng thái đang tải lên video",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang tải video lên",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" :
          @"Tắt trạng thái đang ghi âm",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang ghi âm tin nhắn.",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" :
          @"Tắt trạng thái đang tải lên tin nhắn thoại",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang tải tin nhắn thoại lên.",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" :
          @"Tắt trạng thái đang tải ảnh lên",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang tải ảnh lên",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" :
          @"Tắt trạng thái đang tải tệp lên",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang tải tệp lên.",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" :
          @"Tắt trạng thái đang chọn vị trí",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang chọn vị trí.",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"Tắt trạng thái đang chọn liên hệ",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" : @"Ẩn khi bạn đang chọn liên hệ.",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"Tắt trạng thái đang chơi game",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang chơi trò chơi.",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" :
          @"Tắt trạng thái đang quay video tròn",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang quay video tròn.",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" :
          @"Tắt trạng thái đang tải video tròn lên",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" :
          @"Tắt trạng thái đang nói trong cuộc gọi nhóm",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang nói trong cuộc gọi nhóm.",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" :
          @"Tắt trạng thái đang chọn nhãn dán",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" :
          @"Ẩn khi bạn đang chọn nhãn dán.",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" :
          @"Tắt trạng thái tương tác emoji",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"Ẩn khi bạn tương tác bằng emoji.",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" :
          @"Tắt trạng thái phản ứng emoji",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"Ẩn khi bạn dùng emoji phản ứng tin nhắn.",
      @"READ_RECEIPTS" : @"Trạng thái đã đọc",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"Tắt trạng thái đã đọc tin nhắn",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"Ngăn người khác thấy bạn đã đọc tin nhắn của họ.",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"Tắt trạng thái đã xem story",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"Ngăn người khác thấy bạn đã xem story của họ.",
      @"MISC" : @"Khác",
      @"DISABLE_ALL_ADS_TITLE" : @"Chặn tất cả quảng cáo",
      @"DISABLE_ALL_ADS_SUBTITLE" :
          @"Loại bỏ nội dung quảng cáo khỏi ứng dụng.",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" :
          @"Cho phép lưu nội dung được bảo vệ",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" :
          @"Cho phép lưu và chụp ảnh màn hình nội dung được bảo vệ.",
      @"ANTI_REVOKE_TITLE" : @"Chống thu hồi tin nhắn",
      @"ANTI_REVOKE_SUBTITLE" :
          @"Giữ tin nhắn trong cuộc trò chuyện kể cả khi người gửi đã xóa.",
      @"ANTI_SCREENSHOT_TITLE" : @"Ẩn thông báo chụp màn hình",
      @"ANTI_SCREENSHOT_SUBTITLE" : @"Không gửi thông báo chụp màn hình trong "
                                    @"đoạn chat bí mật và kênh được bảo vệ.",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"Xem media biến mất tự do",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"Mở ảnh/video biến mất mà không kích hoạt bộ đếm tự hủy.",
      @"ANTI_AUTO_DELETE_TITLE" : @"Lưu tin nhắn tự xóa",
      @"ANTI_AUTO_DELETE_SUBTITLE" : @"Ngăn tin nhắn bị xóa trong đoạn chat có "
                                     @"tự xóa (1 ngày, 7 ngày, v.v.).",
      @"FIX_FILE_PICKER_TITLE" : @"Sửa lỗi chọn tệp",
      @"FIX_FILE_PICKER_SUBTITLE" : @"Khắc phục lỗi không thể chọn tệp từ ứng "
                                    @"dụng Files trên bản sideload",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"Xóa bộ nhớ đệm chọn tệp",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"Vì File Picker sao chép tệp vào thư mục tạm, cần xóa thủ công",
      @"CACHE_CLEAR_WARNING_TITLE" : @"Xác nhận",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"Bạn có chắc chắn?",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"Bật giả mạo vị trí",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" :
          @"Cho phép giả mạo vị trí GPS của thiết bị",
      @"SELECT_FAKE_LOCATION_TITLE" : @"Chọn vị trí",
      @"APPLY" : @"Áp dụng",
      @"APPLY_CHANGES" : @"Bạn có chắc muốn áp dụng các thay đổi này?",
      @"OK" : @"Đồng ý",
      @"CANCEL" : @"Hủy",
      @"DISCLAIMER" : @"Tuyên bố miễn trừ",
      @"AUTHOR_MESSAGE" :
          @"Lead là một tweak độc lập cho Telegram. Nó không liên kết và không được Telegram FZ-LLC chứng thực; tên và logo Telegram thuộc về chủ sở hữu của chúng.\n\nTweak chỉ hoạt động trên thiết bị của bạn và không gửi gì cho nhà phát triển. Khi sử dụng, bạn tự chịu trách nhiệm tuân thủ quy định của Telegram và mọi hậu quả có thể xảy ra với tài khoản.\n\nGặp lỗi hoặc có ý tưởng? Hãy nhắn cho @Leadgramm.",
    };
  }
  if ([code isEqualToString:@"tw"]) {
    return @{
      @"ANTI_EDIT_TITLE" : @"編輯紀錄",
      @"ANTI_EDIT_SUBTITLE" : @"保留最新編輯的文字並儲存先前的版本。",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_SUBTITLE" : @"上傳圓形影片訊息時隱藏提示。",
      @"SHOW_IOS_RESTRICTED_TITLE" : @"顯示被 App Store 封鎖的聊天",
      @"SHOW_IOS_RESTRICTED_SUBTITLE" : @"開啟僅因 App Store 規則在 iPhone 上被隱藏的頻道和貼文。開啟後請重新啟動 App。",
      @"GHOST_MODE_SECTION_HEADER" : @"隱身模式",
      @"READ_RECEIPT_SECTION_HEADER" : @"已讀通知",
      @"MISC_SECTION_HEADER" : @"其它",
      @"FILE_FIXER_SECTION_HEADER" : @"檔案選擇器修復",
      @"FAKE_LOCATION_SECTION_HEADER" : @"虛擬定位",
      @"LANGUAGE_SECTION_HEADER" : @"語言",
      @"CREDITS_SECTION_HEADER" : @"鳴謝",
      @"DISABLE_ONLINE_STATUS_TITLE" : @"停用在線狀態",
      @"DISABLE_ONLINE_STATUS_SUBTITLE" : @"防止他人看到你正在線上",
      @"DISABLE_TYPING_STATUS_TITLE" : @"停用輸入狀態",
      @"DISABLE_TYPING_STATUS_SUBTITLE" : @"隱藏你正在輸入訊息的狀態",
      @"DISABLE_RECORDING_VIDEO_STATUS_TITLE" : @"停用錄影狀態",
      @"DISABLE_RECORDING_VIDEO_STATUS_SUBTITLE" : @"隱藏你正在錄製影片的狀態",
      @"DISABLE_UPLOADING_VIDEO_STATUS_TITLE" : @"停用上傳影片狀態",
      @"DISABLE_UPLOADING_VIDEO_STATUS_SUBTITLE" : @"隱藏你正在上傳影片的狀態",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_TITLE" : @"停用語音訊息錄製狀態",
      @"DISABLE_VC_MESSAGE_RECORDING_STATUS_SUBTITLE" :
          @"隱藏你正在錄製語音訊息的狀態",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_TITLE" : @"停用語音訊息上傳狀態",
      @"DISABLE_VC_MESSAGE_UPLOADING_STATUS_SUBTITLE" :
          @"隱藏你正在上傳語音訊息的狀態",
      @"DISABLE_UPLOADING_PHOTO_STATUS_TITLE" : @"停用上傳照片狀態",
      @"DISABLE_UPLOADING_PHOTO_STATUS_SUBTITLE" : @"隱藏你正在上傳照片的狀態",
      @"DISABLE_UPLOADING_FILE_STATUS_TITLE" : @"停用上傳檔案狀態",
      @"DISABLE_UPLOADING_FILE_STATUS_SUBTITLE" : @"隱藏你正在上傳檔案的狀態",
      @"DISABLE_CHOOSING_LOCATION_STATUS_TITLE" : @"停用選擇位置狀態",
      @"DISABLE_CHOOSING_LOCATION_STATUS_SUBTITLE" :
          @"隱藏你正在選擇位置的狀態",
      @"DISABLE_CHOOSING_CONTACT_TITLE" : @"停用選擇聯絡人",
      @"DISABLE_CHOOSING_CONTACT_SUBTITLE" : @"隱藏你正在選擇聯絡人的狀態",
      @"DISABLE_PLAYING_GAME_STATUS_TITLE" : @"停用遊戲狀態",
      @"DISABLE_PLAYING_GAME_STATUS_SUBTITLE" : @"隱藏你正在玩遊戲的狀態",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_TITLE" : @"停用錄製圓形影片狀態",
      @"DISABLE_RECORDING_ROUND_VIDEO_STATUS_SUBTITLE" :
          @"隱藏你正在錄製圓形影片的狀態",
      @"DISABLE_UPLOADING_ROUND_VIDEO_STATUS_TITLE" : @"停用上傳圓形影片狀態",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_TITLE" : @"停用群組通話說話狀態",
      @"DISABLE_SPEAKING_IN_GROUP_CALL_STATUS_SUBTITLE" :
          @"隱藏你正在群組通話中說話的狀態",
      @"DISABLE_CHOOSING_STICKER_STATUS_TITLE" : @"停用選擇貼圖狀態",
      @"DISABLE_CHOOSING_STICKER_STATUS_SUBTITLE" : @"隱藏你正在挑選貼圖的狀態",
      @"DISABLE_EMOJI_INTERACTION_STATUS_TITLE" : @"停用表情符號互動狀態",
      @"DISABLE_EMOJI_INTERACTION_STATUS_SUBTITLE" :
          @"隱藏你與表情符號互動的狀態",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_TITLE" : @"停用表情符號回應狀態",
      @"DISABLE_EMOJI_ACKNOWLEDGEMENT_STATUS_SUBTITLE" :
          @"隱藏你使用表情符號回應訊息的狀態",
      @"READ_RECEIPTS" : @"已讀通知",
      @"DISABLE_MESSAGE_READ_RECEIPT_TITLE" : @"停用訊息已讀通知",
      @"DISABLE_MESSAGE_READ_RECEIPT_SUBTITLE" :
          @"防止他人看到你已閱讀他們的訊息",
      @"DISABLE_STORY_READ_RECEIPT_TITLE" : @"停用限時動態已讀通知",
      @"DISABLE_STORY_READ_RECEIPT_SUBTITLE" :
          @"防止他人看到你已查看他們的動態",
      @"MISC" : @"其它",
      @"DISABLE_ALL_ADS_TITLE" : @"停用所有廣告",
      @"DISABLE_ALL_ADS_SUBTITLE" : @"移除應用程式中的廣告及促銷內容",
      @"ENABLE_SAVING_PROTECTED_CONTENT_TITLE" : @"允許儲存受保護內容",
      @"ENABLE_SAVING_PROTECTED_CONTENT_SUBTITLE" : @"繞過儲存受保護內容的限制",
      @"ANTI_REVOKE_TITLE" : @"防撤回訊息",
      @"ANTI_REVOKE_SUBTITLE" : @"即使發送者刪除訊息，也保留在聊天中。",
      @"ANTI_SCREENSHOT_TITLE" : @"隱藏截圖通知",
      @"ANTI_SCREENSHOT_SUBTITLE" :
          @"在私密聊天和受保護頻道中截圖時不發送通知。",
      @"ANTI_SELF_DESTRUCT_TITLE" : @"自由查看消失的媒體",
      @"ANTI_SELF_DESTRUCT_SUBTITLE" :
          @"打開一次性消失的照片/影片而不觸發自毀計時器。",
      @"ANTI_AUTO_DELETE_TITLE" : @"儲存自動刪除訊息",
      @"ANTI_AUTO_DELETE_SUBTITLE" :
          @"防止在啟用自動刪除（1天、7天等）的聊天中訊息被刪除。",
      @"FIX_FILE_PICKER_TITLE" : @"修復檔案選擇器",
      @"FIX_FILE_PICKER_SUBTITLE" :
          @"修復側載版本無法從檔案應用程式選擇檔案的問題",
      @"CLEAR_FILE_PICKER_CACHE_TITLE" : @"清除檔案選擇器快取",
      @"CLEAR_FILE_PICKER_CACHE_SUBTITLE" :
          @"由於檔案選擇器會將檔案複製到臨時目錄，需手動清除快取",
      @"CACHE_CLEAR_WARNING_TITLE" : @"確認",
      @"CACHE_CLEAR_WARNING_MESSAGE" : @"你確定嗎？",
      @"ENABLE_FAKE_LOCATION_TITLE" : @"啟用虛擬定位",
      @"ENABLE_FAKE_LOCATION_SUBTITLE" : @"允許你偽裝設備的GPS位置",
      @"SELECT_FAKE_LOCATION_TITLE" : @"選擇位置",
      @"APPLY" : @"套用",
      @"APPLY_CHANGES" : @"你確定要套用這些變更嗎？",
      @"OK" : @"確定",
      @"CANCEL" : @"取消",
      @"DISCLAIMER" : @"免責聲明",
      @"AUTHOR_MESSAGE" :
          @"Lead 是獨立的 Telegram 插件，與 Telegram FZ-LLC 無關，也未獲其認可；Telegram 的名稱與標誌屬於其所有者。\n\n插件只在你的裝置上運作，不會傳送任何內容給開發者。使用它即表示你自行負責遵守 Telegram 的規則，並承擔帳號可能面臨的後果。\n\n發現問題或有想法？請到 @Leadgramm 告訴我們。",
    };
  }
  return nil;
}
