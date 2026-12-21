# TaskFlow — Görev Takip Uygulaması



> **Offline task management | Flutter · Dart · SQLite**
>
> [Source code](https://github.com/alidanis61615/TaskFlow) · [Automated checks](https://github.com/alidanis61615/TaskFlow/actions) · [Developer profile](https://github.com/alidanis61615)

## Verified quality checks

[Successful GitHub Actions run](https://github.com/alidanis61615/TaskFlow/actions/runs/50492307592) — Flutter static analysis and automated tests passed in this recorded run. This is historical CI evidence, not a guarantee for every subsequent commit or a physical-device test.

[Latest CI results](https://github.com/alidanis61615/TaskFlow/actions)

## Yeni kaynak sürümü — Haftalık plan ve odak modu

- **Haftalık plan:** Geciken, bugün/yarın, sonraki yedi gün ve tarihsiz aktif görevleri ayrı görüntüle. Kategori bazında tamamlanma oranlarını incele.
- **Odak modu:** 5/15/25/45 dakikalık süre seçimi, başlat/duraklat/sıfırla özellikleri; geçen süreyi Stopwatch ile hesaplar. Ekrandan çıkıldığında oturum sonlanır.
- Yeni plan ve odak modu ekranlarına ana sayfanın üst çubuğundan erişilir.
- Görev aramasında baştaki/sondaki boşluklar yok sayılır.
- Yeni testler: takvim grupları, kategori istatistiği ve odak kontrolü.

Mevcut SQLite şeması korunur. v1.2.0 sürümünün aşağıdaki ekranları ve release APK’sı [Android doğrulama çalışmasında](https://github.com/alidanis61615/TaskFlow/actions/runs/50645857393) başarıyla doğrulanmıştır. Fiziksel cihaz testi yapılmamıştır.

<!-- ANDROID_REFRESH_START -->
## Güncel Android ekranları — v1.2.0

Android API 35 emülatöründe çalışan yeni sürümden alınan gerçek ekranlar. Kayıtlar kurgusal demo verileridir. Release APK kurulmuş ve yeniden açıldıktan sonra kayıtların korunduğu doğrulanmıştır.

[Android doğrulama çalışması](https://github.com/alidanis61615/TaskFlow/actions/runs/50645857393) · [APK sürümü](https://github.com/alidanis61615/TaskFlow/releases/tag/v1.2.0) · [Doğrulama kaydı](docs/media/v1.2.0/verification.json)

| Görev listesi | Görev arama |
| --- | --- |
| <img src="docs/media/v1.2.0/taskflow-light.png" alt="Görev listesi" width="250"> | <img src="docs/media/v1.2.0/taskflow-search.png" alt="Görev arama" width="250"> |

| Tamamlanan görevler | Koyu tema |
| --- | --- |
| <img src="docs/media/v1.2.0/taskflow-completed.png" alt="Tamamlanan görevler" width="250"> | <img src="docs/media/v1.2.0/taskflow-dark.png" alt="Koyu tema" width="250"> |

| Haftalık plan | Odak modu |
| --- | --- |
| <img src="docs/media/v1.2.0/taskflow-planner.png" alt="Haftalık plan" width="250"> | <img src="docs/media/v1.2.0/taskflow-focus.png" alt="Odak modu" width="250"> |

### APK yeniden açıldığında
<img src="docs/media/v1.2.0/reopened-release.png" alt="Release APK yeniden açıldığında" width="250">

Fiziksel cihaz testi yapılmamıştır.
<!-- ANDROID_REFRESH_END -->

## English overview

TaskFlow is an offline Flutter task manager with SQLite persistence, priorities, categories, deadlines, search and theme preferences. The repository documents database migrations, automated tests and Android releases.

---

Flutter ve Dart ile geliştirilen Android uygulaması; görevleri öncelik, kategori ve son tarihe göre düzenlemeyi sağlar. Görevler SQLite ile cihazda, tema tercihi SharedPreferences ile saklanır.

[![Flutter checks](https://github.com/alidanis61615/TaskFlow/actions/workflows/flutter-checks.yml/badge.svg?branch=main)](https://github.com/alidanis61615/TaskFlow/actions/workflows/flutter-checks.yml)
[![Android build](https://github.com/alidanis61615/TaskFlow/actions/workflows/build-apk.yml/badge.svg?branch=main)](https://github.com/alidanis61615/TaskFlow/actions/workflows/build-apk.yml)

**[Güncel ekranlar](#güncel-android-ekranları--v120) · [Özellikler](#özellikler) · [Kurulum](#yerelde-çalıştırma) · [Android APK indir](https://github.com/alidanis61615/TaskFlow/releases/latest)**

## Önceki sürüm arşivi — ekran görüntüleri

Android emülatöründe çalışan uygulamadan alınan gerçek arayüz görüntüleri. Görevler **kurgusal portföy kayıtlarıdır**. Ekranlar [Android test akışı](.github/workflows/android-demo.yml) ile yeniden oluşturulabilir.

| Görev listesi | Arama ve filtreleme |
| --- | --- |
| <img src="docs/media/taskflow-light.png" alt="TaskFlow görev listesi ve günlük ilerleme özeti" width="260"> | <img src="docs/media/taskflow-search.png" alt="TaskFlow görev arama ve filtreleme ekranı" width="260"> |

| Tamamlanan görevler | Koyu tema |
| --- | --- |
| <img src="docs/media/taskflow-completed.png" alt="TaskFlow tamamlanan görevler filtresi" width="260"> | <img src="docs/media/taskflow-dark.png" alt="TaskFlow koyu tema görünümü" width="260"> |

## Bu portföy sürümündeki katkım

Görev modeli, SQLite CRUD, kategori/öncelik/son tarih akışları ve arama/filtreleme üzerinde çalıştım. Model, veri erişimi, sorgu mantığı, ekran ve düzenleme formunu ayrı dosyalara ayırdım.

**Teknik kararım:** Veritabanı sürüm geçişleriyle mevcut görevleri korumak ve ekranın veri kaynağını bir repository arayüzü üzerinden kullanmak. Böylece veri işlemleri ile arayüz ayrı test edilebilir.

**Çözdüğüm hata:** Boş görev başlığının kaydedilmesini engelledim ve veri yükleme/kaydetme hatalarını kullanıcıya gösterdim. SQLite sürüm 1 → 3 geçişinde eski görevlerin korunmasını otomatik testle doğruladım. Android testinin yakaladığı, klavye açıkken küçük ekran taşmasını kaydırılabilir görünümle düzelttim ve bir regresyon testi ekledim.

## Teknik incelemeye hızlı başlangıç

| İnceleme | Kaynak |
| --- | --- |
| Görev modeli, SQLite CRUD ve veritabanı sürüm geçişleri | [Model](lib/models/task.dart) · [SQLite servisi](lib/services/task_database.dart) |
| Arama, filtreler, tema ve görev ekranları | [Ekran](lib/screens/task_home.dart) · [Görev formu](lib/widgets/task_editor.dart) · [Sorgular](lib/services/task_query.dart) |
| Görev, SQLite sürüm geçişi ve ekran davranışları | [Otomatik testler](test/) |
| Analiz ve test süreci | [GitHub Actions](.github/workflows/flutter-checks.yml) |

## Kısa Android demosu

[Çalışan uygulamanın kısa videosunu aç](docs/media/demo-android.mp4). Kayıt Android API 35 emülatöründe, örnek verilerle alınmıştır. [Doğrulama kaydı](docs/media/verification.json) APK'nın kurulduğunu ve uygulama yeniden açıldığında verilerin görünür kaldığını belgeleyen commit'i içerir. Fiziksel telefon kontrolü için [cihaz rehberini](docs/DEVICE_TEST.md) kullanabilirsiniz.

## Özellikler

- Başlık, açıklama ve düşük/normal/yüksek öncelik ile görev ekleme ve düzenleme.
- Genel, iş, okul, kişisel ve alışveriş kategorileri; kategoriye göre filtreleme.
- Son tarih seçme/kaldırma ve geciken görevleri vurgulama.
- Görev tamamlama, tamamlanma oranı ve silmeden önce onay.
- Başlık/açıklama içinde arama; tümü, aktif, biten ve önemli görev filtreleri.
- Varsayılan, en yeni ve son tarih sıralamaları.
- Açık/koyu tema; yeniden açılışta tema ve görev kayıtlarının korunması.

## Bir dakikalık demo

1. Bir görev ekleyin; öncelik, kategori ve son tarih belirleyin.
2. Arama ve kategori/durum filtreleriyle görevi bulun.
3. Görevi tamamlayın; istatistik ve ilerleme çubuğunu inceleyin.
4. Temayı değiştirin ve uygulamayı yeniden açarak kayıtları kontrol edin.

## Teknik yapı

| Katman | Uygulama |
| --- | --- |
| Arayüz | Flutter Material 3; `TaskFlowApp`, `TaskHome` |
| Durum yönetimi | `setState()` ve veri değişikliklerinden sonra `refresh()` |
| Model | `Task`; `toMap()`, `fromMap()`, `copyWith()` |
| Veritabanı | `TaskDatabase` singleton; `sqflite`, parametreli güncelleme/silme |
| Tercihler | SharedPreferences ile açık/koyu tema |
| Kontroller | Model, sorgu, gerçek SQLite ve widget testleri; GitHub Actions ile analiz, test ve APK derlemesi |

### SQLite şeması

`taskflow.db` dosyasındaki `tasks` tablosu, veritabanı sürümü **3**:

| Alan | Tür | Kullanım |
| --- | --- | --- |
| `id` | INTEGER PRIMARY KEY AUTOINCREMENT | Görev kimliği |
| `title` | TEXT NOT NULL | Başlık |
| `description` | TEXT NOT NULL | Açıklama |
| `priority` | INTEGER NOT NULL | 0 düşük, 1 normal, 2 yüksek |
| `completed` | INTEGER NOT NULL | 0 aktif, 1 tamamlandı |
| `created_at` | TEXT NOT NULL | Oluşturulma zamanı |
| `due_date` | TEXT | İsteğe bağlı son tarih |
| `category` | TEXT NOT NULL | Varsayılan: Genel |

Sürüm geçişleri eski kayıtlara `due_date` ve `category` alanlarını ekler. Varsayılan sorgu sırası `completed ASC, priority DESC, created_at DESC` biçimindedir. Arama, filtreler ve alternatif sıralamalar arayüzde uygulanır.

## Yerelde çalıştırma

Flutter stable (Dart 3.12 veya üstü), Android araçları ve bir cihaz/emülatör gerekir. Android proje dosyaları ilk kurulumda üretilir.

```bash
git clone https://github.com/alidanis61615/TaskFlow.git
cd TaskFlow
flutter create --platforms=android --project-name taskflow .
rm -f test/widget_test.dart
flutter pub get
flutter run
```

Oluşturulan örnek `widget_test.dart`, uygulamanın `TaskFlowApp` sınıfını kullanmadığı için kaldırılır; `task_model_test.dart` korunur. Windows PowerShell'de `Remove-Item test/widget_test.dart -ErrorAction SilentlyContinue` kullanılabilir.

## Analiz ve test

```bash
flutter analyze
flutter test
```

Testler; görev ekleme/düzenleme/tamamlama/silme, sürüm 1 → 3 veritabanı geçişi, arama, kategori/durum filtreleri ve tarih sıralamasını kapsar. Widget testleri ekrandan görev oluşturma, arama, tamamlama, onayla silme ve boş başlığı reddetme akışını çalıştırır. SQLite testleri gerçek bir geçici/in-memory veritabanı kullanır.

## APK indirme

**[GitHub Releases → Android APK indir](https://github.com/alidanis61615/TaskFlow/releases/latest)**. Sürüm sayfasının **Assets** bölümündeki `TaskFlow-Android.apk` dosyasını indirin. Kalıcı sürüm dosyası, geçici Actions artefaktının saklama süresine bağlı değildir.

APK analiz ve testlerden sonra derlenir. Bu sürüm, başarılı Android kontrolünde kurulan APK'nın aynısını yayımlar; kaynak commit ve çalışma numarası [güncel doğrulama kaydında](docs/media/v1.2.0/verification.json) bulunur. Yayın iş akışı, kaynağın kontrol sonrasında değişmediğini doğrular. APK portföy demosudur; mağaza dağıtımı için ayrı üretim imzası gerekir.

## Proje hakkında

Portföy için yeniden oluşturulmuş bir görev yönetimi projesidir. Bu depo güncel bağımsız sürümü içerir; `index/projects/taskflow` klasöründeki öğrenme sürümü ayrı bir çalışmadır.

**Geliştirici:** [Ali Danış](https://github.com/alidanis61615) · Mobil Teknolojileri mezunu, Yazılım Geliştirici

**İletişim:** [LinkedIn](https://www.linkedin.com/in/alidanis61615/) · [alidanis61615@gmail.com](mailto:alidanis61615@gmail.com)
