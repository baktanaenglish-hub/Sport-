# אימון קצר

אפליקציית אנדרואיד (Capacitor) בעברית. עובדת בלי אינטרנט, הנתונים נשמרים במכשיר.

## התקנה על הטלפון
1. ב-GitHub: לשונית Releases ← הגרסה `latest` ← הורדת `short-workout.apk`.
2. פתחו את הקובץ בטלפון ואשרו "התקנה ממקורות לא ידועים".

ה-APK נבנה אוטומטית (Actions) בכל שינוי ב-`main`.

## סנכרון לענן (Firebase)
1. ב-console.firebase.google.com: Add project. אחר כך Build ← Authentication ← Get started ← Email/Password ← Enable.
2. Build ← Firestore Database ← Create database (production mode). בלשונית Rules מדביקים:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{db}/documents {
    match /users/{uid} { allow read, write: if request.auth != null && request.auth.uid == uid; }
  }
}
```
3. Project settings ← Your apps ← Web (`</>`) ← רושמים אפליקציה ומעתיקים את `firebaseConfig`.
4. מדביקים אותו ב-`firebase-config.js` במקום `null`.

## רישום אימון באפליקציית היעדים ("היום שלי")
בסוף כל אימון נשלחת משימה ל"תיבת דואר ל־Claude" של אפליקציית היעדים (אותו פרויקט Firebase): "עשיתי אימון ... · X דקות ✓".
1. באפליקציית היעדים, לשונית יעדים: הפעלת תיבת דואר, הדבקת החוקים ב־Firestore ← Publish, והעתקת הקוד.
2. כאן, בלשונית תכניות ← "חיבור לאפליקציית היעדים": מדביקים את הקוד ושומרים.
בלי אינטרנט האימון נשמר בתור ונשלח כשיש חיבור.
