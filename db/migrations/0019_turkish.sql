-- Turk tili. Buyurtma tili ro'yxatiga 'tr' qo'shiladi: SQLite'da CHECK shartini o'zgartirib bo'lmaydi,
-- shuning uchun `lang` ustuni yangi shart bilan qayta yaratiladi (qiymatlar saqlanadi).
ALTER TABLE orders ADD COLUMN lang_next TEXT NOT NULL DEFAULT 'uz' CHECK (lang_next IN ('uz', 'ru', 'en', 'tr'));
UPDATE orders SET lang_next = lang;
ALTER TABLE orders DROP COLUMN lang;
ALTER TABLE orders RENAME COLUMN lang_next TO lang;

-- Kontent tarjimalari (tr): faqat `i18n` kalitlari yoziladi, o'zbekcha matn o'zgarmaydi.
-- scripts/build-i18n-migration.mjs yasagan: manba — jonli D1, tarjimalar — db/translations/.

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Web sitesi geliştirme","short":"Tek sayfalık site, kurumsal site veya internet mağazası — telefonda ve bilgisayarda aynı rahatlıkta.","description":"Şirketiniz, hizmetleriniz veya ürünleriniz için web sitesi geliştiriyoruz. Sayfaları, tasarımı ve gerekli özellikleri sizinle kararlaştırıp siteyi yayına alıyoruz.","features":["Sayfa yapısı ve metin planı","Şablonsuz, markanıza uygun tasarım","Telefona, tablete ve bilgisayara uyumlu görünüm","Talep formu — bildirim anında Telegram’a gelir","Telefon, Telegram ve harita düğmeleri","Sitenin hızlı yüklenmesi için çalışırız","Temel SEO: başlık ve açıklamalar, sitemap, Google Search Console ve Yandex Webmaster","Google Analytics ve Yandex Metrica","Alan adı, hosting ve SSL (https) bağlantısı","Yayına almadan önce farklı telefon ve tarayıcılarda test"],"$h":{"name":"hikg5z","short":"zd0cdu","description":"18y3yr5","features":"n66jwq"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Tek sayfalık site","features":["Tek sayfa: teklif, avantajlar, soru-cevap ve iletişim","Reklamdan gelen müşteriler için uyarlanmış"],"fit":"Tek bir hizmeti veya ürünü tanıtmak istiyorum","$h":{"name":"13q266k","features":"hg6m6l","fit":"187b7v3"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Kurumsal site","features":["5 sayfaya kadar: ana sayfa, hizmetler, hakkımızda, işler, iletişim","Yönetim paneli: metin, görsel ve fiyatları kendiniz değiştirirsiniz","İki dil: Özbekçe ve Rusça"],"fit":"Şirketim hakkında birkaç sayfa lazım","$h":{"name":"uyqf0a","features":"3ewu2y","fit":"2ulhlf"}}'),
  '$.packages[2].i18n.tr', json('{"name":"İnternet mağazası","features":["Ürün kataloğu, filtre ve arama","Sepet ve sipariş verme","Payme ve Click ile ödeme","Ürünleri ve siparişleri yönetim panelinden yönetme","Yeni sipariş için Telegram’a bildirim","İki dil: Özbekçe ve Rusça"],"fit":"İnternette satış yapmak istiyorum","$h":{"name":"1ok7unq","features":"160zj23","fit":"r8ouuu"}}'),
  '$.examples[0].i18n.tr', json('{"name":"EVOS web sitesi","owner":"EVOS · Özbekistan","text":"Şubeler, menü, açık pozisyonlar ve sipariş telefonu tek yerde. Siteden uygulamaya ve Telegram kanalına geçilir.","image":"/media/public/ef4d4d69-ce89-4295-b58f-48b7fb5f3ab2.webp","imageMobile":"/media/public/096e8537-bc71-400a-9647-437cedceb2d9.webp","$h":{"name":"1qzzsyw","owner":"o2rm0p","text":"ffdu7c"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Texnomart internet mağazası","owner":"Texnomart · Özbekistan","text":"Ev elektroniği kataloğu, Uzcard, Humo, Payme ve Click ile ödeme, 12 aylık taksit ve mağaza listesi.","image":"/media/public/c4e805e5-5e2b-465a-a861-33cb82fefd7f.webp","imageMobile":"/media/public/737ff20c-f4b3-4bd4-9018-b4b0c839d117.webp","$h":{"name":"vpsnpf","owner":"100r4m8","text":"d9l4ly"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Click ürün sitesi","owner":"Click · Özbekistan","text":"Uygulamanın özellikleri, cashback ve transferler hakkında sayfa; işletmeler için ayrı bölüm ve API belgeleri.","image":"/media/public/37a37e8b-63db-42b6-9610-5782fd3a3a09.webp","imageMobile":"/media/public/a6c6bc9f-66a2-4861-8ed1-6c73276cdceb.webp","$h":{"name":"lbb0p4","owner":"1nm5ele","text":"khadpe"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Uzum kurumsal sitesi","owner":"Uzum · Özbekistan","text":"Market, Tezkor, Bank, Nasiya ve diğer hizmetleri tek sayfada toplayan ekosistem sitesi.","image":"/media/public/76214d53-9321-4944-947b-f97a373be2ee.webp","$h":{"name":"l2p77v","owner":"2ir9n5","text":"fa6n0n"}}'))
