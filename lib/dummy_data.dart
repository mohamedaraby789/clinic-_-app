class Doctor {
  final String name;
  final String specialty;
  final int price; // EGP
  final double rating;
  final String clinic;

  const Doctor({
    required this.name,
    required this.specialty,
    required this.price,
    required this.rating,
    required this.clinic,
  });
}

const List<Doctor> doctors = [
  Doctor(name: 'د. أحمد سمير', specialty: 'حشو وعلاج جذور', price: 300, rating: 4.8, clinic: 'مدينة نصر، القاهرة'),
  Doctor(name: 'د. منى خالد', specialty: 'تقويم أسنان', price: 500, rating: 4.9, clinic: 'المعادي، القاهرة'),
  Doctor(name: 'د. يوسف عادل', specialty: 'جراحة وخلع', price: 400, rating: 4.6, clinic: 'الجيزة'),
  Doctor(name: 'د. سارة محمود', specialty: 'تجميل أسنان', price: 700, rating: 4.7, clinic: 'التجمع الخامس'),
  Doctor(name: 'د. كريم حسن', specialty: 'أسنان أطفال', price: 250, rating: 4.5, clinic: 'الإسكندرية'),
];

class Case {
  final String title;
  final String status; // قيد المراجعة / تم التشخيص
  final String diagnosis;
  final String date;

  const Case({
    required this.title,
    required this.status,
    required this.diagnosis,
    required this.date,
  });
}

const List<Case> myCases = [
  Case(title: 'ألم في الضرس السفلي', status: 'تم التشخيص', diagnosis: 'تسوس متوسط. المقترح: حشو. التكلفة التقريبية 300 جنيه.', date: '2026-11-20'),
  Case(title: 'لثة بتنزف', status: 'قيد المراجعة', diagnosis: 'لسه مفيش تشخيص', date: '2026-11-24'),
];