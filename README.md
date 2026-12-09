# متجر طالب تالتة — نسخة shoppi (عربي RTL)

نسخة من متجر طالب تالتة مبنية على قالب [shoppi](https://github.com/Andrewrico/shoppi) المفتوح المصدر (رخصة MIT).

- الموقع المنشور: https://taleb-talta.github.io/store-shoppi/
- تاج أفلييت أمازون مصر: `alfares02-21` (بيتحقن عند النشر، وشايله `src/_data/store.json` في السورس كمان).

## الريبو ده مكتفي بذاته

| المسار | إيه ده |
| --- | --- |
| `chunks/site.*.b64` | الموقع المصدّر (HTML/CSS/JS/الصور) مقسوم base64. |
| `source/src.*.b64` | **سورس Eleventy الكامل** مقسوم base64 + `source/src.sha256`. |
| `.github/workflows/deploy.yml` | بيركّب الموقع من `chunks/`، بيحقن تاج أمازون، وبينشر على GitHub Pages عند كل push على `main`. |
| `.github/workflows/restore-source.yml` | تشغيل يدوي (Actions → Restore source archive) بيرجّع السورس كـartifact. |
| `restore-source.sh` | نفس الحكاية محليًا: `./restore-source.sh` يرجّع السورس في مجلد `shoppi-source/`. |

## إرجاع السورس والعمل عليه

```bash
./restore-source.sh
cd shoppi-source
npm install
npm run build        # المخرجات في _site/
npm start            # سيرفر محلي
```

بعد أي تعديل في السورس، الطريق الأسهل لإعادة النشر هو رفع البناء الجديد مكان `chunks/` (أو الوصول لـ`git push` من جهازك).