WHERE slug = 'veb-sayt'
  AND json_array_length(data, '$.packages') = 3
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Web sitesi ve uygulama tasarımı","short":"Yeni bir web sitesi veya uygulama için tasarım ve mevcut sitenin yeniden tasarımı.","description":"Web sitenizin veya uygulamanızın görünümünü ve kullanım düzenini tasarlıyoruz. Hazır taslağı kodlamadan önce görebilir, düğmelerine basarak deneyebilirsiniz.","features":["Kullanıcıların ve rakiplerin incelenmesi","Sayfa şeması ve kullanıcı akışı","Şablonsuz görsel tasarım","Tıklanarak denenebilen taslak","Telefon, tablet ve bilgisayar görünümleri","Renk, yazı tipi ve bileşen sistemi","Yazılımcıya hazır Figma tasarımları"],"$h":{"name":"8fk7pm","short":"nif636","description":"68bko9","features":"1pr5lb3"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Web sitesi ve uygulama tasarımı","features":["Yeni bir web sitesi veya uygulama için eksiksiz tasarım"],"fit":"Yeni proje için tasarım lazım","$h":{"name":"8fk7pm","features":"nfr4ci","fit":"1azvrj5"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Mevcut tasarımı yenileme","features":["Mevcut web sitesinin veya uygulamanın analizi","Kullanım kolaylığının iyileştirilmesi","Yeni, modern görünüm"],"fit":"Mevcut sitem eskidi","$h":{"name":"1gtguga","features":"8dqc48","fit":"116nurf"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Paynet uygulaması","owner":"Paynet · Özbekistan","text":"Ödeme uygulamasının yeniden tasarımı: yeni ana ekran, transfer ve ödeme akışları ile uygulama için tasarım sistemi. Tasarım: pinkman ajansı.","imageMobile":"/media/public/dc861d03-5e85-4506-8d9c-cac31dda16b1.webp","$h":{"name":"cl0hp3","owner":"1g01t8p","text":"1hnwo7i"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Hamkorbank web sitesi","owner":"Hamkorbank · Özbekistan","text":"Banka web sitesinin yeniden tasarımı: çevrimiçi başvuru formları, kredi hesaplayıcı ve mevduat filtresi. Tasarım: pinkman ajansı.","image":"/media/public/884e4e8d-519c-424f-9958-9a7165aae8e1.webp","imageMobile":"/media/public/10f6c5ec-22c8-4a82-9e05-24a104d72899.webp","$h":{"name":"1tm8s2x","owner":"1jfq95k","text":"1yqmadi"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Agrobank Mobile","owner":"Agrobank · Özbekistan","text":"Mobil bankacılık uygulaması tasarımı: ana ekranda bakiye ve transferler, sık yapılan ödemeler, harcama takvimi. Tasarım: Artemiy Lebedev stüdyosu.","imageMobile":"/media/public/a4ad2b28-b0e7-434b-abfc-1f93cf3f0374.webp","$h":{"name":"yl8w92","owner":"zn6bkx","text":"1eqsfvh"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Converse Bank uygulaması","owner":"Converse Bank · Ermenistan","text":"Mobil uygulamanın yeniden tasarımı ve tasarım sistemi: widget’lı ana ekran, açık ve koyu tema, üç dilde arayüz. Tasarım: Mish ajansı.","imageMobile":"/media/public/53718813-6bcd-43f6-ae43-c07116d69e45.webp","$h":{"name":"1v2fq25","owner":"1soh1q3","text":"gkx7vm"}}'))
WHERE slug = 'dizayn'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Telegram botu ve uygulamaları","short":"Sipariş alan bir bot veya Telegram içinde açılan tam kapsamlı uygulama (Mini App).","description":"Sipariş almak, müşterilere randevu vermek veya soruları yanıtlamak için bot geliştiriyoruz. Katalog ve sepet gerekiyorsa Telegram içinde açılan bir uygulama hazırlıyoruz.","features":["Bot senaryosu: menü, düğmeler ve adımlar","Özbekçe ve Rusça","Sipariş, başvuru veya randevu kaydı alma","Yeni sipariş hakkında size ve çalışanlara bildirim","Kullanıcılara toplu mesaj gönderme","Kullanıcı ve sipariş istatistikleri","Sunucuya kurulum ve kesintisiz çalışmasının izlenmesi"],"$h":{"name":"ze64mm","short":"18qo7h","description":"191bn5d","features":"39psqa"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Telegram botu","features":["Düğmeli menü ve katalog","Siparişler yönetici sohbetine veya Google Sheets’e düşer"],"fit":"Basit bot: menü, sipariş, bildirim","$h":{"name":"173h46j","features":"vvzf8t","fit":"14dp7ax"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Telegram içinde uygulama","features":["Telegram içinde açılan uygulama penceresi: katalog, sepet, profil","Ürünleri ve siparişleri yönetmek için yönetim paneli","Payme ve Click ile ödeme"],"fit":"Telegram içinde tam kapsamlı bir uygulama lazım","$h":{"name":"1v29gtx","features":"8mkf01","fit":"1uteiek"}}'),
  '$.examples[0].i18n.tr', json('{"name":"EVOS teslimat botu","owner":"EVOS · Özbekistan","text":"Telegram içinde menüden yemek seçilir, adres gönderilir ve sipariş verilir.","imageMobile":"/media/public/371fd4ad-8ab4-4fb8-a413-146acbd0e593.webp","$h":{"name":"xs06d6","owner":"o2rm0p","text":"ps13bq"}}'),
  '$.examples[1].i18n.tr', json('{"name":"KFC Uzbekistan botu","owner":"KFC · Özbekistan","text":"Resmî teslimat botu: menü, sepet ve sipariş — Telegram’dan çıkmadan.","imageMobile":"/media/public/943b77dc-9e34-4cc3-957c-79dbca972600.webp","$h":{"name":"15aki57","owner":"1cdnsio","text":"u673k7"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Oqtepa Lavash botu","owner":"Oqtepa Lavash · Özbekistan","text":"Markanın sipariş botu: yemek seçimi ve teslimat.","imageMobile":"/media/public/96b30570-4113-45bd-8982-12863515b273.webp","$h":{"name":"9ra1oq","owner":"1151vhr","text":"1spfqbw"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Oshme","owner":"Oshme · Özbekistan","text":"Restoran, kafe ve barlar için rehber bot: mekân bulma ve masa ayırtma.","imageMobile":"/media/public/26e20c92-1fc5-4859-9d21-175bb12eb705.webp","$h":{"name":"1jhb76n","owner":"xbxviq","text":"yh8qyb"}}'),
  '$.examples[4].i18n.tr', json('{"name":"Цветов.ру Mini App","owner":"Цветов.ру · Rusya","text":"Telegram içinde açılan çiçek mağazası: 212 şehirdeki 300’den fazla mağazadan buket seçilir ve kayıt olmadan sipariş verilir.","image":"/media/public/68c9139f-bad2-4f29-af07-064be6659051.webp","imageMobile":"/media/public/3c6aa2b5-5f8c-4502-908d-3a433f01fef1.webp","$h":{"name":"16gjtjv","owner":"1t5w9ta","text":"1mip8n8"}}'),
  '$.examples[5].i18n.tr', json('{"name":"Durger King","owner":"Telegram · örnek uygulama","text":"Telegram ekibinin örnek Mini App’i: yemek seçimi, sepet ve ödeme Telegram içinde.","imageMobile":"/media/public/4fb872be-4718-4fd1-9f37-a396c2b13f87.webp","$h":{"name":"4k6165","owner":"1azb6y4","text":"xi62n7"}}'))
WHERE slug = 'telegram-bot'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 6;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"İşletmeler için yazılım ve uygulamalar","short":"Tarayıcıda çalışan yazılım, CRM (müşteri ve sipariş yönetim sistemi) veya mobil uygulama.","description":"Müşterileri, siparişleri, görevleri ve raporları yönetmek için yazılım geliştiriyoruz. İşinize göre tarayıcıda çalışan bir yazılım veya mobil uygulama hazırlıyoruz.","features":["İş süreçlerinin incelenmesi ve sistem planı","Kodlamadan önce taslağı tıklayarak denersiniz","Kullanıcılar, roller ve yetkiler","Müşteri, sipariş ve görev veritabanı","Raporlar ve grafikler","Telegram üzerinden bildirimler","Excel’deki verilerin aktarılması","Her aşamada çalışan sürümün gösterilmesi","Düzenli yedekleme ve korumalı giriş","Sunucuya kurulum"],"$h":{"name":"1kv8x77","short":"e2x14s","description":"dcamfk","features":"11356s7"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Müşteri ve sipariş yönetim yazılımı","features":["Tarayıcıda çalışır — bilgisayarda ve telefonda","Satış aşamaları ve temsilci performans göstergeleri"],"fit":"Tarayıcıda çalışan bir sistem lazım","$h":{"name":"17jduxt","features":"1oahce6","fit":"no8bz5"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Mobil uygulama","features":["Android ve iOS için","Push bildirimleri","Sunucu ve yönetim paneli","Google Play ve App Store’da yayınlama"],"fit":"Telefona kurulan bir uygulama lazım","$h":{"name":"1flotub","features":"2drcje","fit":"1unct2s"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Click SuperApp","owner":"Click · Özbekistan","text":"Ödemeler, transferler, cüzdan ve cashback tek bir mobil uygulamada.","imageMobile":"/media/public/627b82a3-479d-43c3-a4ac-3bb74788e629.webp","$h":{"name":"1qlmw67","owner":"1nm5ele","text":"eh47m3"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Uzum Market","owner":"Uzum · Özbekistan","text":"Pazaryeri uygulaması: katalog, sepet, ödeme ve sipariş takibi.","imageMobile":"/media/public/ad751b0c-35f8-4f09-98ed-4d693cf56bfa.webp","$h":{"name":"m37frg","owner":"2ir9n5","text":"zbxzwv"}}'),
  '$.examples[2].i18n.tr', json('{"name":"EVOS uygulaması","owner":"EVOS · Özbekistan","text":"Yemek sipariş uygulaması: menü, adres, ödeme ve sipariş durumu.","imageMobile":"/media/public/e42fde88-5031-4c58-9bd9-e5a343a0d36c.webp","$h":{"name":"1y0fzdz","owner":"o2rm0p","text":"1kbbqig"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Uzum Nasiya","owner":"Uzum · Özbekistan","text":"Taksitli ödeme uygulaması: limiti görüntüleme, alışveriş ve Payme, Click, Uzum Bank ile ödeme.","imageMobile":"/media/public/1d2d09b2-2b19-46a6-8248-d32a3638ddb1.webp","$h":{"name":"1t4u163","owner":"2ir9n5","text":"4hsv9l"}}'),
  '$.examples[4].i18n.tr', json('{"name":"BILLZ","owner":"BILLZ · Özbekistan","text":"Mağazalar için yazılım: ürün, müşteri, satış, kasa ve finans tek yerde. 7 000’den fazla mağaza kullanıyor.","image":"/media/public/baa02f33-a327-4dc6-a117-2145de5dab70.webp","imageMobile":"/media/public/c3ccd7d4-8080-44eb-a4a6-fc8eb04d882f.webp","$h":{"name":"1xa1esy","owner":"1n5df7z","text":"193tvq0"}}'))
WHERE slug = 'ilova'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 5;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"AI asistanı geliştirme","short":"Soruları kendisi yanıtlayan, başvuru toplayan ve gerektiğinde çalışana aktaran asistan.","description":"Verdiğiniz bilgilere dayanarak müşterilerin sorularını yanıtlayan bir asistan geliştiriyoruz. Talepleri karşılar ve gerekli soruları çalışana iletir.","features":["Bilgi bankası: fiyatlarınız, hizmetleriniz, soru-cevaplarınız ve belgeleriniz","Özbekçe (Latin ve Kiril) ve Rusça yanıt","Müşterinin talebini ve iletişim bilgilerini kaydetme","Zor soruyu çalışana aktarma","Yeni başvuru için Telegram’a bildirim","Yanıtları yönetim panelinden düzenleme","Sohbet geçmişi ve istatistikler","İlk ay boyunca yanıtların ayarlanması","AI hizmeti (token) ücreti ayrıdır — aylık tüketimi önceden hesaplarız"],"$h":{"name":"qpfcdg","short":"zoth5j","description":"16ltfct","features":"19cn3ir"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Soruları yanıtlayan asistan","features":["Tek kanal: Telegram veya web sitesi","Başvuru toplama ve çalışana aktarma"],"fit":"Soruları kendisi yanıtlayan bir asistan lazım","$h":{"name":"oymdr5","features":"1uc78zq","fit":"1qs0kye"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Sipariş ve sistemlerle çalışan asistan","features":["Birden fazla kanal: Telegram, web sitesi, Instagram","Sipariş alma ve ödeme bağlantısı","CRM veya 1C ile bağlantı","Sesli mesajları anlama"],"fit":"Sipariş, ödeme ve CRM ile çalışan bir asistan lazım","$h":{"name":"1fxmnbe","features":"1y86ybw","fit":"1s0gq0m"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Lola — banka asistanı","owner":"TBC Bank · Özbekistan","text":"Uygulama içinde Özbekçe ve Rusça çalışan AI asistanı: soruları yanıtlar, gerekirse operatöre bağlar.","imageMobile":"/media/public/5ea76812-8747-4e50-b602-12ccb4350700.webp","$h":{"name":"6d79tl","owner":"1x69nez","text":"1i6act5"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Kaspi AI asistanı","owner":"Kaspi.kz · Kazakistan","text":"Şirketin verilerine göre müşteri yazışmalarının ve aramalarının büyük bölümünü kendisi yanıtlıyor; Kasper ise alışveriş sırasında tavsiye veriyor.","imageMobile":"/media/public/b1207631-47d3-44c2-ade4-e40dee08dff8.webp","$h":{"name":"5ocwzz","owner":"md3x9s","text":"1jy2d52"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Klarna AI asistanı","owner":"Klarna · İsveç","text":"35’ten fazla dilde çalışan destek botu: şirketin verilerine göre taleplerin büyük bölümünü operatör yardımı olmadan çözüyor.","image":"/media/public/b2dcbad6-8030-40e5-bddb-f02d49a43198.webp","imageMobile":"/media/public/75b1bf75-9eb0-4371-9ad5-e3f2af4b58b5.webp","$h":{"name":"hzeups","owner":"16c8jkt","text":"yvy77r"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Uzum Avto sohbet botları","owner":"Uzum · Özbekistan","text":"Telegram’daki ilk taleplerin çoğunu bot yanıtlıyor, kalanını operatöre yönlendiriyor.","imageMobile":"/media/public/db83f593-ae39-4e92-a94d-7a051b0ec7e1.webp","$h":{"name":"1bauq4y","owner":"2ir9n5","text":"5admgu"}}'))
WHERE slug = 'ai-yordamchi'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Ödeme ve diğer sistem entegrasyonları","short":"Web sitenizi, botunuzu veya uygulamanızı Payme, Click, CRM (müşteri ve sipariş yönetim sistemi), 1C ve SMS hizmetlerine bağlıyoruz.","description":"Web sitenize, botunuza veya uygulamanıza ödeme, SMS ve diğer hizmetleri bağlıyoruz. Sipariş ve ürün verilerini mevcut muhasebe sisteminizle eşleştiriyoruz.","features":["Ödeme: Payme, Click, Uzum, Uzcard ve Humo kartları","CRM: amoCRM, Bitrix24","Muhasebe ve depo: 1C, МойСклад, Billz","SMS: Eskiz, Playmobile","Telegram bildirimleri ve Google Sheets","Ödeme sisteminde merchant hesabı açmaya yardım","Önce test modunda kontrol, sonra canlı bağlantı","Ödeme ve sipariş durumu otomatik güncellenir"],"$h":{"name":"1rwhkni","short":"mhmaa2","description":"6rm8cm","features":"18qr0p4"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Ödeme sistemleri entegrasyonu","features":["Payme, Click, Uzum","Uzcard ve Humo kartları","Ödeme durumu siparişe otomatik işlenir"],"fit":"Sitemde veya botumda ödeme almak istiyorum","$h":{"name":"qdj19c","features":"fmul6l","fit":"35rve7"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Talepleri CRM’e bağlama","features":["amoCRM veya Bitrix24","Web sitesi, bot ve formlardan gelen başvurular"],"fit":"Başvurular CRM’e kendiliğinden düşsün","$h":{"name":"1bs8zay","features":"1rlywum","fit":"86ziki"}}'),
  '$.packages[2].i18n.tr', json('{"name":"SMS ve bildirimler","features":["Eskiz veya Playmobile","Doğrulama kodu ve sipariş durumu için SMS","Telegram bildirimleri"],"fit":"Müşterilere SMS göndermek istiyorum","$h":{"name":"1xow66l","features":"1efjmfa","fit":"yfu78i"}}'),
  '$.packages[3].i18n.tr', json('{"name":"Muhasebe ve depo sistemleri entegrasyonu","features":["1C, МойСклад veya Billz","Ürün, stok ve fiyat alışverişi"],"fit":"1C veya depomla bağlantı kurmam lazım","$h":{"name":"1tb768p","features":"4esj18","fit":"hw7zkw"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Telegram + Bitrix24","owner":"Uzum Avto · Özbekistan","text":"Telegram’daki sohbetler CRM’e (müşteri ilişkileri sistemi) bağlı: talepler otomatik olarak ilgili çalışana düşüyor.","image":"/media/public/7ac06ee7-ac28-463d-8138-f1dff8169a50.webp","$h":{"name":"wimk91","owner":"41d8hn","text":"1ba14t4"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Mağazada ödeme sistemleri","owner":"Texnomart · Özbekistan","text":"Sitede Uzcard, Humo, Payme ve Click ile ödeme ve taksitli ödeme bağlı.","image":"/media/public/850ec694-3232-4ddf-8009-d8540656124a.webp","imageMobile":"/media/public/8a371322-aea6-4781-b0a9-005efa6873e8.webp","$h":{"name":"ngvxa","owner":"100r4m8","text":"1rp6zz7"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Uygulamada ödeme sistemleri","owner":"Uzum Nasiya · Özbekistan","text":"Uygulamada Payme, Click, Uzum Bank ve Paynet ile ödeme yapılabiliyor.","imageMobile":"/media/public/1626bf79-ba6b-4e5a-8a58-07d5e4f34ba3.webp","$h":{"name":"ecny72","owner":"7xnm5q","text":"12lsen2"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Eskiz SMS","owner":"Eskiz · Özbekistan","text":"SMS hizmeti: web sitesi, bot veya CRM API’si üzerinden doğrulama kodları ve bildirimler gönderir.","image":"/media/public/8a7e7ea6-b61c-44b5-bd7f-3ccf245c186d.webp","imageMobile":"/media/public/b8adc58f-ae68-4404-8162-64c3b4b682c8.webp","$h":{"name":"1nttui0","owner":"15e2b5s","text":"12ppn5y"}}'),
  '$.examples[4].i18n.tr', json('{"name":"UzumSync — МойСклад ve Uzum Market","owner":"SellerMind · МойСклад uygulaması","text":"Stokları МойСклад’dan Uzum Market’e kendisi gönderir, FBS ve DBS siparişlerini her 5 dakikada bir МойСклад’a çeker.","image":"/media/public/969b8e29-97fe-46dd-aad0-8905f1aadd2d.webp","$h":{"name":"4latxg","owner":"16kb4px","text":"1vkh5ay"}}'))
WHERE slug = 'integratsiyalar'
  AND json_array_length(data, '$.packages') = 4
  AND json_array_length(data, '$.examples') = 5;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Google ve Yandex için site optimizasyonu","short":"Sitenizin Google ve Yandex’te üst sıralarda çıkması için denetim, optimizasyon ve aylık çalışma.","description":"Sitenizi arama motorları için denetler, teknik hatalarını düzeltir ve sayfa metinlerini uyarlarız. Yapılan işler ve aramadan gelen ziyaretler hakkında rapor veririz.","features":["Özbekçe ve Rusça anahtar kelimeler ve rakip analizi","Teknik denetim: hız, indeksleme, sitemap, robots.txt, mobil görünüm","Başlık, açıklama ve metinlerin optimizasyonu","Soru-cevap blokları ve yapılandırılmış veri (schema)","Google Search Console ve Yandex Webmaster","Google İşletme Profili, Yandex Business ve 2GIS","Rapor: neler yapıldı ve sonuç ne oldu"],"$h":{"name":"19uu5vl","short":"tdc49v","description":"d1m0yj","features":"1pd5o2y"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Site denetimi ve arama optimizasyonu","features":["Tek seferlik iş","Bulunan hataların düzeltilmesi","Yazılı rapor ve sonraki adımlar"],"fit":"Sitemin neden çıkmadığını öğrenmek istiyorum","$h":{"name":"1w33i8n","features":"10pdeg3","fit":"1uv4qqa"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Aylık arama optimizasyonu hizmeti","features":["Her ay metin ve teknik çalışmalar","Blog yazıları","Aylık rapor ve gelecek ayın planı"],"fit":"Sitem Google’da üst sıralarda çıksın","$h":{"name":"1qofvij","features":"1sc47oj","fit":"g1l1e8"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Çevrimiçi eczane","owner":"a5apteka.uz · Özbekistan","text":"Ajansın verilerine göre sitenin telefonda açılma hızı iyileşti ve aramadan gelen ziyaretler arttı.","image":"/media/public/19ec287c-2c43-4e5d-a881-c6c4a4cb1fdb.webp","$h":{"name":"851pjo","owner":"16eguyj","text":"ptj2oh"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Banka web sitesi","owner":"Ipak Yo‘li Bank · Özbekistan","text":"Ajansın verilerine göre banka sitesi aramada daha görünür hale geldi ve aramadan gelen ziyaretler arttı.","image":"/media/public/20465675-894d-4a9b-85bb-d25f4b50d8e8.webp","$h":{"name":"orp2nz","owner":"1gytdsi","text":"ospbn1"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Emlak sitesi","owner":"uysot.uz · Özbekistan","text":"Ajansın verilerine göre yeni sayfalar ve anlaşılır sayfa adresleri eklendi, aramadan gelen ziyaretler arttı.","image":"/media/public/9815f4a2-7bfe-4ae7-b2dc-defa7db79a03.webp","imageMobile":"/media/public/565ff5b7-dc88-4507-97ea-07885453be5d.webp","$h":{"name":"1fkx9y4","owner":"zmcfl","text":"10yxh5j"}}'),
  '$.examples[3].i18n.tr', json('{"name":"İş kıyafeti üreticisi","owner":"Üretici · Özbekistan","text":"Ajansın verilerine göre aramadan gelen ziyaretler arttı ve site temel sorgularda üst sıralara çıktı.","image":"/media/public/97e344c4-5fe5-4233-9871-ccd3d6c254e8.webp","$h":{"name":"w17fpv","owner":"10nu6d6","text":"16oic91"}}'))
WHERE slug = 'seo'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Web sitesi ve botlar için teknik bakım","short":"Sitenizin veya botunuzun her zaman çalışması, güvenli ve güncel olması için aylık hizmet.","description":"Sitenizin veya botunuzun çalışmasını izler, yedek alır ve arızaları gideririz. Kararlaştırılan hizmet kapsamında metin, görsel ve fiyatları da güncelleriz.","features":["Sitenin veya botun çalışmasının izlenmesi","Düzenli yedekleme","Güvenlik güncellemeleri ve koruma","Hataların düzeltilmesi","Metin, görsel ve fiyatların güncellenmesi","Alan adı, hosting ve SSL sürelerinin takibi","Hız kontrolü","Başkalarının yaptığı site ve botları da devralırız"],"$h":{"name":"401yen","short":"wvgfhq","description":"1wddnlg","features":"1gwfb2v"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Temel teknik bakım","features":["Çalışmanın izlenmesi, yedek alınması ve güvenliğin güncel tutulması","Küçük değişiklikler"],"fit":"Sitem durmasın","$h":{"name":"1vk86ct","features":"jbl5vb","fit":"d30dt2"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Genişletilmiş teknik bakım","features":["Çalışmanın izlenmesi, yedek alınması ve güvenliğin güncel tutulması","Yeni bölüm ve sayfa ekleme","Acil taleplere hızlı yanıt","Aylık rapor"],"fit":"Sitem sürekli güncel kalsın","$h":{"name":"12fsebw","features":"cdcyrm","fit":"67jpfa"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Buluta taşıma ve 7/24 destek","owner":"Uzum Nasiya · Özbekistan","text":"Bir ay içinde buluta taşındı; %99,98 çalışma garantisi, 7/24 destek, yedekleme ve DDoS koruması.","image":"/media/public/90b07e49-71b4-4d42-9fae-0ee13f1c0256.webp","$h":{"name":"3bgi9m","owner":"7xnm5q","text":"155usgw"}}'),
  '$.examples[1].i18n.tr', json('{"name":"TCloud hosting","owner":"Turon Telecom · Özbekistan","text":"Hosting, VPS ve .UZ alan adları; 7/24 teknik destekle.","image":"/media/public/6b32a2ab-73c7-4962-8087-8a43b310bda6.webp","$h":{"name":"1o4v69y","owner":"pgamsl","text":"15qvitt"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Uztelecom veri merkezleri","owner":"Uztelecom · Özbekistan","text":"Tier III veri merkezinde sunucu barındırma hizmeti (colocation).","image":"/media/public/d87240b7-951b-40e7-9ceb-4fce19a21665.webp","$h":{"name":"a6z2ee","owner":"stt4nu","text":"1mljfss"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Site çalışmasının izlenmesi (monitoring)","owner":"Listen Notes · ABD","text":"İzlemeyi Better Stack’e taşıyarak arızadan anında haberdar olmak ve maliyeti birkaç kat azaltmak.","image":"/media/public/ce377d99-3fd6-4211-99ce-84a77d30ea41.webp","imageMobile":"/media/public/7c61ea29-b094-44e9-b2e0-00f142351c79.webp","$h":{"name":"99421w","owner":"11lu8q3","text":"1y80cs1"}}'))
WHERE slug = 'texnik-yordam'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Web sitesi, bot ve uygulama denetimi","short":"Web sitenizi, botunuzu veya uygulamanızı denetler, hatalarını söyler ve düzeltme için teknik açıklama yazarız.","description":"Web sitenizi, Telegram botunuzu veya uygulamanızı müşteri gözüyle ve teknik açıdan denetleriz. Bulunan hataları anlaşılır bir dille anlatır, düzeltilmeleri için teknik açıklama yazar ve düzeltme fiyatını hesaplarız. Düzeltmeyi isterseniz bize, isterseniz başka bir yazılımcıya verirsiniz. Bize verirseniz denetim ücreti düzeltme fiyatından düşülür.","features":["Telefonda ve bilgisayarda denetim: ne çalışmıyor, ne kullanışsız","Formların, düğmelerin, sipariş ve ödeme sürecinin denenmesi","Hız ve yüklenme süresi","Güvenlik: SSL, eskimiş sürümler, açıkta kalan veriler","Metin, görsel ve bağlantılardaki hatalar","Her hata ekran görüntüsüyle, önem sırasına göre","Her yazılımcının anlayacağı teknik açıklama","Düzeltme fiyatı ve süresi"],"$h":{"name":"1eed2kg","short":"6s4m0f","description":"8ak451","features":"5zg8l"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Web sitesi","features":["Farklı telefon ve tarayıcılarda görünüm","Google ve Yandex için temel ayarlar: başlık, açıklama, sitemap"],"fit":"Sitemi denetletmek istiyorum","$h":{"name":"c7tuvw","features":"1cll4k9","fit":"tn292o"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Telegram botu","features":["Tüm menülerin, düğmelerin ve adımların denenmesi","Botun yanıt vermediği durumlar","Siparişlerin ve bildirimlerin doğru ulaşması"],"fit":"Botumu denetletmek istiyorum","$h":{"name":"173h46j","features":"1cblvzy","fit":"6q3rma"}}'),
  '$.packages[2].i18n.tr', json('{"name":"Uygulama","features":["Tarayıcı veya mobil uygulamanın temel iş süreçleri","Kullanıcılar, roller ve yetkiler","Veri yedeği ve korumalı giriş"],"fit":"Uygulamamı veya yazılımımı denetletmek istiyorum","$h":{"name":"1m04j1k","features":"whfnm2","fit":"13uqzut"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Boru fabrikası sitesinin UX denetimi","owner":"Дальневосточный трубный завод · Rusya","text":"Site, Yandex Metrica verileri ve 3 kullanıcı senaryosu üzerinden denetlendi: amaç — fiyatı, çapı ve sertifikayı 2–3 tıklamada bulmak. Denetimden sonra site yeniden geliştirildi.","image":"/media/public/507701e9-4f60-486d-af8a-e12017aedc09.webp","imageMobile":"/media/public/60ab7bca-adad-4b02-9aba-f1b5c56ab2dd.webp","$h":{"name":"1qy7si6","owner":"exqq1g","text":"14uqr01"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Kapsamlı denetim: 96 sayfa","owner":"Студия цифровых решений · Rusya","text":"Site 7 başlıkta denetlendi; 96 sayfalık rapor ile 1, 6 ve 12 aylık çalışma planı hazırlandı.","image":"/media/public/a47b8cd8-71a8-46f7-bc65-d69d710c085f.webp","$h":{"name":"ubvyl9","owner":"n7o3hd","text":"1vmqc70"}}'),
  '$.examples[2].i18n.tr', json('{"name":"Google PageSpeed Insights","owner":"Google · ABD","text":"Sayfanın telefonda ve bilgisayarda ne kadar hızlı açıldığını ölçer ve neyin düzeltilmesi gerektiğini gösterir.","image":"/media/public/13f68474-2963-4de2-9662-e4dc3c1d4671.webp","imageMobile":"/media/public/049aa83b-1564-4589-bbd6-38621c63d5d1.webp","$h":{"name":"1cv7trd","owner":"h5as6s","text":"1my4pfc"}}'),
  '$.examples[3].i18n.tr', json('{"name":"MDN HTTP Observatory","owner":"Mozilla · ABD","text":"Sitenin güvenlik ayarlarını denetler. 6,9 milyon sitede 47 milyon denetim yapıldı.","image":"/media/public/4d767c79-1048-43e6-9c5c-bcedd5a9364e.webp","$h":{"name":"l9m55a","owner":"1xiqrj7","text":"b19frm"}}'))
WHERE slug = 'tekshiruv'
  AND json_array_length(data, '$.packages') = 3
  AND json_array_length(data, '$.examples') = 4;

UPDATE services SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Telegram ve Instagram’da reklam","short":"Telegram Ads ve Instagram’da reklamı ayarlar, yayına alır ve sonucunu izleriz.","description":"Web sitenize, botunuza veya kanalınıza doğru kişileri getirmek için Telegram Ads ve Instagram’da reklam kuruyoruz. Hedef kitleyi belirler, reklam hesabını açar, yayına alır ve sonucu izleriz. Sonuç kötüyse ayarları değiştirir ve neler yapıldığını raporda gösteririz.","features":["Hedefin ve kitlenin belirlenmesi: kim, nerede, hangi dilde","Reklam hesabının açılması ve ayarlanması","Web sitesinin, botun veya kanalın reklama hazırlanması","Reklamın yayına alınması","Sonucun izlenmesi: gösterimler, tıklamalar ve başvurular","Sonuç kötüyse ayarların değiştirilmesi","Rapor: neler yapıldı ve sonuç ne oldu","Reklam bütçesi hizmet fiyatına dahil değildir: platforma müşteri kendisi öder veya ayrıca kararlaştırılır"],"$h":{"name":"1y8olf6","short":"hqb8cp","description":"1jynoca","features":"ln7pjz"}}'),
  '$.packages[0].i18n.tr', json('{"name":"Telegram Ads","features":["Telegram Ads reklam hesabı","Hedef kitle: kanallar, konular ve diller"],"fit":"Telegram’da reklam vermek istiyorum","$h":{"name":"w49d24","features":"1jdtzxu","fit":"1mhyjx9"}}'),
  '$.packages[1].i18n.tr', json('{"name":"Instagram (hedefli reklam)","features":["Meta reklam hesabı (Instagram ve Facebook)","Hedef kitle: şehir, yaş ve ilgi alanları","Başvuruların form veya Pixel ile izlenmesi"],"fit":"Instagram’da reklam vermek istiyorum","$h":{"name":"1tj9vb9","features":"122kdtk","fit":"1x3x4vg"}}'),
  '$.examples[0].i18n.tr', json('{"name":"Telegram Ads","owner":"Telegram","text":"Telegram’ın resmî reklam platformu: ilanlar herkese açık kanallarda yayınlanır. Telegram’ı ayda 1 milyardan fazla kişi kullanıyor.","image":"/media/public/a0080700-151b-4996-9467-9047c863b1e4.webp","imageMobile":"/media/public/ef212e22-a8e7-4ba5-bf41-d6f230c6a0fe.webp","$h":{"name":"w49d24","owner":"11vuy5y","text":"1taixmj"}}'),
  '$.examples[1].i18n.tr', json('{"name":"Telegram Ads vakaları, Taşkent","owner":"Telegrad · Özbekistan","text":"Her birinde ~900 bin UZS’lik bütçe: sektöre göre bir abonenin maliyeti 5 800 UZS ile 35 500 UZS arasında oldu.","image":"/media/public/51702b58-8e96-453b-abe4-fb4e5ece78c3.webp","$h":{"name":"j5siuu","owner":"1r2to24","text":"xz70ha"}}'),
  '$.examples[2].i18n.tr', json('{"name":"local Tours — Instagram reklamı","owner":"Local Tours · Özbekistan","text":"Seyahat şirketi için Instagram, Facebook ve Telegram’da 40 günlük reklam: yazarın verilerine göre 2 500’den fazla talep.","image":"/media/public/1d34b817-edad-401a-8dab-f86187aa6f01.webp","imageMobile":"/media/public/462f2a0d-f9cd-4152-9ec5-b9dc8f21ece8.webp","$h":{"name":"1ha1pug","owner":"10izram","text":"17vkirb"}}'),
  '$.examples[3].i18n.tr', json('{"name":"Grand Development Group","owner":"Grand Development Group · Özbekistan","text":"Taşkent merkezindeki konut projesinin reklamı: yazarın verilerine göre 517 talep ve 7 daire satışı.","image":"/media/public/5d463f18-30e0-433d-bd32-4e411b3f30b6.webp","imageMobile":"/media/public/e9387eb4-06c6-4747-8de3-3c1f69020a55.webp","$h":{"name":"1kpik73","owner":"1u8xlde","text":"6lc37y"}}'))
WHERE slug = 'reklama'
  AND json_array_length(data, '$.packages') = 2
  AND json_array_length(data, '$.examples') = 4;

UPDATE courses SET data = json_set(data,
  '$.i18n.tr', json('{"title":"AI yardımıyla web sitesi ve bot geliştirme","tagline":"AI asistanına görev vermeyi, yazdığı kodu kontrol etmeyi ve projeyi yayına almayı uygulamalı olarak öğrenirsiniz.","description":"Kursta AI asistanına görevi doğru anlatmayı, yazdığı kodu kontrol etmeyi ve hazır projeyi internette yayınlamayı öğrenirsiniz. Her derste gerçek bir proje üzerinde çalışırsınız.","format":"Çevrimiçi","contents":["AI asistanını ayarlama","Fikri göreve dönüştürme","Web sitesi yapma","Telegram botu yapma","Hataları düzeltme","İnternette yayınlama"],"need":"Kendim yapmayı öğrenmek istiyorum","$h":{"title":"ywlnxn","tagline":"vdtqel","description":"103bs69","format":"kq0vhg","contents":"1fskqf4","need":"1nh72ga"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Plan yapma","text":"Fikri, AI’ın anlayacağı net bir göreve dönüştürürsünüz.","$h":{"title":"1otxds2","text":"1wovqmk"}}'),
  '$.steps[1].i18n.tr', json('{"title":"AI ile yazma","text":"AI asistanı kodu yazar, siz her adımı kontrol edersiniz.","$h":{"title":"qxby97","text":"10xyvbs"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Yayına alma","text":"Hazır projeyi internette yayınlar ve başkalarıyla paylaşırsınız.","$h":{"title":"kpnbbu","text":"f9p4gi"}}'))
WHERE slug = 'vayb-koding'
  AND json_array_length(data, '$.steps') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Müşteri ve sipariş sistemi","summary":"Müşterileri, siparişleri, borçları ve çalışanların görevlerini tek yerde yürütürsünüz. Her siparişin hangi aşamada olduğunu görürsünüz.","description":"Sistem; Excel’e, deftere ve sohbetlere dağılmış işi tek bir sistemde toplar. Her müşterinin geçmişi, siparişleri ve borcu tek sayfada. Çalışanlar kendi görevlerini, yönetici ise günlük ve aylık raporu görür. Telegram asistanı sayesinde sipariş eklemek, durumu değiştirmek ve hatırlatma almak telefondan birkaç tıklamayla yapılır.","purpose":"Bilginin kaybolmaması, müşteriye zamanında dönüş yapılması ve işletmenin durumunu rakamlarla görmek.","features":["Müşteri veritabanı: iletişim, geçmiş, siparişler, borç","Siparişler aşamalara göre: yeni, süreçte, hazır, teslim edildi","Çalışanlara görev ve süre","Roller: yönetici, temsilci, çalışan — her biri kendi yetkileriyle","Telegram asistanı: sipariş ekleme, durum, hatırlatma","Müşteriye durum hakkında otomatik bildirim","Günlük ve aylık rapor, grafikler","Excel’deki eski verilerin aktarılması ve düzenli yedekleme"],"platforms":["Web uygulaması","Telegram botu"],"problem":"Müşteri listesi bir çalışanın telefonunda, siparişler Excel’de, borçlar defterde. Çalışan işten ayrılırsa bilgi de gider. Yönetici ayın nasıl geçtiğini öğrenmek için akşamları tabloları bir araya getirmekle uğraşır.","customerView":["Sipariş durumu hakkında zamanında bildirim","Müşteriyi yeniden arama hatırlatmaları","Geçmişini bilen bir çalışan"],"ownerView":["Tüm müşteriler ve siparişler tek yerde","Çalışanların görevleri ve süreleri","Günlük özet Telegram’da","Aylık gelir, borçlar ve grafikler"],"fit":["Üretim atölyeleri","Mobilya ve tadilat","Toptan ve perakende ticaret","Hizmet şirketleri","Eğitim merkezleri","Reklam ajansları"],"$h":{"name":"86984o","summary":"qcr3gm","description":"zs7phl","purpose":"g9qje5","features":"1fhzjiz","platforms":"xui4bm","problem":"g81rbg","customerView":"132vkn3","ownerView":"165l4mm","fit":"1694pei"}}'),
  '$.demo.i18n.tr', json('{"bot":"Usta mebel · CRM","$h":{"bot":"os3ily"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Günaydın, Javlon! Bugünün işleri:"],"$h":{"messages":"mp55aj"}}'),
  '$.demo.nodes[0].card.i18n.tr', json('{"title":"Bugün","lines":["3 sipariş teslim edilecek","2 arama planlandı","1 ödemenin vadesi geçti"],"$h":{"title":"19kl3nu","lines":"1ly6db"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Yeni sipariş ekle","$h":{"label":"jocyrj"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Vadesi geçen ödeme","$h":{"label":"1rmuv6u"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Müşterinin adı veya telefonu?"],"$h":{"messages":"x6pjjb"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Dilfuza Karimova","$h":{"label":"g2ya26"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Dilfuza Karimova — 2 önceki sipariş, sonuncusu: mutfak mobilyası, mayıs ayında.","Sipariş türü?"],"$h":{"messages":"13qbz9t"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Sürgülü dolap","$h":{"label":"gfb6uw"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Sipariş №214 oluşturuldu. Ölçü için usta Rustam’a görev verildi — yarın 11:00."],"$h":{"messages":"1tvuj9b"}}'),
  '$.demo.nodes[3].owner.i18n.tr', json('{"title":"CRM: yeni sipariş №214","lines":["Dilfuza Karimova · sürgülü dolap","Aşama: ölçü · usta Rustam","Görev: yarın 11:00"],"$h":{"title":"bmkf1b","lines":"1fsqhxj"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Durumu değiştir","$h":{"label":"12j386u"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["№214 hangi aşamaya geçti?"],"$h":{"messages":"r6n81h"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Üretimde","$h":{"label":"eu0m57"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Durum güncellendi. Müşteriye bildirim gönderildi: “Dolabınız üretimde, hazır olmasına yaklaşık 10 gün kaldı.”"],"$h":{"messages":"5813ov"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"№214 → üretimde","lines":["Müşteriye otomatik bildirim gitti","Yönetici raporunda güncellendi"],"$h":{"title":"1jy41u4","lines":"1o07kgx"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Vadesi geçen ödeme:"],"$h":{"messages":"5r3oi8"}}'),
  '$.demo.nodes[6].card.i18n.tr', json('{"title":"№198 · Akmal Toshev","lines":["Kalan: 2 400 000 UZS","Vade: 15 Kasım (3 gün geçti)"],"$h":{"title":"166yfa7","lines":"11twr8d"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Müşteriye hatırlatma gönder","$h":{"label":"gqo8vc"}}'),
  '$.demo.nodes[6].buttons[1].i18n.tr', json('{"label":"Temsilciye görev ver","$h":{"label":"zi8j2n"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Akmal Toshev’e nazik bir hatırlatma gönderildi. Yanıt gelirse size iletirim."],"$h":{"messages":"aixo2j"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Borç hatırlatması gönderildi","lines":["№198 · 2 400 000 UZS","Müşterinin yanıtı bekleniyor"],"$h":{"title":"3zs1i3","lines":"rvtn0a"}}'),
  '$.demo.nodes[7].buttons[0].i18n.tr', json('{"label":"Yeni sipariş ekle","$h":{"label":"jocyrj"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Temsilci Sevara’ya görev verildi: bugün 16:00’ya kadar Akmal Toshev’i aramak."],"$h":{"messages":"2dpfby"}}'),
  '$.demo.nodes[8].owner.i18n.tr', json('{"title":"Görev: Sevara","lines":["Arama: Akmal Toshev, №198","Süre: bugün 16:00"],"$h":{"title":"8sz6zm","lines":"1tztdar"}}'),
  '$.demo.nodes[8].buttons[0].i18n.tr', json('{"label":"Yeni sipariş ekle","$h":{"label":"jocyrj"}}'),
  '$.steps[0].i18n.tr', json('{"title":"İnceleme","text":"İş sürecinizi inceleyip hangi aşama ve alanların gerektiğini belirleriz.","$h":{"title":"kyxfhi","text":"vmjni5"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Aktarma","text":"Excel’deki ve defterdeki müşteri ve siparişleri sisteme aktarırız.","$h":{"title":"egjfmf","text":"1unpy5w"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Roller","text":"Her çalışana kendi yetkisi: kim neyi görür ve değiştirir.","$h":{"title":"qdlr3h","text":"s63aj0"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Günlük iş","text":"Siparişler ve görevler sistemde veya Telegram asistanı aracılığıyla yürütülür.","$h":{"title":"1p233sq","text":"uim8ky"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Rapor","text":"Yönetici günlük özeti ve aylık raporu alır.","$h":{"title":"tapo35","text":"14mf2ve"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Müşteriler çalışanın telefonunda","after":"Tüm bilgiler şirketin sisteminde","$h":{"before":"1koex3z","after":"iu6zpl"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Müşteri durumu sormak için arar","after":"Durum değişir değişmez müşteriye bildirim gider","$h":{"before":"qrwbsy","after":"8ot8wf"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Rapor için tablolar elle bir araya getirilir","after":"Rapor her gün hazır","$h":{"before":"ofwi4m","after":"10auhax"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Borçlar defterde unutulur","after":"Vadesi geçen borç için hatırlatma gelir","$h":{"before":"1fecisq","after":"tep3dr"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Hazır CRM’lerden (amoCRM, Bitrix24) farkı nedir?","a":"Hazır CRM’lerde özellik çoktur, ancak karmaşıktırlar ve aylık aboneliklidirler. Bu sistem yalnızca size gereken alan ve aşamalarla geliştirilir; kod ve veriler sizin olur.","$h":{"q":"p3djoy","a":"1p367xb"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Telefondan kullanılabilir mi?","a":"Evet, sistem telefona uyumludur; en çok kullanılan işlemler ise Telegram asistanında da vardır.","$h":{"q":"1mgt35c","a":"1pf6ztt"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Verilerimiz kaybolmaz mı?","a":"Düzenli olarak yedek alınır, giriş parola ve rollerle korunur.","$h":{"q":"zkw2nj","a":"55jwrd"}}'))
WHERE slug = 'bir-daftar'
  AND json_array_length(data, '$.demo.nodes') = 9
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[7].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[8].buttons') = 1
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"dalolat.app","summary":"DALOLAT uygulamasının beş dilli tanıtım sitesi.","description":"DALOLAT uygulaması için ayrı bir site: uygulamanın özellikleri, soru-cevap ve tarayıcıda Telegram ile giriş. Beş dilde çalışır.","purpose":"Uygulamayı Telegram dışında da tanıtmak ve kullanıcıyı doğrudan uygulamaya yönlendirmek.","features":["5 dil: Özbekçe, Rusça, İngilizce, Türkçe, Arapça","Tarayıcıda Telegram ile giriş","Telefona ve bilgisayara uyumlu"],"platforms":["Web sitesi"],"$h":{"name":"d51o95","summary":"1dn1jw4","description":"hn1qus","purpose":"f3djbe","features":"187dmh5","platforms":"18in88o"}}'))
WHERE slug = 'dalolat-sayti';

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"DALOLAT","summary":"Uygun eşi bulmaya yardımcı olan Telegram uygulaması.","description":"DALOLAT — Telegram içinde çalışan bir uygulama (Mini App). Dinî değerlere uygun şekilde uygun eşi bulmaya yardımcı olur: akış taleplerinize göre sıralanır, her profilde uyum yüzdesi görünür, adaya istek gönderirsiniz ve kabul ederse uygulama içinde sohbet edersiniz.","purpose":"Aile kurmak isteyen insanların uygun eşi saygı, güven ve gizlilik içinde bulmasına yardımcı olmak.","features":["Uyum yüzdesi, filtre ve ID ile arama","Mavi işaret — yüzü canlı doğrulanmış profiller","Fotoğraflar yalnızca izin verilenlere açılır","Nur AI asistanı ve Karakter testi (Big Five)","Şahitli sohbet ve kişisel aracılık","5 dil: Özbekçe, Rusça, İngilizce, Türkçe, Arapça"],"platforms":["Telegram Mini App","dalolat.app"],"seoTitle":"DALOLAT — Uygun eş, sağlam aile","seoDescription":"DALOLAT — Telegram içinde uygulama: uyum yüzdesi, doğrulanmış profiller, gizli fotoğraflar ve Nur AI asistanıyla uygun eşi bulmaya yardımcı olur.","$h":{"name":"25gmnk","summary":"8kuhyk","description":"7jh7cl","purpose":"17a6ivj","features":"183i9p","platforms":"a0as8u","seoTitle":"jro73i","seoDescription":"15n79qo"}}'))
WHERE slug = 'dalolat';

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Yemek sipariş botu","summary":"Müşteri menüden yemek seçer, adresini gönderir ve ödeme yöntemini belirler. Sipariş mutfağa ve kuryeye iletilir.","description":"Botta müşteri Telegram’da menüye bakıp yemek seçer, adresini konum olarak gönderir ve öder. Sipariş mutfağa, hazır olunca kuryeye geçer. Müşteri her aşamada bildirim alır, teslimattan sonra ise değerlendirme bırakır.","purpose":"Telefon aramalarındaki ve elle yazılan siparişlerdeki hataları azaltmak, yemeği daha hızlı ulaştırmak.","features":["Görselli menü ve günün yemeği","Sepet ve ek malzemeler","Adresi konum olarak gönderme ve teslimat ücretini hesaplama","Payme, Click veya nakit ödeme","Mutfak ve kuryeler için ayrı sohbet","Durum: alındı, hazırlanıyor, yolda, teslim edildi","Teslimattan sonra puan ve yorum isteme","Önceki siparişi tek tıklamayla tekrarlama"],"platforms":["Telegram botu","Telegram Mini App"],"problem":"Öğle saatinde telefon susmaz: operatör siparişi yazar, adresi sorar, mutfağa kâğıtla iletir. Telaş içinde bir yemek unutulur veya adres karışır; müşteri de “ne zaman gelecek?” diye tekrar tekrar arar.","customerView":["Görselli menü ve fiyatlar","Teslimat ücreti ve tahmini süresi","Siparişin hangi aşamada olduğu","Önceki siparişi tekrarlama düğmesi"],"ownerView":["Mutfak: yeni siparişin içeriği","Kurye: adres, telefon ve ödeme durumu","Gün sonunda: sipariş sayısı, gelir, puanlar","En çok satılan yemekler"],"fit":["Millî yemek mutfakları","Fast food","Kafe ve restoranlar","Ev mutfakları","Ekmek ve tatlı imalathaneleri","Ofislere öğle yemeği ulaştıranlar"],"$h":{"name":"r4wgvf","summary":"4t202r","description":"10xjqvb","purpose":"1uz61z","features":"yyfqqh","platforms":"1pn6zn6","problem":"7oimvh","customerView":"1c7q5o2","ownerView":"16ma4xr","fit":"gozwlm"}}'),
  '$.demo.i18n.tr', json('{"bot":"Navro‘z çayhanesi","$h":{"bot":"1xr4pua"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Hoş geldiniz! Bugün günün yemeği — düğün pilavı. Ne sipariş edersiniz?"],"$h":{"messages":"1jjqhh"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Düğün pilavı · 45 000","$h":{"label":"187kpd4"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Menüyü aç","$h":{"label":"1exs0ei"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Bugünün menüsü:"],"$h":{"messages":"6cuota"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Menü","lines":["Düğün pilavı — 45 000","Lagman — 38 000","Mantı (5 adet) — 35 000","Somsa — 12 000"],"$h":{"title":"o18lo9","lines":"1sskt05"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Düğün pilavı","$h":{"label":"zguqik"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Düğün pilavı sepete eklendi. Adresinizi gönderin:"],"$h":{"messages":"ea4bwg"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Konumu gönder","$h":{"label":"1kuwv3i"}}'),
  '$.demo.nodes[2].buttons[1].i18n.tr', json('{"label":"Önceki adres: Sergeli","$h":{"label":"3ae7cf"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Teslimat: 2,4 km — 8 000 UZS, yaklaşık 35 dakika.","Toplam: 53 000 UZS. Ödeme yöntemi?"],"$h":{"messages":"wdel3o"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Click","$h":{"label":"m8sun"}}'),
  '$.demo.nodes[3].buttons[1].i18n.tr', json('{"label":"Nakit, kuryeye","$h":{"label":"1gthvxf"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Ödeme alındı. Siparişiniz mutfağa iletildi."],"$h":{"messages":"1fvc2xa"}}'),
  '$.demo.nodes[4].owner.i18n.tr', json('{"title":"Mutfak: sipariş №317","lines":["Düğün pilavı × 1","Ödendi · Click","Hazır olması gereken saat: 12:40"],"$h":{"title":"13cyq87","lines":"16pa4ty"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Sonra ne olacak?","$h":{"label":"jejgqo"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Tamam, ödeme kuryeye nakit. Siparişiniz mutfağa iletildi."],"$h":{"messages":"1lozw7x"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"Mutfak: sipariş №317","lines":["Düğün pilavı × 1","Nakit — kurye 53 000 UZS alacak","Hazır olması gereken saat: 12:40"],"$h":{"title":"13cyq87","lines":"hgadwr"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Sonra ne olacak?","$h":{"label":"jejgqo"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Yemeğiniz hazır, kurye Bahodir yola çıktı. Yaklaşık 20 dakikada ulaşır."],"$h":{"messages":"54yh17"}}'),
  '$.demo.nodes[6].owner.i18n.tr', json('{"title":"Kurye Bahodir","lines":["№317 · 2,4 km","Durum: yolda"],"$h":{"title":"gjdfgc","lines":"rmpwpa"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Sipariş teslim edildi","$h":{"label":"1gvphd8"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Afiyet olsun! Yemeği ve teslimatı değerlendirin:"],"$h":{"messages":"cbffcz"}}'),
  '$.demo.nodes[7].buttons[0].i18n.tr', json('{"label":"5 — mükemmel","$h":{"label":"1w0eapb"}}'),
  '$.demo.nodes[7].buttons[1].i18n.tr', json('{"label":"3 — orta","$h":{"label":"1w91wz8"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Teşekkürler! Bir dahaki sefere önceki siparişinizi tek düğmeyle tekrarlayabilirsiniz."],"$h":{"messages":"m20au8"}}'),
  '$.demo.nodes[8].owner.i18n.tr', json('{"title":"Puan: 5","lines":["№317 · müşteri memnun"],"$h":{"title":"1fslqtm","lines":"ey8v8q"}}'),
  '$.demo.nodes[9].i18n.tr', json('{"messages":["Teşekkürler, görüşünüz yöneticiye iletildi — sizinle iletişime geçecek."],"$h":{"messages":"13lkqj5"}}'),
  '$.demo.nodes[9].owner.i18n.tr', json('{"title":"Dikkat: puan 3","lines":["№317 · yöneticiye bildirim gitti","Müşteriyle iletişime geçilmeli"],"$h":{"title":"1rzvyai","lines":"114b0jq"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Menü","text":"Yemekleri, fiyatları, görselleri ve teslimat bölgesini gireriz.","$h":{"title":"o18lo9","text":"al0sdu"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Sipariş","text":"Müşteri yemek seçer, adresini konum olarak gönderir ve öder.","$h":{"title":"1543qta","text":"10xrcod"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Mutfak","text":"Sipariş mutfak sohbetine düşer; aşçı “hazır” düğmesine basar.","$h":{"title":"1gnps9d","text":"1y8rbvu"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Kurye","text":"Kurye siparişi alır, müşteriye “yolda” bildirimi gider.","$h":{"title":"1pcic17","text":"ezcrpw"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Teslim edildi","text":"Müşteriden puan istenir, gün sonunda size özet gelir.","$h":{"title":"1x8cuoj","text":"11wpnro"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Sipariş telefonda elle yazılır","after":"Müşteri kendisi seçer, içerik hatasız ulaşır","$h":{"before":"s6gn4v","after":"we98d6"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Adres sözlü olarak tarif edilir","after":"Kurye haritadaki tam noktayı alır","$h":{"before":"1rh62gy","after":"dtjkt7"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Müşteri “ne zaman gelecek?” diye arar","after":"Her aşamada kendisi bildirim alır","$h":{"before":"1ttkgfg","after":"tmx1th"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Geri bildirim toplanmaz","after":"Her teslimattan sonra puan var","$h":{"before":"1aecnyr","after":"1li37qe"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Teslimat ücreti nasıl hesaplanır?","a":"Mesafeye veya bölgeye göre — siz nasıl belirlerseniz. Müşteri konumu gönderince ücret otomatik çıkar.","$h":{"q":"1oavj2q","a":"wmu9os"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Kendi kuryelerimizle çalışır mı?","a":"Evet, kuryeler siparişi ayrı bir sohbette veya botta alır ve durumu tek düğmeyle değiştirir.","$h":{"q":"1vtk0t4","a":"2yf0v6"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Menüyü sık sık değiştiriyoruz, zor olmaz mı?","a":"Yemeği, fiyatı ve “tükendi” işaretini yönetim panelinden bir dakikada değiştirirsiniz.","$h":{"q":"1bpy67x","a":"yzkju"}}'))
