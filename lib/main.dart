import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'السيرة الذاتية',
      home: Directionality(
        textDirection: TextDirection.rtl, // ✅ الاتجاه من اليمين إلى اليسار
        child: CVPage(),
      ),
    );
  }
}

class CVPage extends StatelessWidget {
  // عنصر عنوان القسم
  Widget sectionTitle(String title) => Container(
    width: double.infinity,
    margin: EdgeInsets.symmetric(vertical: 10),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Color(0xFFC8A27C),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    ),
  );

  // عنصر نص داخل الأقسام
  Widget infoItem(String text) => Align(
    alignment: Alignment.centerRight,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
        textAlign: TextAlign.right,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5EFEA),
      appBar: AppBar(
        title: Text(
          'السيرة الذاتية',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Color(0xFFC8A27C),
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFDFBF9), Color(0xFFEFE3D8)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.brown.withOpacity(0.1),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // الصورة الشخصية
              Center(
                child: CircleAvatar(
                  radius: 55,
                  backgroundImage: Image.asset('assets/images/f1.jpg').image,
                ),
              ),
              SizedBox(height: 15),

              Center(
                child: Text(
                  'فاطمة عبدالقادر علي الصديق',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[800],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 6),
              Center(
                child: Text(
                  'مطور برمجيات',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.brown[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 20),
              Divider(thickness: 1),

              // معلومات التواصل
              sectionTitle('معلومات التواصل'),

              // ✅ تنسيق البريد الإلكتروني والرقم بنفس النمط المطلوب
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'البريد الإلكتروني:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown[800],
                      ),
                    ),
                    Text(
                      'fatmaa@gmail.com',
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'رقم الجوال:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown[800],
                      ),
                    ),
                    Text(
                      '774073799',
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),

              // المؤهلات العلمية
              sectionTitle('🎓 المؤهلات العلمية'),
              infoItem('1- بكالريوس تقنية معلومات - كلية الحاسبات'),
              infoItem('2- ثانوية عامة بنسبة 75% - ثانوية باكثير سيئون'),
              infoItem(
                  '3- دبلوم لغة إنجليزية (جيد جداً) - المعهد الأمريكي سيئون'),
              infoItem(
                  '4- دبلوم الرخصة الدولية لقيادة الحاسب الآلي - المعهد الأمريكي سيئون'),
              infoItem('5- دبلوم الموظف المحترف'),

              // المؤهلات العملية
              sectionTitle('💼 المؤهلات العملية'),
              infoItem('1- تدريب في تطوير تطبيقات Flutter'),
              infoItem('2- خبرة في قواعد البيانات Oracle و SQL'),
              infoItem('3- تنفيذ مشاريع تخرج ومشاريع شخصية صغيرة'),
              infoItem('4- خبرة في تحليل النظم وتصميم الواجهات'),

              // المهارات التقنية
              sectionTitle('🧠 المهارات التقنية (Technical Skills)'),
              infoItem('1- Microsoft Office (Word, Excel, PowerPoint)'),
              infoItem('2- إدارة قواعد البيانات SQL / Oracle'),
              infoItem('3- البرمجة: Python, Java, C#, HTML, CSS, Flutter'),

              // المهارات الشخصية
              sectionTitle('🤝 المهارات الشخصية (Soft Skills)'),
              infoItem('1- مهارة الاتصال والتواصل'),
              infoItem('2- العمل ضمن فريق وتحت الضغط'),
              infoItem('3- التنظيم وإدارة الوقت'),

              // المهارات اللغوية
              sectionTitle('🌐 المهارات اللغوية (Language Skills)'),
              infoItem('إجادة اللغتين العربية والإنجليزية'),

              SizedBox(height: 25),



            ],
          ),
        ),
      ),
    );
  }
}
