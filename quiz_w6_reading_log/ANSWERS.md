# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล:นายดานิช ข้าวงาม
รหัสนักศึกษา:67100479
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 500

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
-วางโค้ด validateTitle ของฉัน (lib/validators.dart:7-16):
input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ "ad" (หรือ " ad ") ข้อความ error ที่ขึ้น: ชื่อหนังสือต้องยาวอย่างน้อย 3 ตัวอักษร → screenshots/s2_error.png

input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ " abc "

ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะในฟังก์ชันเรียก v?.trim() ก่อนนำไปเช็กความยาว (text.length < minTitle) ทำให้ช่องว่างด้านหน้าและด้านหลังถูกตัดทิ้งก่อนนำมานับจำนวนตัวอักษร

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (lib/screens/home_screen.dart:46-48):
ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน book.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:

ค่า book.finished ในหน่วยความจำเปลี่ยนเป็น true แล้ว แต่บนหน้าจอ ไม่อัปเดต (ชื่อหนังสือไม่ขีดฆ่า ไอคอนไม่เปลี่ยน และตัวนับ อ่านจบ m/n เล่ม ไม่เพิ่ม) เพราะการไม่เรียก setState() ทำให้ Flutter ไม่รู้ว่า state เปลี่ยนแปลง จึงไม่สั่งเรียก build() เพื่อวาดหน้าจอใหม่

(ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (lib/screens/home_screen.dart:25-35):
ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ:

ได้ค่าเป็น null และถูกจัดการโดยบรรทัด if (newBook != null) (lib/screens/home_screen.dart:31) ทำให้เงื่อนไขเป็นเท็จ ไม่เข้า setState และไม่เพิ่มหนังสือลงใน list

ทำไมต้องตรวจ mounted หลัง await:

เพราะระหว่างที่รอ (await) ผู้ใช้อาจปิดหรือออกจากหน้า HomeScreen ไปแล้ว ถ้า State ถูก unmount (ถูกทำลายไปแล้ว) แล้วโค้ดยังเรียกใช้ setState() หรือ context ต่อ จะเกิด error

## A4 · ข้อมูลระหว่างหน้า (Q2)
Home ส่งอะไรให้ DetailScreen และส่งทางไหน (lib/screens/home_screen.dart:42):
    ส่ง object book (ชนิด Book) ของแถวที่ถูกแตะ ไปทาง constructor parameter DetailScreen(book: book)

DetailScreen ส่งอะไรกลับ (lib/screens/detail_screen.dart:35):
    ส่งค่า true (ชนิด bool) กลับไปผ่าน Navigator.pop(context, true);

list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:
    list _books อยู่ที่ _HomeScreenState (lib/screens/home_screen.dart:23) ซึ่งเป็นเจ้าของที่เดียว ไม่เก็บใน AddScreen เพราะ AddScreen เป็นหน้าชั่วคราวที่ถูกสร้างและทำลาย (dispose) ทุกครั้งที่เปิด-ปิด หากเก็บไว้ใน AddScreen ข้อมูลจะหายเมื่อปิดหน้า และ HomeScreen ซึ่งเป็นหน้าแสดงรายการจะเข้าถึงข้อมูลไม่ได้

controller ถูก dispose ที่ไหน (lib/screens/add_screen.dart:21-26):
    ในเมธอด dispose() ของ _AddScreenState โดยเรียก _titleController.dispose(); และ _pagesController.dispose();

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน:
    ใช้ Gemini ช่วยไกด์ขั้นตอนการทำ TODO(P1)–TODO(P6), ช่วยปรับหน้าตา Form/Icon ให้ตรงตัวอย่าง, ช่วยแก้ error ชื่อ field ของ Book และ constructor ของ DetailScreen, และช่วยร่างคำอธิบายใน ANSWERS.md

ตรวจหรือแก้อะไรเองหลังได้คำตอบ:

    คงไฟล์ lib/models/book.dart ไว้ตามเดิมแล้วปรับโค้ดใน add_screen.dart และ home_screen.dart ให้ตรงกับ positional constructor Book(title, pages) และ field finished
    เพิ่ม autovalidateMode: AutovalidateMode.onUserInteraction ใน Form เพื่อให้แสดง error ใต้ช่องทันทีเมื่อกรอกข้อมูล
    เปลี่ยนไอคอนสถานะเป็น Icons.menu_book และ Icons.check_circle สีดำตามตัวอย่าง
    ตรวจสอบเลขบรรทัดจริงใน VS Code และทดสอบรันจริงบน Chrome ก่อนแคปหน้าจอทั้ง 4 รูป