WHERE slug = 'dasturxon'
  AND json_array_length(data, '$.demo.nodes') = 10
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[7].buttons') = 2
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Toptan sipariş sistemi","summary":"Sürekli müşterileriniz kendileri için belirlenen fiyatları, mevcut ürünleri ve borç durumunu görür. Siparişler muhasebe sisteminize iletilir.","description":"Mağaza ve restoran gibi sürekli müşterileriniz için Telegram hesabı. Müşteri telefon numarasıyla giriş yapar ve yalnızca kendisine ait fiyatları, depodaki stoğu ve borcunu görür. Önceki siparişini tek tıklamayla tekrarlar. Siparişler muhasebe sisteminizle (1C, МойСклад) bağlantılıdır.","purpose":"Plasiyerler ve telefon aracılığıyla alınan toptan siparişleri hızlı, daha az hatayla ve günün her saatinde almak.","features":["Telefon numarasıyla giriş — yabancı biri fiyatları göremez","Her müşteriye kendi fiyat türü ve indirimi","Depodaki stok gerçek zamanlı","Önceki siparişi tek tıklamayla tekrarlama","Borç ve ödeme vadesi","Kampanya ve yeni ürün bildirimi","1C veya МойСклад bağlantısı","Plasiyerler için sipariş paneli"],"platforms":["Telegram botu","Telegram Mini App","1C / МойСклад"],"problem":"Toptan müşteriler her hafta aynı listeyi telefonda söyler, temsilci de yeniden yazar. Hangi ürünün kaldığı belli değil, fiyatlar müşteriye göre farklı — hata yapmak kolay. Borç ise ayrı bir defterde.","customerView":["Yalnızca kendi fiyatları","Ürün stoğu","Borç ve ödeme vadesi","Sipariş geçmişi ve tekrarlama"],"ownerView":["Her sipariş muhasebe sisteminde","Müşterilere göre satış ve borç","Uzun süredir sipariş vermeyen müşteriler","Plasiyerlere göre siparişler"],"fit":["Gıda distribütörleri","İnşaat malzemeleri toptancıları","İçecek ve su dağıtıcıları","Ev gereçleri","Kırtasiye ürünleri","Üretici işletmeler"],"$h":{"name":"o9h4l2","summary":"8go9ej","description":"l08h12","purpose":"1kyesat","features":"1if45jc","platforms":"fjlet2","problem":"13mkwfm","customerView":"g1pbx1","ownerView":"ynjkv2","fit":"slnt9"}}'),
  '$.demo.i18n.tr', json('{"bot":"Baraka savdo","$h":{"bot":"17aq3xq"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Merhaba! Baraka savdo — iş ortakları hesabı. Giriş için telefon numaranızı gönderin."],"$h":{"messages":"193arsh"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Numarayı gönder","$h":{"label":"1j2z213"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Hoş geldiniz, “Oila” mağazası! Fiyat türünüz: toptan-2."],"$h":{"messages":"t69nys"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Hesabınız","lines":["Borç: 1 200 000 UZS","Ödeme vadesi: 25 Kasım","Borç limiti: 10 000 000 UZS"],"$h":{"title":"134rzsl","lines":"qv2901"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Önceki siparişi tekrarla","$h":{"label":"1ioraxp"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Katalog ve kampanyalar","$h":{"label":"www4hc"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Bölümler: un ve bakliyat, yağ, şeker, içecekler. Bugünün kampanyası:"],"$h":{"messages":"18ztux0"}}'),
  '$.demo.nodes[2].card.i18n.tr', json('{"title":"Ayçiçek yağı, 5 l","lines":["Size: 92 000 UZS (kampanya −5%)","Depoda: 340 adet"],"$h":{"title":"kfxtkb","lines":"hhsq9t"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Önceki siparişi tekrarla","$h":{"label":"1ioraxp"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["12 Kasım’daki siparişiniz:"],"$h":{"messages":"ot2wcm"}}'),
  '$.demo.nodes[3].card.i18n.tr', json('{"title":"Tekrar sipariş","lines":["Un, 50 kg — 10 çuval × 285 000","Şeker, 50 kg — 4 çuval × 410 000","Yağ, 5 l — 20 adet × 92 000","Toplam: 6 330 000 UZS"],"$h":{"title":"6ivj6j","lines":"1hdcvwh"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Onayla","$h":{"label":"sbgifj"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Depoda 3 çuval şeker kaldı. 3 çuvalla mı tamamlayayım, yoksa kalan 1 çuvalı yarın ayrıca mı göndereyim?"],"$h":{"messages":"11dd9zq"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"3 çuvalla","$h":{"label":"8n4hgq"}}'),
  '$.demo.nodes[4].buttons[1].i18n.tr', json('{"label":"Kalanı yarın","$h":{"label":"rnmhcl"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Sipariş №A-2291 alındı. Toplam: 5 920 000 UZS. Teslimat — yarın 10:00’a kadar."],"$h":{"messages":"1c2o2qi"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"1C: yeni sipariş №A-2291","lines":["“Oila” mağazası · plasiyer Sardor","5 920 000 UZS · şeker 3 çuval","Borç limiti yeterli"],"$h":{"title":"ci0lc6","lines":"1i9k3iq"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Sipariş №A-2291 alındı: bugün 5 920 000 UZS’lik kısım, 1 çuval şeker yarın ayrıca gelecek."],"$h":{"messages":"1sxgda2"}}'),
  '$.demo.nodes[6].owner.i18n.tr', json('{"title":"1C: sipariş №A-2291","lines":["“Oila” mağazası · 2 sevkiyat","Şeker 1 çuval — depoya gelir gelmez","Plasiyer: Sardor"],"$h":{"title":"drrtq","lines":"rjhyk4"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Bağlama","text":"Ürünleri, fiyat türlerini ve stokları muhasebe sisteminizden alırız.","$h":{"title":"1cx0qwk","text":"7rs918"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Müşteriler","text":"Her müşteri telefon numarasına göre kendi fiyat türü ve borç limitiyle eşleştirilir.","$h":{"title":"1gebj89","text":"xz24se"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Sipariş","text":"Müşteri katalogdan seçer veya önceki siparişini tekrarlar.","$h":{"title":"1543qta","text":"jcqx0l"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Kontrol","text":"Bot stoğu ve borç limitini kontrol eder.","$h":{"title":"8uho84","text":"qvcjkl"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Muhasebe sistemine","text":"Sipariş 1C veya МойСклад sistemine iletilir ve hazırlanmak üzere depoya gider.","$h":{"title":"axp6ha","text":"5tviug"}}'),
  '$.steps[5].i18n.tr', json('{"title":"Bildirim","text":"Müşteri siparişinin hazırlandığı ve gönderildiği hakkında bildirim alır.","$h":{"title":"1ufb8df","text":"m9i0ha"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Sipariş telefonda söylenir, yeniden yazılır","after":"Müşteri kendisi girer, muhasebe sistemine otomatik düşer","$h":{"before":"cauzfg","after":"phvh9i"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Stok sormak için depo aranır","after":"Stok kataloğun içinde","$h":{"before":"1t7xpqs","after":"1n6w7fb"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Her müşterinin fiyatı akılda tutulur","after":"Fiyat türü telefon numarasına bağlı","$h":{"before":"y8o5pt","after":"1jgsiw1"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Borç ayrı bir defterde","after":"Borç ve vade hem müşteriye hem size görünür","$h":{"before":"1l9taoe","after":"6lc5ax"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Yabancı biri fiyatlarımı görmez mi?","a":"Hayır. Hesap yalnızca sizin eşleştirdiğiniz telefon numaralarına açılır, her biri yalnızca kendi fiyatlarını görür.","$h":{"q":"3fyd81","a":"o9qg9y"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Muhasebe sistemimiz 1C, nasıl bağlanır?","a":"1C veya МойСклад ile ürün, stok ve sipariş alışverişi yapan bir entegrasyon kurarız. Önce test veritabanında kontrol ederiz.","$h":{"q":"146qyvr","a":"8bx49h"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Plasiyerlerimiz de kullanabilir mi?","a":"Evet, plasiyer kendi müşterileri adına sipariş verir, siz de plasiyerlere göre raporu görürsünüz.","$h":{"q":"x7z236","a":"1xfanqz"}}'))
