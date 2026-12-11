const { onSchedule } = require("firebase-functions/v2/scheduler");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

const TZ = "Africa/Cairo";
const TOPIC = "all_users";

// الوقت الحالي بتوقيت القاهرة
function cairoNow() {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: TZ,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
    hourCycle: "h23",
  }).formatToParts(new Date());

  const get = (type) => parts.find((p) => p.type === type).value;

  return {
    dateKey: `${get("year")}-${get("month")}-${get("day")}`,
    minutes: Number(get("hour")) * 60 + Number(get("minute")),
  };
}

// "09:00" -> 540
function toMinutes(hhmm) {
  const [h, m] = hhmm.split(":").map(Number);
  return h * 60 + m;
}

// يكتب الإشعار مرة واحدة بس (الـ id ثابت)، ولو اتكتب قبل كده يتجاهل
// وبعدها يبعت الـ push
async function createOnce(id, data) {
  try {
    await db.collection("notifications").doc(id).create({
      ...data,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  } catch (e) {
    if (e.code === 6) return; // ALREADY_EXISTS
    throw e;
  }

  await admin.messaging().send({
    topic: TOPIC,
    notification: { title: data.title, body: data.subtitle },
    data: { type: data.type },
  });
}

exports.lectureNotifier = onSchedule(
  { schedule: "every 1 minutes", timeZone: TZ, region: "us-central1" },
  async () => {
    const { dateKey, minutes } = cairoNow();

    // collection group: كل المحاضرات في كل القاعات لليوم ده
    const snap = await db
      .collectionGroup("lectures")
      .where("date", "==", dateKey)
      .get();

    for (const doc of snap.docs) {
      const lecture = doc.data();
      const hallId = doc.ref.parent.parent.id;
      const startMin = toMinutes(lecture.startAt);
      const diff = startMin - minutes; // كام دقيقة فاضلة على البداية

      // تذكير قبل 10 دقايق (نافذة دقيقتين عشان لو الـ run اتأخر)
      if (diff >= 9 && diff <= 10) {
        const hall = await db.doc(`halls/${hallId}`).get();
        const hallName = hall.get("name") || hallId;
        await createOnce(`reminder_${doc.id}`, {
          type: "lectureReminder",
          title: "Lecture starts in 10 minutes",
          subtitle: `${lecture.title} · ${hallName}`,
          hallId,
        });
      }

      // بداية المحاضرة
      if (diff <= 0 && diff > -2) {
        const hall = await db.doc(`halls/${hallId}`).get();
        const hallName = hall.get("name") || hallId;
        await createOnce(`start_${doc.id}`, {
          type: "lectureStarted",
          title: "Lecture started",
          subtitle: `${lecture.title} · ${hallName}`,
          hallId,
        });
      }
    }
  },
);