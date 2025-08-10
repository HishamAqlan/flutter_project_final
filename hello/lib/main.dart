import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

void main() {
  // تشغيل تطبيق Flutter الخاص بنا
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // بناء التطبيق الرئيسي باستخدام MaterialApp لتقديم الوظائف الأساسية
    return MaterialApp(
      // تحديد الواجهة الرئيسية للتطبيق
      home: My3DCharacterController(),
    );
  }
}

// My3DCharacterController هو StatefulWidget لأنه يحتاج إلى إدارة الحالة (مثل اسم الحركة)
class My3DCharacterController extends StatefulWidget {
  const My3DCharacterController({super.key});

  @override
  State<My3DCharacterController> createState() =>
      _My3DCharacterControllerState();
}

class _My3DCharacterControllerState extends State<My3DCharacterController> {
  // متحكم النص لالتقاط ما يكتبه المستخدم في حقل الإدخال
  final TextEditingController _textController = TextEditingController();
  // متغير لتخزين اسم الحركة التي سيتم تشغيلها. يبدأ فارغًا لتبقى الشخصية ثابتة.
  String _currentAnimation = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // شريط التطبيق العلوي
      appBar: AppBar(
        title: const Text('شخصية متحركة'),
        centerTitle: true, // توسيط العنوان
      ),
      // جسم التطبيق
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // إضافة حشوة حول المحتوى
          child: Column(
            // ترتيب العناصر عموديًا
            mainAxisAlignment:
                MainAxisAlignment.center, // توسيط المحتوى عمودياً
            children: [
              // حقل إدخال النص حيث يكتب المستخدم "hello"
              TextField(
                controller: _textController, // ربط المتحكم بحقل النص
                decoration: const InputDecoration(
                  labelText: 'اكتب "hello" هنا لتشغيل الحركة', // نص توضيحي
                  hintText: 'مثال: hello', // نص تلميح
                  border: OutlineInputBorder(
                    // إضافة حدود أنيقة لحقل النص
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                // تنظيف حقل النص عند كل تغيير للتأكد من الحالة الصحيحة
                onChanged: (text) {
                  if (text.toLowerCase() != 'hello' &&
                      _currentAnimation != '') {
                    setState(() {
                      _currentAnimation = ''; // أوقف الحركة إذا غير النص
                    });
                  }
                },
                textAlign: TextAlign.center, // توسيط النص داخل حقل الإدخال
              ),
              const SizedBox(height: 20), // مسافة فارغة
              // الزر لتشغيل الحركة بناءً على النص المدخل
              ElevatedButton(
                onPressed: () {
                  // عند النقر على الزر، تحقق من النص المدخل
                  if (_textController.text.toLowerCase() == 'hello') {
                    // إذا كان النص "hello" (بغض النظر عن حالة الأحرف)
                    setState(() {
                      // قم بتحديث اسم الحركة إلى "Hello" (كما هو في Blender)
                      _currentAnimation = 'Hello';
                      // طباعة للتشخيص: معرفة ما إذا تم تعيين الحركة
                      print('Animation set to: Hello');
                    });
                  } else {
                    // إذا كان النص مختلفًا، أوقف أي حركة
                    setState(() {
                      _currentAnimation = '';
                      // طباعة للتشخيص: معرفة ما إذا تم إيقاف الحركة
                      print('Animation set to: (empty/stop)');
                    });
                  }
                  // طباعة إضافية لتتبع حالة الحركة الحالية
                  print(
                    'Current animation state after button press: $_currentAnimation',
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10), // حواف دائرية للزر
                  ),
                  backgroundColor: Colors.blueAccent, // لون الزر
                  foregroundColor: Colors.white, // لون النص في الزر
                  elevation: 5, // ظل الزر
                ),
                child: const Text(
                  'تشغيل الحركة',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 32), // مسافة فارغة أكبر
              // عرض الشخصية ثلاثية الأبعاد
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200], // لون خلفية خفيف للعارض
                    borderRadius: BorderRadius.circular(
                      15,
                    ), // حواف دائرية للعارض
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 7,
                        offset: const Offset(0, 3), // ظل لطيف
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      15,
                    ), // قص المحتوى ليناسب الحواف الدائرية
                    child: ModelViewer(
                      // مفتاح فريد يضمن إعادة بناء الـ ModelViewer عند تغيير الحركة.
                      // هذا ضروري لجعل المكتبة تستجيب لتغييرات 'animationName'
                      key: ValueKey(_currentAnimation),
                      src:
                          'assets/models/hellow.glb', // مسار ملف الشخصية الخاص بك
                      alt: 'شخصية متحركة من Blender', // نص بديل للنموذج
                      cameraControls:
                          false, // تعطيل تحكم المستخدم بالكاميرا لجعل الشخصية ثابتة
                      // animationName يحدد الحركة التي سيتم تشغيلها.
                      // يبدأ فارغًا، ثم يصبح "Hello" عند إدخال النص الصحيح.
                      animationName: _currentAnimation,
                      // إزالة autoPlay لضمان عدم تشغيل الحركة تلقائيًا عند بدء التطبيق
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



//************************************** */
//ملاحظه
// اول شي قوم بتنفيذ هذا الكود واعمل كومنت للكود الثاني اي الكود الذي فوق
//************************************** */


// import 'package:flutter/material.dart';
// import 'package:model_viewer_plus/model_viewer_plus.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('شخصية ثلاثية الأبعاد')),
//         body: const Center(
//           child: SizedBox(
//             height: 400,
//             width: 400,
//             child: ModelViewer(
//               src: 'assets/models/hellow.glb',
//               alt: 'شخصية من Blender',
//               ar: true,
//               autoRotate: true,
//               cameraControls: true,
//               animationName: "hellow", // هنا نحدد اسم الحركة بالضبط
//               autoPlay: true,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