WHERE slug = 'hamkor'
  AND json_array_length(data, '$.demo.nodes') = 7
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 2
  AND json_array_length(data, '$.steps') = 6
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Yazılı ve sözlü yanıtları değerlendiren AI","summary":"Öğrencinin kompozisyonunu veya sesli yanıtını analiz edip hatalarını açıklar ve tahmini bir puan verir. Öğretmen öğrencilerin çalışmalarını takip eder.","description":"AI, öğrencinin gönderdiği kompozisyonu veya sesli yanıtı uluslararası sınav ölçütlerine yakın biçimde değerlendirir: her ölçüt için puan, hata listesi ve iyileştirilmiş sürüm. Öğretmen ise grupta kimin nerede zorlandığını görür. Puan yol göstericidir — son karar öğretmenindir.","purpose":"Öğrencinin evde daha çok pratik yapması, öğretmenin ise kontrole daha az zaman harcaması.","features":["Kompozisyon ve sesli yanıt kabulü","Ölçütlere göre puan: göreve yanıt, tutarlılık, kelime bilgisi, dil bilgisi","Hata listesi ve açıklama","İyileştirilmiş sürüm örneği","Günlük konu ve alıştırma","Öğretmene grup bazında haftalık rapor","Öğrencinin gelişim grafiği"],"platforms":["Telegram botu","AI"],"problem":"Dil merkezinde bir öğretmene onlarca kompozisyon gelir. Kontrol günlerce sürer, öğrenci ise yanıtı beklerken pratiği bırakır. Sözlü anlatımı tek başına çalışma imkânı ise neredeyse yoktur.","customerView":["Günlük görev","Birkaç dakikada puan ve yorum","Hatalar ve iyileştirilmiş sürüm","Kendi gelişim grafiği"],"ownerView":["Grup bazında haftalık rapor","Grubun geride kaldığı ölçüt","Pratik yapmayı bırakan öğrenciler","Her öğrencinin çalışma geçmişi"],"fit":["Dil merkezleri","IELTS ve CEFR hazırlık kursları","Okullar","Özel öğretmenler","Çevrimiçi kurslar"],"$h":{"name":"bz78qo","summary":"367sev","description":"zi0mw3","purpose":"1nhr1rd","features":"15jbdjb","platforms":"1b4w6f5","problem":"10twxi6","customerView":"j6ra4r","ownerView":"zpe31u","fit":"1ngjzxp"}}'),
  '$.demo.i18n.tr', json('{"bot":"Lingva murabbiy","$h":{"bot":"1egpop5"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Merhaba, Aziza! Bugünün konusu:\n“Some people think cities should ban cars from their centres. Do you agree?”","Kompozisyonu yazın veya sesli yanıt gönderin."],"$h":{"messages":"1tfy70d"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Kompozisyon gönder · 264 kelime","$h":{"label":"pxex4s"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Sesli yanıt · 1:40","$h":{"label":"13nr3ge"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Kompozisyonunuz değerlendirildi:"],"$h":{"messages":"18cz7qu"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Tahmini puan: 6.0","lines":["Göreve yanıt — 6.0","Tutarlılık — 6.5","Kelime bilgisi — 5.5","Dil bilgisi — 6.0"],"$h":{"title":"76r0e6","lines":"kjn06n"}}'),
  '$.demo.nodes[1].owner.i18n.tr', json('{"title":"Aziza R. · kompozisyon","lines":["Tahmini 6.0 · kelime bilgisi zayıf","Bu haftaki 4. çalışma"],"$h":{"title":"1fyibts","lines":"1d59n7p"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Hataları gör","$h":{"label":"1ob93d7"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Kelime bilgimi nasıl geliştiririm?","$h":{"label":"1bd38t0"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Sesli yanıtınız analiz edildi:"],"$h":{"messages":"k3gjcd"}}'),
  '$.demo.nodes[2].card.i18n.tr', json('{"title":"Tahmini puan: 6.5","lines":["Akıcılık — 6.5","Kelime bilgisi — 6.0","Dil bilgisi — 6.5","Telaffuz — 7.0"],"$h":{"title":"8kp0v1","lines":"kpxa3a"}}'),
  '$.demo.nodes[2].owner.i18n.tr', json('{"title":"Aziza R. · speaking","lines":["Tahmini 6.5 · kelime bilgisi zayıf","Bu haftaki 4. çalışma"],"$h":{"title":"gz8tkx","lines":"16sk2b4"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Kelime bilgimi nasıl geliştiririm?","$h":{"label":"1bd38t0"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Başlıca hatalar:"],"$h":{"messages":"u0034"}}'),
  '$.demo.nodes[3].card.i18n.tr', json('{"title":"3 hata","lines":["“more better” → “much better”","“people is” → “people are”","“In conclusion, I think that I agree” — tekrar; “Overall, I agree” yeterli"],"$h":{"title":"1bd1b05","lines":"jnamwg"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"İyileştirilmiş sürüm","$h":{"label":"1vjq4lf"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["“good”, “bad” ve “big” kelimeleri 9 kez tekrarlanmış. Yerine: “beneficial”, “harmful”, “considerable”. Bu kelimelerle iki cümle kurmayı deneyin."],"$h":{"messages":"ieq8j8"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"İyileştirilmiş sürüm","$h":{"label":"1vjq4lf"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Giriş bölümünün iyileştirilmiş sürümü:\n“Banning private cars from city centres is a controversial idea, yet I believe its benefits for public health and traffic considerably outweigh the drawbacks.”"],"$h":{"messages":"99vzix"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Alıştırmayı bitir","$h":{"label":"1le1k6a"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Aferin! Bu hafta 4 çalışma teslim ettiniz. Yarın yeni bir konu göndereceğim."],"$h":{"messages":"kmsr3g"}}'),
  '$.demo.nodes[6].owner.i18n.tr', json('{"title":"Haftalık rapor: B2 grubu","lines":["12 öğrenciden 9’u aktif","Grubun zayıf ölçütü: kelime bilgisi","2 öğrenci 5 gündür pratik yapmadı"],"$h":{"title":"o32k9n","lines":"3a99cl"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Görev","text":"Bot her gün bir konu verir veya öğrenci kendi konusunu seçer.","$h":{"title":"ylher2","text":"c8gy6"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Yanıt","text":"Öğrenci kompozisyonu yazar veya sesli yanıt gönderir.","$h":{"title":"1bf8i97","text":"o70jr2"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Değerlendirme","text":"AI ölçütlere göre puan verir ve her birini açıklar.","$h":{"title":"15lnbc9","text":"nqelkc"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Hatalar","text":"Hata listesi, doğru biçim ve iyileştirilmiş örnek verilir.","$h":{"title":"wbtkue","text":"1hldxkq"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Rapor","text":"Öğretmen haftalık grup raporunu alır: kim hangi ölçütte geride.","$h":{"title":"tapo35","text":"xylawd"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Kompozisyon kontrolü günlerce beklenir","after":"İlk puan ve yorum birkaç dakikada","$h":{"before":"1mdqm34","after":"1a584jh"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Sözlü anlatım yalnızca derste çalışılır","after":"Evde de sesli yanıt gönderip puan alınır","$h":{"before":"1aj0fjl","after":"7xaxdl"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Öğretmen her kompozisyonu baştan kontrol eder","after":"Öğretmen hazır analize bakıp son puanı verir","$h":{"before":"1t4kxi2","after":"r0ur7d"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Grubun zayıf yönü fark edilmez","after":"Haftalık raporda açıkça görünür","$h":{"before":"wijh8z","after":"1i1ucv4"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Puan resmî sınav sonucuna eşit mi?","a":"Hayır. Puan yol göstericidir: resmî ölçütlere yakın bir analiz sunar, son puanı ise öğretmen verir.","$h":{"q":"om4i96","a":"1ksx3ys"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Yalnızca İngilizce için mi?","a":"Ağırlıklı olarak İngilizce için, ancak ölçüt ve dil ayarlanabilir — Rusça veya başka bir dil için de yapılabilir.","$h":{"q":"10trcvf","a":"clc95s"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Öğrencilerin çalışmalarını kim görür?","a":"Yalnızca merkez ve öğrencinin kendisi; üçüncü kişilere verilmez.","$h":{"q":"1a3lxzk","a":"ex3310"}}'))
