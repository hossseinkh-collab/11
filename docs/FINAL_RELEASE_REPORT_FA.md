# گزارش تحویل نسخه Live Dubbing v0.55.97

## موارد ادغام‌شده
- همه اجزای سورس بازیابی‌شده تا v0.55.96 شامل کاتالوگ IPTV، لایه‌های capture/ASR/translation/TTS، PCM mixer/FIFO، UI، تست‌ها، اسکریپت‌های Windows و CI حفظ شده‌اند.
- نگاشت معکوس ساعت capture از monotonic به source PTS به SourceTimeline و snapshotهای immutable اضافه شده است.
- MediaSession نگاشت ساعت capture را به PCM coordinator و sink متصل می‌کند.
- زمان‌بندی مطلق قطعه دوبله با API نشست‌محور `play_for_session_at` به pipeline وصل شده است.
- توکن نشست از enqueue صدای قدیمی پس از reset/reconnect جلوگیری می‌کند.
- قبل از اولین مشاهده و کالیبره‌شدن ساعت capture، fallback به PTS خود قطعه فعال است.
- تست‌های رگرسیون برای inverse mapping، snapshot، mapper forwarding، fallback و stale-session rejection اضافه شده‌اند.
- شماره نسخه در VERSION، README، CHANGELOG، Inno Setup و دو workflow CI همگام شده است.

## آزمون‌های اجراشده در استخراج تمیز آرشیو نهایی
- pytest: 484 passed, 3 skipped, 147 subtests passed.
- unittest discovery: 460 tests, 3 skipped.
- compileall: passed.
- ZIP integrity (testzip): passed.
- SHA-256 سورس باندل و sidecar: برابر.

## محدودیت‌ها
- نگاشت capture بر اساس زمان رسیدن callback است، نه timestamp واقعی ارائه صدا در DAC.
- همگام‌سازی frame-accurate یا lip-sync واقعی با ویدئو هنوز اثبات نشده است.
- drift monitor فعلی تشخیصی است؛ اصلاح خودکار نرخ پخش/time-stretch حلقه‌بسته تکمیل نشده است.
- اجرای واقعی PySide6/Qt و دستگاه صوتی، build و نصب‌کننده Windows، IPTV زنده، و اجرای واقعی Whisper/Piper/Gemini در این محیط انجام نشده است.
- تا اجرای موفق Windows CI و آزمون end-to-end روی دستگاه واقعی، این نسخه را باید بسته سورس نهاییِ قابل‌آزمون دانست، نه installer تأییدشده برای انتشار عمومی.