WHERE slug = 'imtihon-murabbiyi'
  AND json_array_length(data, '$.demo.nodes') = 7
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Devam ve görev botu","summary":"Çalışanlar işe geldiklerini işaretler ve tamamlanan görevleri teslim eder. Yönetici devam durumunu, yapılan işleri ve izin taleplerini görür.","description":"Çalışanların her gün kullandığı şirket içi Telegram botu. Çalışan işe geldiğinde konumla işaretlenir, günlük görevlerini alır, tamamladığını fotoğraf veya notla teslim eder. Tatil ve izin talepleri de burada. Yönetici gün sonunda kimin geldiği, kimin geciktiği ve hangi görevlerin yapılmadığı hakkında özet alır.","purpose":"Denetimi telefon aramalarındaki ve grup sohbetlerindeki dağınıklıktan tek ve anlaşılır bir sisteme taşımak.","features":["Geliş ve çıkışı konumla işaretleme","Her çalışana günlük görevler ve süreler","Görevi fotoğraf veya notla teslim etme","Tatil, hastalık ve izin talepleri","Yöneticiye gün sonu özeti","Aylık devam çizelgesi — maaş hesabı için","Şube ve bölümlere göre"],"platforms":["Telegram botu","Web paneli"],"problem":"Kim işe geldi, kim gecikti — yönetici bunu arayarak öğrenir. Görevler ortak grupta verilir ve mesajlar arasında kaybolur. Ay sonunda devam ve maaş hesabı tartışmaya dönüşür.","ownerView":["Kim geldi, kim gecikti — her sabah","Yapılmayan görevler","Tatil ve izin talepleri tek düğmeyle","Aylık devam çizelgesi"],"fit":["Mağaza zincirleri","Kafe ve restoranlar","İnşaat ekipleri","Temizlik hizmetleri","Üretim","Şubeleri olan şirketler"],"$h":{"name":"ibendi","summary":"1uk47cf","description":"fwba8t","purpose":"15ytedk","features":"50uyka","platforms":"t02x8x","problem":"ilx6tn","ownerView":"efol4b","fit":"1fxkajs"}}'),
  '$.demo.i18n.tr', json('{"bot":"Sifat · ekip","$h":{"bot":"1a8olt1"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Günaydın, Oybek! Mesai 9:00’da başlıyor."],"$h":{"messages":"1nob33c"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Geldim · konum","$h":{"label":"uk1r6r"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["İşaretlendi: 8:52, Chilonzor şubesi. Bugünkü görevleriniz:"],"$h":{"messages":"1d74bo3"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Görevler · 3","lines":["1. Yeni ürünü vitrine dizmek","2. Kasa raporunu 18:00’e kadar teslim etmek","3. Depodaki stoku saymak"],"$h":{"title":"ef950z","lines":"1r6iqm3"}}'),
  '$.demo.nodes[1].owner.i18n.tr', json('{"title":"Devam: Chilonzor","lines":["Oybek — 8:52","Sardor — henüz gelmedi"],"$h":{"title":"s1j1uf","lines":"16y335i"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"1. görev tamamlandı","$h":{"label":"1q62xku"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"İzin iste","$h":{"label":"fltwt4"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Vitrinin fotoğrafını gönderin — yöneticinin görmesi için."],"$h":{"messages":"1b1avt0"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Fotoğraf gönder","$h":{"label":"1i9abrr"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Alındı. 2 görev kaldı."],"$h":{"messages":"1l2sctl"}}'),
  '$.demo.nodes[3].owner.i18n.tr', json('{"title":"Görev tamamlandı","lines":["Oybek: vitrin hazır · fotoğraflı","Chilonzor · 10:14"],"$h":{"title":"1tt8cf4","lines":"1uecguz"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Gün sonu","$h":{"label":"1lzuca8"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Ne zaman ve hangi nedenle?"],"$h":{"messages":"10wtj8c"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Yarın, ailevi neden","$h":{"label":"u6kn1f"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Talebiniz yöneticiye gönderildi. Yanıt gelir gelmez haber veririm."],"$h":{"messages":"79ycpn"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"İzin talebi","lines":["Oybek · yarın · ailevi neden","İzin ver / Reddet"],"$h":{"title":"lltex4","lines":"6etivw"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Yöneticinin yanıtı","$h":{"label":"teue18"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Yönetici izin verdi: yarın izinlisiniz. Yerinize Sardor görevlendirildi."],"$h":{"messages":"15w4lsv"}}'),
  '$.demo.nodes[6].owner.i18n.tr', json('{"title":"İzin verildi","lines":["Oybek — yarın izinli","Yerine: Sardor"],"$h":{"title":"1xr5egn","lines":"2vjfdi"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Gün sonu","$h":{"label":"1lzuca8"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Bugünkü iş tamamlandı. Özet yöneticiye gönderildi."],"$h":{"messages":"1g82i1d"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Gün sonu · 20 Kasım","lines":["Gelenler: 14/15 · geciken: 1","Görevler: 38/42 tamamlandı","Yapılmayan 4 görev — yarına aktarıldı"],"$h":{"title":"x2wjy9","lines":"rfeeod"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Kurulum","text":"Çalışanları, şubeleri, mesai saatlerini ve konumları sisteme gireriz.","$h":{"title":"vx5i4z","text":"j4w9fq"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Geliş","text":"Çalışan botta “Geldim” düğmesine basıp konumunu gönderir.","$h":{"title":"pqx9rh","text":"192zsev"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Görevler","text":"Çalışan günlük görevlerini alır ve tamamladığını teslim eder.","$h":{"title":"5krj87","text":"esf44b"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Talepler","text":"Tatil veya izin talebi yöneticiye gider, o da tek düğmeyle karara bağlar.","$h":{"title":"18ey5mf","text":"ue7wtk"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Gün sonu","text":"Yönetici devam ve görevlerle ilgili özeti alır.","$h":{"title":"1lzuca8","text":"1pwwew8"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Devam durumu arayarak öğrenilir","after":"Her sabah hazır liste","$h":{"before":"4zx9ww","after":"1jzs8gr"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Görevler grup sohbetinde kaybolur","after":"Her çalışanın kendi görev listesi var","$h":{"before":"1ngu4qa","after":"1e6fnf8"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Yapılan iş sözde kalır","after":"Fotoğraf veya notla teslim edilir","$h":{"before":"uza86j","after":"zikzti"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Maaş hesabı tartışmalı","after":"Devam çizelgesi net","$h":{"before":"1prnli4","after":"v1lkqp"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Çalışan evden “Geldim” düğmesine basamaz mı?","a":"Bot konumu doğrular: işaretleme yalnızca iş yerine belirlenen mesafe içinden kabul edilir.","$h":{"q":"74hnre","a":"1ezfzli"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Birden fazla şubede çalışır mı?","a":"Evet, her şubenin kendi konumu, mesai saati ve sorumlusu olur; yönetici genel ve şube bazında özet alır.","$h":{"q":"pqxost","a":"qggxta"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Maaşı da hesaplar mı?","a":"Devam ve gecikme çizelgesi maaş hesabı için hazır olur; muhasebe sisteminize de bağlanabilir.","$h":{"q":"roaq45","a":"byllvq"}}'))
WHERE slug = 'jamoa'
  AND json_array_length(data, '$.demo.nodes') = 8
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 1
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Gönderi hazırlama asistanı","summary":"İşletmeniz için haftalık konuları ve gönderi metinlerini hazırlar. Siz onları kontrol edip onaylar veya değiştirirsiniz.","description":"Asistan; işletmenize, ürünlerinize ve üslubunuza göre haftalık gönderi planını hazırlar: konu, metin, görsel fikri ve yayın saati. Her pazartesi plan Telegram’a gelir; siz her gönderiyi onaylar, yeniden yazdırır veya çıkarırsınız. Onaylananlar Google Sheets veya Notion’daki içerik takvimine düşer.","purpose":"“Bugün ne paylaşacağız?” sorusuna her gün zaman harcamamak ve sayfayı düzenli yürütmek.","features":["İşletmenize ve üslubunuza uyarlanmış metinler","Haftalık plan: konu, metin, görsel fikri, saat","Her gönderiyi onaylama, yeniden yazdırma veya çıkarma","Bayramları ve sezonluk tarihleri dikkate alma","Google Sheets veya Notion içerik takvimi","Telegram kanalında otomatik paylaşım","Instagram ve Telegram için ayrı format"],"platforms":["Telegram botu","AI","Notion / Google Sheets"],"problem":"Sayfa haftalarca güncellenmeden kalır: iş çok, gönderi yazmaya zaman yok. SMM uzmanı pahalıdır veya işletmeyi iyi tanımaz. Sonuçta gönderiler gelişigüzel ve birbirine benzer çıkar.","customerView":["Düzenli ve derli toplu gönderiler","Ürünler ve kampanyalar hakkında zamanında duyuru","Aynı üslup ve tarz"],"ownerView":["Her pazartesi hazır haftalık plan","Her gönderi için onay düğmeleri","İçerik takvimi Notion’da veya tabloda","Yayın saatinde hazır metin"],"fit":["Kafe ve restoranlar","Güzellik salonları","Eğitim merkezleri","Çevrimiçi mağazalar","Kişisel marka ve uzmanlar","Klinikler"],"$h":{"name":"1r3cm2j","summary":"co6rdi","description":"1rn9c5g","purpose":"r6unzi","features":"3c1ka7","platforms":"ift1m4","problem":"14dm6yi","customerView":"1ev14o6","ownerView":"47rs6h","fit":"vzn93s"}}'),
  '$.demo.i18n.tr', json('{"bot":"Shirin lahza · plan","$h":{"bot":"w8yqf1"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Günaydın! Shirin lahza pastanesi için bu haftanın planı hazır: 5 gönderi."],"$h":{"messages":"nt897s"}}'),
  '$.demo.nodes[0].card.i18n.tr', json('{"title":"Hafta planı","lines":["Pzt — Yeni ürün: fıstıklı pasta","Çar — Pasta nasıl hazırlanır","Cum — Soru: sipariş kaç gün önceden?","Cmt — Hafta sonu kampanyası","Paz — Ekiple tanışma"],"$h":{"title":"2blkr1","lines":"1u10bf1"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Pazartesi gönderisini gör","$h":{"label":"1mdq17n"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Pazartesi, 10:00 · Instagram ve Telegram"],"$h":{"messages":"mtixtb"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Fıstıklı pasta geldi","lines":["Hafif krema, çıtır fıstık ve bir tutam tuz — yeni pastamız bu haftadan itibaren vitrinde.","Bütün pasta siparişi 1 gün önceden alınır.","Görsel fikri: kesilmiş dilim, yandan, gün ışığı"],"$h":{"title":"rbg3og","lines":"k01ee0"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Onayla","$h":{"label":"sbgifj"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Daha kısa yap","$h":{"label":"1ow9yuy"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Kısa sürüm:"],"$h":{"messages":"1nd4hen"}}'),
  '$.demo.nodes[2].card.i18n.tr', json('{"title":"Fıstıklı pasta geldi","lines":["Fıstık, krema ve çıtır katman. Bu haftadan itibaren vitrinde — bütün pastayı 1 gün önceden sipariş edin."],"$h":{"title":"rbg3og","lines":"f48ku9"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Onayla","$h":{"label":"sbgifj"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Onaylandı. Gönderi pazartesi 10:00’da kanalda yayınlanacak, Instagram metni aynı saatte size gelecek."],"$h":{"messages":"1b4yc6r"}}'),
  '$.demo.nodes[3].owner.i18n.tr', json('{"title":"İçerik takvimi","lines":["Pzt 10:00 — Fıstıklı pasta · onaylandı","Kalan 4 gönderi onay bekliyor","Notion’da güncellendi"],"$h":{"title":"1u65c2r","lines":"10rki2v"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Kalanları da onayla","$h":{"label":"l285jw"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["5 gönderinin tümü onaylandı. Sonraki plan — gelecek pazartesi."],"$h":{"messages":"t81271"}}'),
  '$.demo.nodes[4].owner.i18n.tr', json('{"title":"Hafta planı hazır","lines":["5/5 gönderi onaylandı","Kanal: otomatik · Instagram: hatırlatmayla"],"$h":{"title":"f4r1oz","lines":"eoh0pj"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Tanışma","text":"İşletmenizi, ürünleri, müşterileri ve üslubunuzu bir kez kaydederiz.","$h":{"title":"bo6q0z","text":"ys9i1k"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Plan","text":"Her pazartesi AI haftalık planı hazırlar.","$h":{"title":"r87q59","text":"10uyudl"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Onay","text":"Siz her gönderiyi Telegram’da onaylar veya yeniden yazdırırsınız.","$h":{"title":"1i2cbx7","text":"1vuz6o4"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Takvim","text":"Onaylanan gönderiler içerik takvimine düşer.","$h":{"title":"1ygfkav","text":"pa9nop"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Yayın","text":"Belirlenen saatte gönderi kanalda yayınlanır, Instagram metni size gelir.","$h":{"title":"33jxtu","text":"yvi0ad"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Gönderi yazmaya her gün zaman gider","after":"Haftalık plan tek seferde onaylanır","$h":{"before":"1za5ah","after":"s9l92p"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Sayfa haftalarca sessiz kalır","after":"Gönderiler plana göre düzenli çıkar","$h":{"before":"6mrz7j","after":"fps7xx"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Fikir bulmak zor","after":"Her hafta sezona ve ürüne uygun fikirler hazır","$h":{"before":"urcndg","after":"1sa5ytv"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Metinler “robot gibi” olmaz mı?","a":"Başlangıçta üslubunuzu ayarlarız ve en iyi gönderilerinizi örnek olarak veririz. Her gönderiyi yine de siz onaylarsınız.","$h":{"q":"1p5qwla","a":"s95aka"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Gönderileri kendisi mi paylaşır?","a":"Telegram kanalında otomatik olarak paylaşabilir. Instagram için ise hazır metin ve görsel fikri yayın saatinde size gelir.","$h":{"q":"g92u0d","a":"h8nkby"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Görsel de hazırlar mı?","a":"Her gönderi için net bir görsel fikri yazar; gerekirse AI ile görsel oluşturmayı da bağlarız.","$h":{"q":"1azz8i2","a":"15opadm"}}'))
WHERE slug = 'kontent-reja'
  AND json_array_length(data, '$.demo.nodes') = 5
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 3
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Kurs kayıt ve ödeme sitesi","summary":"Öğrenci kurs programını ve fiyatını görüp ödeme yapar. Ödeme onaylanınca bot ona kapalı Telegram kanalına giriş bağlantısını gönderir.","description":"Çevrimiçi kurs veya maraton için hazır bir satış sistemi. Sayfada kurs programı, eğitmen ve tarifeler yer alır. Öğrenci ödeme yaptığında sistem ödemeyi kendisi onaylar ve Telegram botu aracılığıyla kapalı kanala veya gruba tek kullanımlık bağlantı verir. Abonelik süresi dolmadan önce hatırlatır, ödemeyenleri kanaldan çıkarır.","purpose":"Ödeme dekontlarını elle kontrol etmekten ve öğrencileri kanala tek tek eklemekten kurtulmak.","features":["Kurs sayfası: program, eğitmen, tarifeler, soru-cevap","Payme ve Click ile ödeme","Ödemeden sonra kapalı kanala veya gruba tek kullanımlık bağlantı","Bağlantı tek kişi için, bir kez çalışır","Aylık abonelikte süre hatırlatması ve otomatik çıkarma","Promosyon kodu ve erken kayıt fiyatı","Öğrenci listesi ve ödeme kayıtları"],"platforms":["Web sitesi","Telegram botu"],"problem":"Kurs duyurulduğunda özel mesajlar dolup taşar: kart numarası gönderilir, dekont fotoğrafı beklenir, sonra her öğrenci kanala elle eklenir. Biri bağlantıyı arkadaşına iletir, bir başkası aboneliği ödemeden kanalda kalır.","customerView":["Kurs hakkında ayrıntılı sayfa","Kartla birkaç tıklamada ödeme","Ödemeden hemen sonra kanala giriş","Abonelik süresi hakkında hatırlatma"],"ownerView":["Her ödeme ve yeni öğrenci hakkında bildirim","Öğrenci ve tarife listesi","Süresi dolmak üzere olan abonelikler","Promosyon kodlarının sonucu"],"fit":["Çevrimiçi kurs eğitmenleri","Uzmanlar ve blog yazarları","Maratonlar","Kapalı kulüpler ve topluluklar","Eğitim merkezlerinin çevrimiçi grupları"],"$h":{"name":"36zl48","summary":"lwiw50","description":"1ezdlj6","purpose":"atm7lp","features":"13t0yt6","platforms":"1bz0o38","problem":"1b7e1bd","customerView":"5w7wqw","ownerView":"16t76zw","fit":"1v229rh"}}'),
  '$.demo.i18n.tr', json('{"bot":"Mohir akademiya","$h":{"bot":"21jjwo"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Merhaba! Burası “Mobil fotoğrafçılık” kursunun botu. Tarifeyi seçin:"],"$h":{"messages":"x1zwny"}}'),
  '$.demo.nodes[0].card.i18n.tr', json('{"title":"Tarifeler","lines":["Standart — 390 000 UZS · 6 hafta","Mentorlu — 690 000 UZS · 6 hafta + çalışma analizi"],"$h":{"title":"i6548q","lines":"11fakdn"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Standart","$h":{"label":"1um6988"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Promosyon kodum var","$h":{"label":"nwu4r3"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["“KUZ10” promosyon kodu kabul edildi: −%10. Standart tarife — 351 000 UZS."],"$h":{"messages":"udfbec"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Ödemeye geç","$h":{"label":"ntflog"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Ödeme: 390 000 UZS."],"$h":{"messages":"1tzsjwi"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Click ile","$h":{"label":"cdpig9"}}'),
  '$.demo.nodes[2].buttons[1].i18n.tr', json('{"label":"Payme ile","$h":{"label":"k2t2x9"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Ödeme: 351 000 UZS."],"$h":{"messages":"13sk9w1"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Click ile","$h":{"label":"cdpig9"}}'),
  '$.demo.nodes[3].buttons[1].i18n.tr', json('{"label":"Payme ile","$h":{"label":"k2t2x9"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Ödeme onaylandı. Hoş geldiniz, Mohira!","Kapalı kanala giriş bağlantınız — yalnızca sizin içindir ve bir kez çalışır."],"$h":{"messages":"9cj6ni"}}'),
  '$.demo.nodes[4].card.i18n.tr', json('{"title":"Kanala giriş","lines":["“Mobil fotoğrafçılık” · 5. dönem","Dersler: pazartesi ve perşembe, 20:00"],"$h":{"title":"uibwy2","lines":"151z9gt"}}'),
  '$.demo.nodes[4].owner.i18n.tr', json('{"title":"Yeni öğrenci","lines":["Mohira S. · Standart · 390 000 UZS","Click · kanala eklendi","5. dönemde toplam 47 öğrenci"],"$h":{"title":"1izpnlo","lines":"1chgrqd"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Kursun bitmesine 3 gün kala","$h":{"label":"17dusmz"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Ödeme onaylandı. Hoş geldiniz, Mohira!","Kapalı kanala giriş bağlantınız — yalnızca sizin içindir ve bir kez çalışır."],"$h":{"messages":"9cj6ni"}}'),
  '$.demo.nodes[5].card.i18n.tr', json('{"title":"Kanala giriş","lines":["“Mobil fotoğrafçılık” · 5. dönem","Dersler: pazartesi ve perşembe, 20:00"],"$h":{"title":"uibwy2","lines":"151z9gt"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"Yeni öğrenci","lines":["Mohira S. · Standart · 351 000 UZS","Promosyon kodu: KUZ10 · kanala eklendi","5. dönemde toplam 47 öğrenci"],"$h":{"title":"1izpnlo","lines":"10qhvv8"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Kursun bitmesine 3 gün kala","$h":{"label":"17dusmz"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Kursunuz 3 gün sonra bitiyor. Devamı — “Mobil fotoğrafçılık 2” — 15 Aralık’ta başlıyor. Önceden kaydolanlara −%15."],"$h":{"messages":"1hssudh"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Kaydolacağım","$h":{"label":"flli1l"}}'),
  '$.demo.nodes[6].buttons[1].i18n.tr', json('{"label":"Şimdilik hayır","$h":{"label":"i65sc4"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Harika! 2. dönemde sizin için yer ayrıldı, ödeme bağlantısı 1 Aralık’ta gelecek."],"$h":{"messages":"mmz0pb"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Ön kayıt: 2. dönem","lines":["Mohira S. · −%15","2. döneme toplam 12 kişi"],"$h":{"title":"9es1cd","lines":"1iwsf7p"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Anlaşıldı. Kursu bitirdiğiniz için tebrikler! Kanal 3 gün sonra kapanacak — materyalleri kaydetmeyi unutmayın."],"$h":{"messages":"1qi8fp2"}}'),
  '$.demo.nodes[8].owner.i18n.tr', json('{"title":"Abonelik sona eriyor","lines":["Mohira S. · 3 gün sonra kanaldan çıkarılacak"],"$h":{"title":"1xzzx5v","lines":"weod26"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Sayfa","text":"Kurs programı, tarifeler ve eğitmen hakkında bir site sayfası hazırlarız.","$h":{"title":"13kia0b","text":"1lbs20j"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Ödeme","text":"Öğrenci tarifeyi seçip Payme veya Click ile öder.","$h":{"title":"1670rih","text":"19mw6m1"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Onay","text":"Ödeme sistemi ödemeyi otomatik olarak onaylar.","$h":{"title":"1i2cbx7","text":"2eacln"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Giriş","text":"Bot öğrenciye tek kullanımlık bağlantı verir ve onu kanala ekler.","$h":{"title":"i5vy3v","text":"ettp3y"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Süre","text":"Aylık abonelikte süre dolmadan önce hatırlatma, ödenmezse — kanaldan çıkarma.","$h":{"title":"j9u6pu","text":"kmsmx9"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Kart numarası ve dekont fotoğrafıyla ödeme","after":"Payme veya Click — ödeme kendiliğinden onaylanır","$h":{"before":"b8bpwr","after":"sc8mti"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Her öğrenci kanala elle eklenir","after":"Bot ödemeden hemen sonra ekler","$h":{"before":"trb0o1","after":"13e60ka"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Bağlantı arkadaşlara yayılır","after":"Her bağlantı tek kişiye, tek sefer","$h":{"before":"1tsr2r0","after":"sufmu6"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Ödemeyenler kanalda kalır","after":"Süre dolunca bot otomatik olarak çıkarır","$h":{"before":"19ucpk","after":"1bz8ve0"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Kurs sitenin kendisinde mi yapılır?","a":"Dersler her zamanki gibi kapalı Telegram kanalında veya grubunda yapılır. Site satış ve ödeme içindir, bot ise giriş ve abonelikten sorumludur.","$h":{"q":"fu6eak","a":"1jp8g7t"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Taksitle ödenebilir mi?","a":"Evet, aylık abonelik veya birkaç parçaya bölünmüş ödeme yapılabilir — bot her parçanın süresini takip eder.","$h":{"q":"b0acqu","a":"isv6bs"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Mevcut kanalıma bağlanabilir mi?","a":"Evet, botu mevcut kanalınıza yönetici olarak ekleriz, öğrenci listesi korunur.","$h":{"q":"sgkgi4","a":"177birz"}}'))
WHERE slug = 'kurs-sayti'
  AND json_array_length(data, '$.demo.nodes') = 9
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 2
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Sesli sipariş botu","summary":"Müşterinin sesli mesajından ürünü, miktarı ve adresi ayıklar. Müşteri onayladıktan sonra sipariş tabloya veya müşteri yönetim sistemine yazılır.","description":"Birçok müşteri yazmak yerine konuşmayı tercih eder. Bot sesli mesajı metne çevirir, içinden ürünü, miktarı, adresi ve saati ayıklayıp düzenli bir kartta toplar. Müşteri tek düğmeyle onaylar, sipariş de tabloya veya CRM’e düşer. Özbekçe, Rusça ve karışık konuşmayı anlar.","purpose":"Sesli mesajları dinleyip elle yeniden yazmaya giden zamanı ortadan kaldırmak.","features":["Sesli mesajı metne çevirme — Özbekçe, Rusça ve karışık konuşma","Ürün, miktar, adres ve saati ayıklama","Anlaşılmayan yeri müşteriye tekrar sorma","Müşteriye onaylama ve düzeltme düğmeleri","Google Sheets, amoCRM veya Bitrix24’e yazma","Temsilciye metin ve asıl ses kaydı birlikte"],"platforms":["Telegram botu","AI"],"problem":"Müşteri bir dakikalık sesli mesaj gönderir: “Merhaba, şu dün aldığım şeyden…”. Temsilci onu dinler, tekrar dinler, sonra elle yazar. Gün sonunda onlarca sesli mesaj birikir — bazıları dinlenmeden kalır.","customerView":["Her zamanki gibi sesli mesaj gönderme","Anlaşılan siparişin net kartı","Onaylama veya düzeltme düğmesi"],"ownerView":["Hazır sipariş kartı — dinlemek gerekmez","Gerekirse asıl sesli mesaj","Tabloda veya CRM’de yeni satır"],"fit":["Su ve gaz dağıtıcıları","İnşaat malzemeleri mağazaları","Toptan ticaret","Tadilat hizmetleri","Eczaneler","Küçük üretim"],"$h":{"name":"eztxhv","summary":"uf3t19","description":"rcyo6q","purpose":"m2x9ez","features":"tiiav3","platforms":"1b4w6f5","problem":"1j83i6j","customerView":"ivqaod","ownerView":"1wylnm","fit":"1hqtlvz"}}'),
  '$.demo.i18n.tr', json('{"bot":"Musaffo su","$h":{"bot":"1rb9ixi"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Musaffo su. Siparişinizi yazın veya sesli mesaj gönderin."],"$h":{"messages":"1rix9zk"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Sesli mesaj gönder · 0:18","$h":{"label":"19i5pbr"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Sesli mesajınız:\n“Merhaba, yarın sabah iki büyük su getirin, boşlarını geri vereceğim. Adres aynı — Qoratosh 15, üçüncü kat.”","Siparişinizi şöyle anladım:"],"$h":{"messages":"1eafkk4"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Sipariş","lines":["Su 19 l — 2 adet","Boş damacana iade edilecek — 2 adet","Adres: Qoratosh 15, 3. kat","Saat: yarın, 9:00–12:00","Toplam: 36 000 UZS"],"$h":{"title":"1543qta","lines":"sfjvlk"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Doğru","$h":{"label":"k8auri"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Düzelt","$h":{"label":"aj65z3"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Neyi değiştirelim?"],"$h":{"messages":"1bts5cz"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"3 adet olsun","$h":{"label":"1n5v80d"}}'),
  '$.demo.nodes[2].buttons[1].i18n.tr', json('{"label":"Akşam getirin","$h":{"label":"12mw2yk"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Alındı! Kurye yarın 9:00–12:00 arasında gelecek."],"$h":{"messages":"1fnvjkj"}}'),
  '$.demo.nodes[3].owner.i18n.tr', json('{"title":"Yeni sipariş (sesten)","lines":["Qoratosh 15, 3. kat · yarın 9–12","Su 19 l × 2 · damacana iade","Google Sheets’e yazıldı · asıl ses eklendi"],"$h":{"title":"156l6j4","lines":"1dbt95p"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Güncellendi: 3 adet, toplam 54 000 UZS. Kurye yarın 9:00–12:00 arasında gelecek."],"$h":{"messages":"1rel563"}}'),
  '$.demo.nodes[4].owner.i18n.tr', json('{"title":"Yeni sipariş (sesten)","lines":["Qoratosh 15, 3. kat · yarın 9–12","Su 19 l × 3 · 2 damacana iade","Müşteri miktarı kendisi düzeltti"],"$h":{"title":"156l6j4","lines":"1u6maux"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Güncellendi: yarın 17:00–20:00. Kurye bu aralıkta gelecek."],"$h":{"messages":"cty0w5"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"Yeni sipariş (sesten)","lines":["Qoratosh 15, 3. kat · yarın 17–20","Su 19 l × 2 · damacana iade","Müşteri saati kendisi düzeltti"],"$h":{"title":"156l6j4","lines":"1x6ekf0"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Sesli mesaj","text":"Müşteri bota her zamanki gibi konuşarak mesaj gönderir.","$h":{"title":"1rjy5bu","text":"2v9s8z"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Metin","text":"AI sesi metne çevirir.","$h":{"title":"n56ufd","text":"187dttq"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Ayıklama","text":"Metinden ürün, miktar, adres ve saat ayıklanır.","$h":{"title":"1gxld7r","text":"1tcrkmk"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Onay","text":"Müşteriye hazır kart gider; “Doğru” veya “Düzelt” düğmesine basar.","$h":{"title":"1i2cbx7","text":"jevq8x"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Kayıt","text":"Onaylanan sipariş tabloya veya CRM’e düşer, temsilciye bildirim gider.","$h":{"title":"i5om63","text":"1v0bwid"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Her sesli mesaj dinlenip elle yazılır","after":"Sipariş hazır bir kart olarak gelir","$h":{"before":"14ihf61","after":"6mfqxb"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Miktar veya adres yanlış duyulur","after":"Müşteri kartı görüp kendisi onaylar","$h":{"before":"k0y1o8","after":"1j98vis"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Sesli mesajlar dinlenmeden kalır","after":"Her biri tabloda ayrı bir satır","$h":{"before":"1bkgowt","after":"3tdn2s"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Şiveyi veya karışık konuşmayı anlar mı?","a":"Özbekçe, Rusça ve karışık konuşmayı iyi anlar. Anlaşılmayan bir yer olursa tahmin yürütmez — müşteriye sorarak netleştirir.","$h":{"q":"zg50o1","a":"1b1h80g"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Müşteri kartı onaylamazsa ne olur?","a":"“Düzelt” düğmesi var: müşteri değişikliği yazar veya söyler, kart güncellenir.","$h":{"q":"16vn1ui","a":"f6p28j"}}'),
  '$.faq[2].i18n.tr', json('{"q":"AI için ne kadar ödenir?","a":"Sesi metne çevirme ve analiz tüketimi dakikaya göre ayrıca hesaplanır; aylık tahmini tüketimi önceden bildiririz.","$h":{"q":"1lr86sl","a":"1t7uuux"}}'))
WHERE slug = 'ovozdan-buyurtma'
  AND json_array_length(data, '$.demo.nodes') = 6
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 2
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 3
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Sado","summary":"Sesle yazı yazma programı. Alt tuşuna basıp konuşun: tuşu bıraktığınızda Sado söylediklerinizi imlecin bulunduğu yere metin olarak yazar.","description":"Sado — herhangi bir Windows programında sesle yazmak için bir program. Alt tuşunu basılı tutarak konuşursunuz, bıraktığınızda metin imlecin bulunduğu yere yazılır: kelimesi kelimesine (Exact), temizlenmiş (Clean) veya AI asistanı için hazır görev (Prompt) biçiminde. Özbekçe, Rusça ve İngilizceyi, hatta karışık konuşmayı bile anlar.","purpose":"Düşünceyi klavyede yazmaktan daha hızlı yazıya dökmek ve AI asistanlarına net, düzenli görev vermeyi kolaylaştırmak.","features":["Herhangi bir programda Alt tuşuyla konuşarak yazma","Exact, Clean ve Prompt modları","Özbekçe, Rusça ve İngilizce","Ücretsiz tarife: ayda 30 dakika","Geçmiş, bilgisayarda şifreli olarak saklanır"],"platforms":["Windows 10 ve 11","macOS — çok yakında"],"$h":{"name":"awo4bc","summary":"1hrtfp","description":"1f1nsf0","purpose":"qx8543","features":"oks5gu","platforms":"1xg5ya5"}}'))
WHERE slug = 'ovozdan-matnga';

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Telegram mağazası","summary":"Müşteri Telegram içinde ürün seçer, sepete ekler ve sipariş verir. Siz siparişleri, ödemeleri ve ürün stoğunu yönetirsiniz.","description":"Ürünlerinizi Telegram içinde satmanız için bir mağaza geliştiriyoruz. Müşteri görselleri ve fiyatları görür, istediği ürünleri sepete ekler, teslimat adresini girer ve ödeme yöntemini seçer. Siz ürün eklemek, fiyatları güncellemek ve siparişleri yönetmek için ayrı bir yönetim sayfası kullanırsınız. Yeni sipariş geldiğinde Telegram üzerinden bildirim alırsınız.","purpose":"Müşterinin fiyat sormak için yazışmakla uğraşmadan ürünü kendisi seçip sipariş vermesi.","features":["Kategori, filtre ve aramalı katalog","Sepet, teslimat veya gel-al seçimi","Payme, Click veya nakit ödeme","Sipariş durumu: alındı, hazırlanıyor, yolda","Sepette kalan ürün için tek seferlik hatırlatma","Sepete uygun ek ürün önerisi","Tükenen ürün için “gelince haber ver” listesi","Ürünü, fiyatı ve stoğu telefondan değiştirme","Günlük satış özeti Telegram’a"],"platforms":["Telegram Mini App","Telegram botu"],"problem":"Ürünler Instagram’da, sorular DM’de, siparişler defterde. Her müşteriye fiyatı, bedeni ve teslimatı ayrı ayrı yazıp anlatmak gerekir. Gece gelen soru sabaha kadar yanıtsız kalır ve müşteri başka yerden alışveriş yapar.","customerView":["Görsel, fiyat ve bedenlerle katalog","Birkaç tıklamada sipariş ve ödeme","Sipariş durumu hakkında bildirimler","Önceki siparişlerin geçmişi"],"ownerView":["Her yeni sipariş — içeriği, tutarı ve adresiyle birlikte","Ödendi mi, ödenmedi mi","Günlük ve aylık satış özeti","Tükenmek üzere olan ürünlerin listesi"],"fit":["Giyim ve ayakkabı","Kozmetik","Çiçek ve hediyeler","Telefon aksesuarları","Ev eşyaları","El emeği ürünler"],"$h":{"name":"1jr7nvv","summary":"1doe3p","description":"1qpf171","purpose":"1qvcbhd","features":"byh5yw","platforms":"1byvv3s","problem":"1t6yuyn","customerView":"5t799f","ownerView":"b810qb","fit":"zka0n9"}}'),
  '$.demo.i18n.tr', json('{"bot":"Nafis butik","$h":{"bot":"1sg6rfd"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Nafis butiğe hoş geldiniz! Bugün ne arıyorsunuz?"],"$h":{"messages":"4wlqmr"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Elbiseler","$h":{"label":"f9mw3b"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Çantalar","$h":{"label":"1kydp33"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Çantaların yeni koleksiyonu yarın geliyor — 12 model. Gelir gelmez size haber vereyim mi?"],"$h":{"messages":"3yv8ld"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Evet, haber verin","$h":{"label":"mdii0h"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Elbiselere bakacağım","$h":{"label":"4eoq37"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Tamam, yeni çantalar gelir gelmez yazarım."],"$h":{"messages":"d4b8dl"}}'),
  '$.demo.nodes[2].owner.i18n.tr', json('{"title":"Bekleme listesi: çantalar","lines":["+1 müşteri · toplam 9 kişi","Ürün geldiğinde hepsine bildirim gider"],"$h":{"title":"1dibesf","lines":"16qy8uh"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Elbiselere bakacağım","$h":{"label":"4eoq37"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Elbiseler: 24 model. En çok tercih edileni:"],"$h":{"messages":"1ggj718"}}'),
  '$.demo.nodes[3].card.i18n.tr', json('{"title":"Yazlık keten elbise","lines":["Renk: süt beyazı, zeytin","Beden: S, M, L","Fiyat: 289 000 UZS"],"$h":{"title":"1p04by9","lines":"d5lrrr"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"M bedeni sepete ekle","$h":{"label":"1t6hm3i"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Elbise sepette. Çoğu kişi yanına ipek eşarp da alıyor:"],"$h":{"messages":"1vuaprq"}}'),
  '$.demo.nodes[4].card.i18n.tr', json('{"title":"İpek eşarp","lines":["Fiyat: 89 000 UZS"],"$h":{"title":"1m1opmz","lines":"wspr2i"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Eşarbı da ekle","$h":{"label":"1vrl7te"}}'),
  '$.demo.nodes[4].buttons[1].i18n.tr', json('{"label":"Yalnızca elbise","$h":{"label":"nyup9d"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Toplam: 289 000 UZS. Taşkent içinde teslimat ücretsiz.","Nasıl ödeyeceksiniz?"],"$h":{"messages":"173qqnh"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Payme","$h":{"label":"1h9b2j"}}'),
  '$.demo.nodes[5].buttons[1].i18n.tr', json('{"label":"Click","$h":{"label":"m8sun"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Toplam: 378 000 UZS. Taşkent içinde teslimat ücretsiz.","Nasıl ödeyeceksiniz?"],"$h":{"messages":"13xwrse"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Payme","$h":{"label":"1h9b2j"}}'),
  '$.demo.nodes[6].buttons[1].i18n.tr', json('{"label":"Click","$h":{"label":"m8sun"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Ödeme alındı. Sipariş №1043 hazırlanıyor — kurye yola çıktığında haber veririm."],"$h":{"messages":"dl4gih"}}'),
  '$.demo.nodes[7].card.i18n.tr', json('{"title":"Sipariş №1043","lines":["Keten elbise, M — 289 000","Toplam: 289 000 UZS · ödendi","Durum: hazırlanıyor"],"$h":{"title":"181zod4","lines":"1ygknxz"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Yeni sipariş №1043","lines":["Keten elbise, M — 1 adet","289 000 UZS · ödendi","Adres: Yunusobod, 4. blok"],"$h":{"title":"qwq9kg","lines":"1enycbf"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Ödeme alındı. Sipariş №1043 hazırlanıyor — kurye yola çıktığında haber veririm."],"$h":{"messages":"dl4gih"}}'),
  '$.demo.nodes[8].card.i18n.tr', json('{"title":"Sipariş №1043","lines":["Keten elbise, M — 289 000","İpek eşarp — 89 000","Toplam: 378 000 UZS · ödendi"],"$h":{"title":"181zod4","lines":"1o8d2nf"}}'),
  '$.demo.nodes[8].owner.i18n.tr', json('{"title":"Yeni sipariş №1043","lines":["Keten elbise M + ipek eşarp","378 000 UZS · ödendi","Adres: Yunusobod, 4. blok"],"$h":{"title":"qwq9kg","lines":"1jvgey2"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Katalog","text":"Ürünleri, fiyatları, görselleri ve stoğu yükleriz — Excel’den aktarmak da mümkün.","$h":{"title":"1nbvlsg","text":"qj6zga"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Müşteri seçer","text":"Bot düğmesine basarak mağazayı açar, filtreyle arar, sepete ekler.","$h":{"title":"10d84ua","text":"jjz8aq"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Ödeme","text":"Payme veya Click ile öder ya da nakit ödemeyi seçer.","$h":{"title":"1670rih","text":"sn85l8"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Size bildirim","text":"Sipariş; içeriği, adresi ve ödeme durumuyla birlikte Telegram’a gelir.","$h":{"title":"1sjk88d","text":"1yci8v5"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Durum","text":"Durumu tek düğmeyle değiştirirsiniz, müşteriye otomatik bildirim gider.","$h":{"title":"1wiix2x","text":"immrnm"}}'),
  '$.steps[5].i18n.tr', json('{"title":"Tamamlanmamış sipariş hatırlatması","text":"Sepetini bırakıp giden müşteriye daha sonra tek bir nazik hatırlatma gider.","$h":{"title":"cb37n3","text":"1wxv9gs"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Her müşteriye fiyatı DM’de ayrı ayrı yazarsınız","after":"Müşteri fiyatı katalogda kendisi görür","$h":{"before":"1qo2pii","after":"cl0y9u"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Sipariş deftere yazılır","after":"Sipariş, içeriği ve adresiyle otomatik kaydedilir","$h":{"before":"1emymm9","after":"d301gx"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Ödeme, dekont fotoğrafıyla kontrol edilir","after":"Payme veya Click ödemesi kendiliğinden onaylanır","$h":{"before":"11e2vdz","after":"5ov6mn"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Sepeti bırakıp giden müşteri unutulur","after":"Ona zamanında hatırlatma gider","$h":{"before":"y4m9us","after":"1c9msin"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Mini App ile normal botun farkı nedir?","a":"Normal botta ürün, düğmeler ve mesajlar aracılığıyla seçilir. Mini App ise Telegram içinde açılan tam bir sayfadır: görselli katalog, filtre ve sepetle. Ürün çoksa Mini App daha kullanışlıdır.","$h":{"q":"hfwv6u","a":"1ke1gn"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Payme veya Click’e bağlanmak için ne gerekir?","a":"Ödeme sisteminde satıcı (merchant) hesabı gerekir. Açılmasına yardımcı oluruz; önce test modunda kontrol eder, sonra canlıya bağlarız.","$h":{"q":"1h327tb","a":"fbxva9"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Ürünleri kendim ekleyebilir miyim?","a":"Evet, yönetim paneli veya botun yönetici komutları aracılığıyla ürünü, fiyatı ve stoğu telefonunuzdan değiştirirsiniz.","$h":{"q":"1kj4wq","a":"15ved3n"}}'))
WHERE slug = 'peshtaxta'
  AND json_array_length(data, '$.demo.nodes') = 9
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 2
  AND json_array_length(data, '$.steps') = 6
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Randevu botu","summary":"Müşteri hizmeti, uzmanı ve kendine uygun saati seçer. Bot randevu saatini hatırlatır, siz de randevu takvimini görürsünüz.","description":"Salon, klinik veya eğitim merkezi için randevu botu. Müşteri yalnızca boş saatleri görür, birkaç tıklamayla randevu alır, saatini erteler veya iptal eder. Bot ziyaretten önce hatırlatır. Siz ve uzmanlar günlük takvimi Telegram’da veya Google Sheets’te görürsünüz.","purpose":"Telefonla randevu almayı, aynı saate iki müşterinin yazılmasını ve gelmeyen müşterileri azaltmak.","features":["Hizmet, uzman ve boş saat seçimi","Yalnızca gerçekten boş saatler görünür","Saati erteleme veya iptal etme tek düğmeyle","Ziyaretten bir gün ve 2 saat önce hatırlatma","Her uzmana kendi günlük takvimi","Google Sheets bağlantısı","Ziyaretten sonra değerlendirme isteme"],"platforms":["Telegram botu","Google Sheets"],"problem":"Yönetici gün boyu telefonda: kim ne zaman gelecek, hangi usta boş. Bazen iki müşteri aynı saate yazılır, bazıları ise gelmez ve o saat boşa gider.","customerView":["Boş saatlerin listesi","Randevu onayı ve adres","Ziyaret öncesi hatırlatma","Saati erteleme ve iptal düğmeleri"],"ownerView":["Yeni bir müşteri randevu aldığında bildirim alırsınız","Uzmanlara göre günlük takvim","İptal edilen ve ertelenen saatler","Google Sheets’teki tam liste"],"fit":["Güzellik salonları","Berberler","Diş hekimliği ve klinikler","Özel öğretmenler","Oto servisler","Psikolog ve danışmanlar"],"$h":{"name":"1tvxfud","summary":"cdmy41","description":"scewk1","purpose":"1gte1ze","features":"147k785","platforms":"dxqxp2","problem":"weho89","customerView":"14aieza","ownerView":"zqba7b","fit":"1vnxjv"}}'),
  '$.demo.i18n.tr', json('{"bot":"Lola salonu","$h":{"bot":"1tuv3px"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Merhaba! Lola güzellik salonuna hoş geldiniz. Hangi hizmet için randevu almak istersiniz?"],"$h":{"messages":"1hxwtyw"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Manikür randevusu al","$h":{"label":"766m7a"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Fiyatları gör","$h":{"label":"1spaph4"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Fiyatlar:"],"$h":{"messages":"198nprl"}}'),
  '$.demo.nodes[1].card.i18n.tr', json('{"title":"Hizmetler","lines":["Manikür — 120 000 UZS · 60 dk","Saç şekillendirme — 180 000 UZS · 90 dk","Kirpik — 150 000 UZS · 75 dk"],"$h":{"title":"1fwcca1","lines":"10l38jq"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Manikür randevusu al","$h":{"label":"766m7a"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Ustayı seçin:"],"$h":{"messages":"1f37pz8"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Madina","$h":{"label":"aqu3r9"}}'),
  '$.demo.nodes[2].buttons[1].i18n.tr', json('{"label":"Herhangi bir usta, en yakın boş saat","$h":{"label":"crylef"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Yarın Madina’nın boş saatleri: 11:00 ve 15:30. Diğer saatler dolu."],"$h":{"messages":"1iw38yn"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"15:30’a randevu al","$h":{"label":"1tk6419"}}'),
  '$.demo.nodes[3].buttons[1].i18n.tr', json('{"label":"Başka bir gün","$h":{"label":"16kx78h"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["22 Kasım tamamen dolu. 23 Kasım’da yalnızca 18:30 boş. Yarınki 15:30’u ayırayım mı?"],"$h":{"messages":"1k6wttg"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Evet, yarın 15:30","$h":{"label":"1f163cd"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Randevunuz alındı! Yarın 15:30’da bekliyoruz. Adres: Mirobod, Afrosiyob caddesi 12."],"$h":{"messages":"1m4nap7"}}'),
  '$.demo.nodes[5].card.i18n.tr', json('{"title":"Randevu","lines":["Manikür · usta Madina","Yarın, 15:30","Fiyat: 120 000 UZS"],"$h":{"title":"1db8j84","lines":"rgvqe7"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"Yeni randevu","lines":["Yarın 15:30 · Madina","Manikür · müşteri: Nilufar","Google Sheets’te güncellendi"],"$h":{"title":"gqjpg6","lines":"1nnjq7v"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Hatırlatma nasıl gelir?","$h":{"label":"93b6rz"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Ziyaretten 2 saat önce şöyle bir mesaj gelir:","Bugün 15:30’da manikür randevunuz var. Gelecek misiniz?"],"$h":{"messages":"rb4ouq"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Evet, geleceğim","$h":{"label":"391l70"}}'),
  '$.demo.nodes[6].buttons[1].i18n.tr', json('{"label":"Saati ertele","$h":{"label":"1gk32cq"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Bekliyoruz! Gecikecekseniz buraya yazın."],"$h":{"messages":"gt27tu"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Ziyaret onaylandı","lines":["Nilufar · bugün 15:30 · Madina"],"$h":{"title":"1fn18yo","lines":"yls81u"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Bugün Madina’da 17:00 ve 18:30 boş. Hangisi uygun?"],"$h":{"messages":"dgrlsy"}}'),
  '$.demo.nodes[8].buttons[0].i18n.tr', json('{"label":"17:00","$h":{"label":"15z30l5"}}'),
  '$.demo.nodes[8].buttons[1].i18n.tr', json('{"label":"18:30","$h":{"label":"1l7drih"}}'),
  '$.demo.nodes[9].i18n.tr', json('{"messages":["Randevunuz 17:00’ye alındı. Bekliyoruz!"],"$h":{"messages":"wja56k"}}'),
  '$.demo.nodes[9].owner.i18n.tr', json('{"title":"Saat ertelendi","lines":["Nilufar: 15:30 → 17:00","15:30 diğer müşterilere açıldı"],"$h":{"title":"j3gpmd","lines":"7tnoo0"}}'),
  '$.demo.nodes[10].i18n.tr', json('{"messages":["Randevunuz 18:30’a alındı. Bekliyoruz!"],"$h":{"messages":"1xq62kc"}}'),
  '$.demo.nodes[10].owner.i18n.tr', json('{"title":"Saat ertelendi","lines":["Nilufar: 15:30 → 18:30","15:30 diğer müşterilere açıldı"],"$h":{"title":"j3gpmd","lines":"12zyetc"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Takvim","text":"Hizmetleri, sürelerini, uzmanları ve çalışma saatlerini gireriz.","$h":{"title":"1ezybbz","text":"z77u8x"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Müşteri seçer","text":"Bot yalnızca boş saatleri gösterir, müşteri kendine uygun olana basar.","$h":{"title":"10d84ua","text":"1o8ywn4"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Onay","text":"Müşteriye randevu onayı, uzmana ise yeni randevu bildirimi gelir.","$h":{"title":"1i2cbx7","text":"1tnxpne"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Hatırlatma","text":"Bir gün ve 2 saat önce bot hatırlatır; müşteri gelemeyecekse saat başkalarına açılır.","$h":{"title":"1q3krf0","text":"1o1xiwo"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Gün başında","text":"Her uzman kendi takvimini, yönetici ise genel takvimi alır.","$h":{"title":"bm1w55","text":"jhfigq"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Randevu yalnızca telefonla alınır","after":"Müşteri istediği zaman kendisi randevu alır","$h":{"before":"15mdc5i","after":"1xjugf1"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Aynı saate iki müşteri yazılır","after":"Dolu saat başkalarına görünmez","$h":{"before":"log4xx","after":"31j1js"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Müşteri unutup gelmez","after":"Bot önceden hatırlatır","$h":{"before":"fg5n1q","after":"cptky2"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"İptal edilen saat boş kalır","after":"Boşalan saat hemen başkalarına açılır","$h":{"before":"1q4b4n3","after":"11g2afu"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Müşteri randevu almak için ne yapmalı?","a":"Yalnızca botu açıp düğmelere basar. Uygulama kurmak veya kayıt olmak gerekmez.","$h":{"q":"1v699kl","a":"gj3i8r"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Her usta kendi takvimini görür mü?","a":"Evet, her uzman yalnızca kendi randevularını alır, yönetici ise hepsini görür.","$h":{"q":"1i87cje","a":"1c2tigi"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Telefonla randevu alanlar da eklenebilir mi?","a":"Evet, yönetici onları bota veya tabloya ekler — saat dolu olur ve botta görünmez.","$h":{"q":"1bkv0ni","a":"1r2t442"}}'))
WHERE slug = 'qabulxona'
  AND json_array_length(data, '$.demo.nodes') = 11
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[8].buttons') = 2
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Müşteriler için AI asistanı","summary":"Hizmetleriniz ve fiyatlarınız hakkındaki soruları yanıtlar. Talebi kaydeder, gerekirse çalışana iletir.","description":"Asistan; fiyatlarınıza, hizmetlerinize ve kurallarınıza dayanarak yanıt verir. Telegram’da veya sitenizdeki sohbet penceresinde çalışır. Müşteri neye ihtiyacı olduğunu, bütçesini ve süresini söylediğinde asistan başvuruyu düzenli bir kart hâlinde temsilciye aktarır. Yanıt vermek için bilgi yeterli değilse soru çalışana yönlendirilir.","purpose":"Müşterinin yanıt beklerken başka yere gitmemesi, temsilcinin de gün boyu aynı soruları yanıtlamak zorunda kalmaması.","features":["Fiyat, hizmet, adres ve çalışma saatleri hakkında yanıt — kendi bilgi bankanızdan","Özbekçe (Latin ve Kiril) ve Rusça","Müşterinin neye ihtiyacı olduğunu belirleme: ihtiyaç, bütçe, süre","Müşterinin adını, talebini ve iletişim bilgilerini çalışana iletme","Zor veya belirsiz soruyu çalışana aktarma","Yanıtları yönetim panelinden düzenleme","Sohbet geçmişi ve en sık sorulan sorular"],"platforms":["Telegram botu","Sitedeki sohbet penceresi"],"problem":"Müşteri gece saat 11’de fiyat sormak için yazar. Sabah temsilci yanıt verene kadar çoktan başka yerden sipariş vermiş olur. Gündüz ise temsilcinin zamanının büyük bölümü “fiyatı ne kadar?”, “adres nerede?” gibi aynı sorulara gider.","customerView":["Sorusuna anında, net yanıt","Fiyatlar ve hizmetler hakkında anlaşılır açıklama","Gerekirse — gerçek bir çalışanla iletişim","Başvurunun alındığına dair onay"],"ownerView":["Her yeni başvuru — ad, ihtiyaç, bütçe ve süreyle birlikte","Asistanın yanıtlayamadığı sorular ayrı","Tüm sohbetlerin geçmişi","En sık sorulan soruların listesi"],"fit":["Eğitim merkezleri","Klinikler","Emlak ofisleri","Tadilat ve inşaat","Çevrimiçi mağazalar","Tur şirketleri"],"$h":{"name":"1g2buya","summary":"1bwwqtf","description":"moa4sa","purpose":"148u1h5","features":"njt0xg","platforms":"34e3q1","problem":"7wdn2o","customerView":"1d9ydbt","ownerView":"dz491n","fit":"c9wgsa"}}'),
  '$.demo.i18n.tr', json('{"bot":"Bilim merkezi","$h":{"bot":"do2pkr"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Merhaba! Ben Bilim eğitim merkezinin asistanıyım. Hangi alan ilginizi çekiyor?"],"$h":{"messages":"1gkqfyo"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"İngilizce","$h":{"label":"44tqs6"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"IT kursları","$h":{"label":"kd0ufe"}}'),
  '$.demo.nodes[0].buttons[2].i18n.tr', json('{"label":"Başka bir soru","$h":{"label":"riijyu"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["İngilizce grupları: başlangıç seviyesinden IELTS’e kadar. Dersler haftada 3 kez, 90’ar dakika.","Aylık ücret — 450 000 UZS. İlk ders ücretsiz."],"$h":{"messages":"j8ym3"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"Ücretsiz derse kaydol","$h":{"label":"ji6dro"}}'),
  '$.demo.nodes[1].buttons[1].i18n.tr', json('{"label":"Neredesiniz?","$h":{"label":"14hzobh"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Chilonzor, 9. mahalle, metro yakınında. Çalışma saatleri: 9:00–20:00, pazar — tatil."],"$h":{"messages":"x8lvfn"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Ücretsiz derse kaydol","$h":{"label":"ji6dro"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["IT alanında: Python, web geliştirme ve bilgisayar okuryazarlığı. Süre 4–6 ay.","Fiyat alana göre ayda 550 000–700 000 UZS."],"$h":{"messages":"1m7k0u6"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Ücretsiz derse kaydol","$h":{"label":"ji6dro"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Sorunuzu yazın — biliyorsam hemen yanıtlarım, bilmiyorsam temsilcimize aktarırım."],"$h":{"messages":"1nqkxyu"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"“Taksitle ödenebilir mi?”","$h":{"label":"1xexcqy"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Bu soruya temsilcimiz net yanıt verecek. Sorunuzu ona ilettim — 15 dakika içinde yazacak."],"$h":{"messages":"1t8swzp"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"Yanıtsız soru → temsilciye","lines":["“Taksitle ödenebilir mi?”","Müşteri: Telegram, 23:14","Bilgi bankasında yanıt yok — çalışan gerekli"],"$h":{"title":"sqsbo4","lines":"yb2zf3"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Ücretsiz derse kaydol","$h":{"label":"ji6dro"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Hangi saat uygun?"],"$h":{"messages":"hpwet5"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Sabah, 9:00–12:00","$h":{"label":"1vjumcj"}}'),
  '$.demo.nodes[6].buttons[1].i18n.tr', json('{"label":"Akşam, 17:00–20:00","$h":{"label":"y4578e"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Telefon numaranızı gönderin — temsilci saati onaylamak için arayacak."],"$h":{"messages":"1p0xqb9"}}'),
  '$.demo.nodes[7].buttons[0].i18n.tr', json('{"label":"Numarayı gönder","$h":{"label":"1j2z213"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Telefon numaranızı gönderin — temsilci saati onaylamak için arayacak."],"$h":{"messages":"1p0xqb9"}}'),
  '$.demo.nodes[8].buttons[0].i18n.tr', json('{"label":"Numarayı gönder","$h":{"label":"1j2z213"}}'),
  '$.demo.nodes[9].i18n.tr', json('{"messages":["Teşekkürler, Dilshod! Ücretsiz derse kaydoldunuz. Temsilci bugün arayıp kesin günü onaylayacak."],"$h":{"messages":"1cjpftn"}}'),
  '$.demo.nodes[9].card.i18n.tr', json('{"title":"Başvuru №248","lines":["Ücretsiz deneme dersi","Uygun saat: sabah","Telefon: +998 90 *** ** 12"],"$h":{"title":"3811x0","lines":"15cmfsk"}}'),
  '$.demo.nodes[9].owner.i18n.tr', json('{"title":"Yeni başvuru №248","lines":["Dilshod · +998 90 *** ** 12","Ücretsiz deneme dersi · sabah","Kaynak: Telegram, 23:16"],"$h":{"title":"tsdbek","lines":"1bz6quo"}}'),
  '$.demo.nodes[10].i18n.tr', json('{"messages":["Teşekkürler, Dilshod! Ücretsiz derse kaydoldunuz. Temsilci bugün arayıp kesin günü onaylayacak."],"$h":{"messages":"1cjpftn"}}'),
  '$.demo.nodes[10].card.i18n.tr', json('{"title":"Başvuru №248","lines":["Ücretsiz deneme dersi","Uygun saat: akşam","Telefon: +998 90 *** ** 12"],"$h":{"title":"3811x0","lines":"o2zxe3"}}'),
  '$.demo.nodes[10].owner.i18n.tr', json('{"title":"Yeni başvuru №248","lines":["Dilshod · +998 90 *** ** 12","Ücretsiz deneme dersi · akşam","Kaynak: Telegram, 23:16"],"$h":{"title":"tsdbek","lines":"1x7uknf"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Bilgiyi toplarız","text":"Fiyatlarınızı, hizmetlerinizi, soru-cevaplarınızı ve kurallarınızı tek bir bilgi bankasında toplarız.","$h":{"title":"17atsrq","text":"qk6yoc"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Üslubu ayarlarız","text":"Asistanın nasıl hitap edeceğini, neyi vaat etmeyeceğini ve ne zaman çalışanı çağıracağını belirleriz.","$h":{"title":"16exmkl","text":"t17hf6"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Müşteri yazar","text":"Telegram’da veya sitede soru sorar, asistan anında yanıt verir.","$h":{"title":"8uwuaw","text":"1xdleni"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Ayıklar","text":"Gerekli hizmeti, bütçeyi ve süreyi sorarak başvuruyu doldurur.","$h":{"title":"1vpphcx","text":"1oikpmw"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Aktarır","text":"Hazır başvuru veya yanıtsız kalan soru temsilciye Telegram üzerinden gelir.","$h":{"title":"1vy722d","text":"1vnou1g"}}'),
  '$.steps[5].i18n.tr', json('{"title":"Ayarlamayı sürdürürüz","text":"İlk ay sohbetleri inceleyerek yanıtları netleştiririz.","$h":{"title":"csng2c","text":"1qxk4li"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Gece yazan müşteri sabaha kadar yanıt bekler","after":"Yanıt birkaç saniyede, gece bile","$h":{"before":"jg9eg7","after":"mhhr1h"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Temsilci aynı sorulara tekrar tekrar yanıt verir","after":"Temsilciye yalnızca hazır başvurular ve zor sorular gelir","$h":{"before":"doufcf","after":"henstc"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Başvurular sohbetler arasında kaybolur","after":"Her başvuru tek bir düzenli kartta","$h":{"before":"1jsd3vh","after":"1bz4buj"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Bütçe ve süre sonradan netleşir","after":"Bunlar başvurunun içinde yazılı olur","$h":{"before":"1jog2qw","after":"zxdow7"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Asistan yanlış yanıt vermez mi?","a":"Yalnızca sizin verdiğiniz bilgilere dayanarak yanıt verir. Yanıt vermek için bilgi yeterli değilse müşteriye bir çalışanın iletişime geçeceğini söyler ve soruyu size yönlendirir.","$h":{"q":"2splbb","a":"s9e9q3"}}'),
  '$.faq[1].i18n.tr', json('{"q":"AI hizmeti için ayrı ücret var mı?","a":"Evet, AI hizmeti (token) tüketimi ayrıca ödenir. Sohbet sayısına göre aylık tüketimi önceden hesaplarız.","$h":{"q":"1u0fvou","a":"1qvk31d"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Fiyatlarım değişirse ne olur?","a":"Yönetim panelinden kendiniz güncellersiniz — asistan hemen yeni bilgilerle yanıt verir.","$h":{"q":"13mbx8l","a":"7zrl40"}}'))
WHERE slug = 'tungi-navbatchi'
  AND json_array_length(data, '$.demo.nodes') = 11
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 3
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[7].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[8].buttons') = 1
  AND json_array_length(data, '$.steps') = 6
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

UPDATE projects SET data = json_set(data,
  '$.i18n.tr', json('{"name":"Talepleri tek yerde toplama","summary":"Web sitesi, Telegram ve Instagram üzerinden gelen talepler tek bir listeye düşer. Her birine sorumlu çalışan atanır, yanıtsız kalanlar için hatırlatma yapılır.","description":"Sistem, başvurular nereden gelirse gelsin — site formu, Instagram DM’i, Telegram botu veya reklam formu — hepsini tek bir listede toplar. Her başvuru kaynağıyla birlikte kaydedilir, sıradaki temsilciye atanır ve ona Telegram’da bildirim gelir. Yanıtsız kalan başvuruyu sistem hatırlatır, ay sonunda ise hangi kaynağın daha çok müşteri getirdiği görünür.","purpose":"Tek bir başvurunun bile kaybolmaması ve reklam parasının nereye gittiğini bilmek.","features":["Site formu, Instagram, Telegram ve reklam formlarından toplama","Google Sheets, amoCRM veya Bitrix24’e yazma","Sıraya göre temsilciye atama","Temsilciye anında Telegram bildirimi","Yanıtlanmamış talebi hatırlatma ve yöneticiye bildirme","Aynı müşterinin tekrarlanan başvurularını birleştirme","Kaynaklara göre aylık rapor"],"platforms":["Entegrasyon","Telegram botu","Google Sheets / CRM"],"problem":"Başvurular beş ayrı yere gelir: site formu e-postaya, Instagram DM’e, Telegram özel sohbete. Temsilciler her birini ayrı ayrı kontrol eder; bazısı bir gün gecikmeyle görülür, bazısı hiç görülmez. Hangi reklamın işe yaradığını ise kimse bilmez.","customerView":["Hangi kanaldan yazarsa yazsın hızlı yanıt","Aynı soruyu iki kez sormak zorunda kalmamak"],"ownerView":["Tüm başvurular tek bir listede","Her başvurunun kaynağı ve sorumlu temsilcisi","Yanıtsız kalan başvurular","Kaynaklara göre aylık rapor"],"fit":["Emlak","Eğitim merkezleri","Klinikler","Tadilat ve inşaat","Oto galerileri","Reklam veren her türlü işletme"],"$h":{"name":"ezx8g2","summary":"10119ft","description":"mqwpno","purpose":"wlhzyl","features":"19hvmgt","platforms":"1yjp3zd","problem":"9ku57k","customerView":"1t5noks","ownerView":"ky6sjj","fit":"swfasp"}}'),
  '$.demo.i18n.tr', json('{"bot":"Talepler","$h":{"bot":"1r6546v"}}'),
  '$.demo.nodes[0].i18n.tr', json('{"messages":["Yeni başvuru! Kaynak: Instagram reklam formu."],"$h":{"messages":"1h4w2tk"}}'),
  '$.demo.nodes[0].card.i18n.tr', json('{"title":"Başvuru №531","lines":["Ad: Shohruh","Telefon: +998 93 *** ** 47","İlgi: 2 odalı daire, Yunusobod","Sorumlu: siz (sıraya göre)"],"$h":{"title":"30t8g1","lines":"e927jc"}}'),
  '$.demo.nodes[0].owner.i18n.tr', json('{"title":"Tablo: +1 başvuru","lines":["№531 · Instagram · Shohruh","Durum: yeni · sorumlu: Kamola"],"$h":{"title":"12mxdzm","lines":"pf6n1i"}}'),
  '$.demo.nodes[0].buttons[0].i18n.tr', json('{"label":"Aradım","$h":{"label":"1w09n31"}}'),
  '$.demo.nodes[0].buttons[1].i18n.tr', json('{"label":"Daha sonra","$h":{"label":"4ixc9b"}}'),
  '$.demo.nodes[1].i18n.tr', json('{"messages":["Tamam. 15 dakika sonra hatırlatırım."],"$h":{"messages":"blpc6t"}}'),
  '$.demo.nodes[1].buttons[0].i18n.tr', json('{"label":"15 dakika geçti","$h":{"label":"1vbqfec"}}'),
  '$.demo.nodes[2].i18n.tr', json('{"messages":["Hatırlatma: №531 hâlâ yanıtsız. 15 dakika içinde daha iletişime geçilmezse yöneticiye bildirilecek."],"$h":{"messages":"1i6z88q"}}'),
  '$.demo.nodes[2].owner.i18n.tr', json('{"title":"Yanıtsız başvuru: №531","lines":["15 dakika geçti","Sonraki adım: yöneticiye bildirim"],"$h":{"title":"gjeu1b","lines":"g9qvyc"}}'),
  '$.demo.nodes[2].buttons[0].i18n.tr', json('{"label":"Aradım","$h":{"label":"1w09n31"}}'),
  '$.demo.nodes[3].i18n.tr', json('{"messages":["Sonuç nasıl?"],"$h":{"messages":"1dmvl79"}}'),
  '$.demo.nodes[3].buttons[0].i18n.tr', json('{"label":"Görmeye gelecek","$h":{"label":"99wh47"}}'),
  '$.demo.nodes[3].buttons[1].i18n.tr', json('{"label":"Düşünecek","$h":{"label":"1g761gg"}}'),
  '$.demo.nodes[4].i18n.tr', json('{"messages":["Harika! №531 “Görüşme belirlendi” aşamasına geçti."],"$h":{"messages":"1prilnw"}}'),
  '$.demo.nodes[4].owner.i18n.tr', json('{"title":"№531 → görüşme belirlendi","lines":["Kaynak: Instagram reklamı","Yanıt süresi kaydedildi"],"$h":{"title":"1jtxsw3","lines":"1m951x6"}}'),
  '$.demo.nodes[4].buttons[0].i18n.tr', json('{"label":"Sonraki başvuru","$h":{"label":"1ttlx4g"}}'),
  '$.demo.nodes[5].i18n.tr', json('{"messages":["Anlaşıldı. 3 gün sonra yeniden aramak için görev oluşturdum."],"$h":{"messages":"1wwl643"}}'),
  '$.demo.nodes[5].owner.i18n.tr', json('{"title":"№531 → düşünüyor","lines":["Görev: 3 gün sonra arama"],"$h":{"title":"dqpsaz","lines":"wxdxhc"}}'),
  '$.demo.nodes[5].buttons[0].i18n.tr', json('{"label":"Sonraki başvuru","$h":{"label":"1ttlx4g"}}'),
  '$.demo.nodes[6].i18n.tr', json('{"messages":["Yeni başvuru! Kaynak: site formu."],"$h":{"messages":"vnr9qs"}}'),
  '$.demo.nodes[6].card.i18n.tr', json('{"title":"Başvuru №532","lines":["Ad: Shohruh","Telefon: +998 93 *** ** 47","Not: “Yunusobod’daki daire hakkında”"],"$h":{"title":"26ufd4","lines":"14cwgpi"}}'),
  '$.demo.nodes[6].buttons[0].i18n.tr', json('{"label":"Kartı aç","$h":{"label":"1j1bri7"}}'),
  '$.demo.nodes[7].i18n.tr', json('{"messages":["Bu müşteri bugün Instagram üzerinden de yazmış. İki başvuru №531 kartında birleştirildi — iki kez aramaya gerek yok."],"$h":{"messages":"oq4gqj"}}'),
  '$.demo.nodes[7].owner.i18n.tr', json('{"title":"Tekrarlanan başvuru birleştirildi","lines":["№532 → №531","Kaynaklar: Instagram, web sitesi"],"$h":{"title":"hukd1j","lines":"1ntxls9"}}'),
  '$.demo.nodes[7].buttons[0].i18n.tr', json('{"label":"Aylık rapor","$h":{"label":"163k1oh"}}'),
  '$.demo.nodes[8].i18n.tr', json('{"messages":["Kasım ayı, kaynaklara göre:"],"$h":{"messages":"ampzw0"}}'),
  '$.demo.nodes[8].card.i18n.tr', json('{"title":"Başvuru → müşteri","lines":["Instagram reklamı — 64 → 11","Site formu — 38 → 9","Telegram — 21 → 6"],"$h":{"title":"eocbrz","lines":"1jbkq6u"}}'),
  '$.steps[0].i18n.tr', json('{"title":"Kaynaklar","text":"Site formunu, Instagram’ı, Telegram’ı ve reklam formlarını bağlarız.","$h":{"title":"a69x5l","text":"plzzqh"}}'),
  '$.steps[1].i18n.tr', json('{"title":"Tek liste","text":"Her başvuru kaynağı, saati ve iletişim bilgisiyle tabloya veya CRM’e düşer.","$h":{"title":"110dmla","text":"eo200v"}}'),
  '$.steps[2].i18n.tr', json('{"title":"Atama","text":"Başvuru sıradaki temsilciye verilir, ona Telegram’da bildirim gelir.","$h":{"title":"8u7qaf","text":"1s37d2h"}}'),
  '$.steps[3].i18n.tr', json('{"title":"Denetim","text":"15 dakikada yanıt verilmezse — temsilciye hatırlatma, ardından yöneticiye bildirim.","$h":{"title":"1wkp8za","text":"1eee23e"}}'),
  '$.steps[4].i18n.tr', json('{"title":"Rapor","text":"Ay sonunda: hangi kaynaktan kaç başvuru geldi ve kaçı müşteriye dönüştü.","$h":{"title":"tapo35","text":"mgbmzq"}}'),
  '$.beforeAfter[0].i18n.tr', json('{"before":"Başvurular beş ayrı yere dağılmış","after":"Hepsi tek bir tabloda veya CRM’de","$h":{"before":"z9rls5","after":"1g0hu1r"}}'),
  '$.beforeAfter[1].i18n.tr', json('{"before":"Başvuru gecikmeyle görülür","after":"Temsilciye anında bildirim, gecikirse — hatırlatma","$h":{"before":"2eol7n","after":"2gessr"}}'),
  '$.beforeAfter[2].i18n.tr', json('{"before":"Kimin yanıt verdiği belli değil","after":"Her başvuru sorumlu temsilcisiyle birlikte","$h":{"before":"2sk3v2","after":"1kl3eh5"}}'),
  '$.beforeAfter[3].i18n.tr', json('{"before":"Reklamın etkisi tahmin edilir","after":"Her kaynaktan gelen müşteri sayısı net","$h":{"before":"1vve5kd","after":"1m3pk3i"}}'),
  '$.faq[0].i18n.tr', json('{"q":"Instagram DM’i de bağlanabilir mi?","a":"Evet, Instagram işletme hesabı üzerinden DM mesajları ve reklam formları bağlanır.","$h":{"q":"16pv3os","a":"1grcnil"}}'),
  '$.faq[1].i18n.tr', json('{"q":"Bizde zaten amoCRM var — buna gerek var mı?","a":"Evet, sistem tam olarak başvuruları mevcut CRM’inize doğru şekilde ulaştırır. CRM yoksa Google Sheets yeterlidir.","$h":{"q":"zmn8kz","a":"15sdprp"}}'),
  '$.faq[2].i18n.tr', json('{"q":"Aynı müşteri iki yerden yazarsa?","a":"Telefona veya username’e göre tekrarlanan başvurular tek bir kartta birleştirilir.","$h":{"q":"1puhd57","a":"133niu2"}}'))
WHERE slug = 'yagona-oqim'
  AND json_array_length(data, '$.demo.nodes') = 9
  AND json_array_length(data, '$.demo.nodes[0].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[1].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[2].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[3].buttons') = 2
  AND json_array_length(data, '$.demo.nodes[4].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[5].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[6].buttons') = 1
  AND json_array_length(data, '$.demo.nodes[7].buttons') = 1
  AND json_array_length(data, '$.steps') = 5
  AND json_array_length(data, '$.beforeAfter') = 4
  AND json_array_length(data, '$.faq') = 3;

INSERT INTO settings(key, data) VALUES('categories_i18n', json('{"tr":{"Dasturlar":"Yazılımlar","Telegram":"Telegram","Ta’lim":"Eğitim","Kitoblar":"Kitaplar","Media":"Medya","AI":"AI","Boshqa":"Diğer","Saytlar":"Web siteleri"}}'))
  ON CONFLICT(key) DO UPDATE SET data = json_set(data, '$.tr', json('{"Dasturlar":"Yazılımlar","Telegram":"Telegram","Ta’lim":"Eğitim","Kitoblar":"Kitaplar","Media":"Medya","AI":"AI","Boshqa":"Diğer","Saytlar":"Web siteleri"}'));
