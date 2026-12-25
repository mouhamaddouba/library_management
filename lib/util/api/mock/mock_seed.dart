// Seed data of the library server.
//
// Pure Dart on purpose (no Flutter or package imports): the same file is
// used by the in-app mock backend and by the standalone server in backend/.

/// Authors. `picture` uses the `avatar://` scheme, which the app paints as
/// a typographic portrait, so the demo works fully offline.
const List<Map<String, dynamic>> seedAuthors = [
  {
    '_id': 'a1',
    'name': 'Naguib Mahfouz',
    'nameAr': 'نجيب محفوظ',
    'bio':
        'Egyptian novelist and the first Arabic-language writer to win the Nobel Prize in Literature (1988). His novels follow the alleys and families of Cairo across a whole century.',
    'bioAr':
        'روائي مصري وأول كاتب بالعربية ينال جائزة نوبل للآداب عام 1988. تتبع رواياته حارات القاهرة وعائلاتها عبر قرن كامل.',
    'picture': 'avatar://1',
  },
  {
    '_id': 'a2',
    'name': 'Ghassan Kanafani',
    'nameAr': 'غسان كنفاني',
    'bio':
        'Palestinian novelist, short story writer and journalist. His short, intense novels are among the founding works of modern Palestinian literature.',
    'bioAr':
        'روائي وقاص وصحفي فلسطيني. رواياته القصيرة المكثفة من الأعمال المؤسسة للأدب الفلسطيني الحديث.',
    'picture': 'avatar://2',
  },
  {
    '_id': 'a3',
    'name': 'Gibran Khalil Gibran',
    'nameAr': 'جبران خليل جبران',
    'bio':
        'Lebanese poet, painter and philosopher of the Mahjar school. His prose poetry, written in Arabic and English, is read all over the world.',
    'bioAr':
        'شاعر ورسام وفيلسوف لبناني من أدباء المهجر. يُقرأ نثره الشعري المكتوب بالعربية والإنجليزية في كل أنحاء العالم.',
    'picture': 'avatar://3',
  },
  {
    '_id': 'a4',
    'name': 'Ahmed Khaled Tawfik',
    'nameAr': 'أحمد خالد توفيق',
    'bio':
        'Egyptian physician and author, the godfather of Arabic thrillers and horror for young readers, and the writer of the dystopian novel Utopia.',
    'bioAr':
        'طبيب وكاتب مصري، عرّاب أدب الرعب والإثارة للشباب العرب، وكاتب رواية يوتوبيا.',
    'picture': 'avatar://4',
  },
  {
    '_id': 'a5',
    'name': 'Fyodor Dostoevsky',
    'nameAr': 'فيودور دوستويفسكي',
    'bio':
        'Russian novelist whose books explore guilt, faith and freedom with a psychological depth that shaped the modern novel.',
    'bioAr':
        'روائي روسي تغوص كتبه في الذنب والإيمان والحرية بعمق نفسي شكّل الرواية الحديثة.',
    'picture': 'avatar://5',
  },
  {
    '_id': 'a6',
    'name': 'Jane Austen',
    'nameAr': 'جين أوستن',
    'bio':
        'English novelist known for her sharp wit and her portraits of love, money and manners in the English countryside.',
    'bioAr':
        'روائية إنجليزية معروفة بسخريتها الذكية وتصويرها للحب والمال والأعراف في الريف الإنجليزي.',
    'picture': 'avatar://6',
  },
  {
    '_id': 'a7',
    'name': 'Taha Hussein',
    'nameAr': 'طه حسين',
    'bio':
        'Egyptian writer and thinker, called the Dean of Arabic Literature. He lost his sight as a child and became one of the great voices of Arab modernism.',
    'bioAr':
        'كاتب ومفكر مصري لُقّب بعميد الأدب العربي. فقد بصره طفلاً وصار من أبرز أصوات النهضة العربية.',
    'picture': 'avatar://7',
  },
  {
    '_id': 'a8',
    'name': 'George Orwell',
    'nameAr': 'جورج أورويل',
    'bio':
        'English novelist and essayist whose clear prose warned against propaganda and total power.',
    'bioAr':
        'روائي وكاتب مقالات إنجليزي حذّر نثره الواضح من الدعاية والسلطة المطلقة.',
    'picture': 'avatar://8',
  },
];

/// Books. `cover` uses the `cover://palette-motif` scheme, which the app
/// paints as an illustrated cover. Ebooks carry a bundled sample PDF.
const List<Map<String, dynamic>> seedBooks = [
  {
    '_id': 'b1',
    'title': 'Midaq Alley',
    'titleAr': 'زقاق المدق',
    'description':
        'A single Cairo alley during the Second World War: a café, a bakery, a barber and a young woman who dreams of leaving it all behind.',
    'descriptionAr':
        'زقاق واحد في القاهرة خلال الحرب العالمية الثانية: مقهى وفرن وحلاق، وفتاة شابة تحلم بالرحيل عن كل ذلك.',
    'author': 'a1',
    'cover': 'cover://0-6',
    'pulbishedDate': '1947-01-01',
    'copies': 6,
    'price': 45000,
    'priceForBorrow': 6000,
    'eBookPrice': 15000,
    'ebook': false,
  },
  {
    '_id': 'b2',
    'title': 'Palace Walk',
    'titleAr': 'بين القصرين',
    'description':
        'The first part of the Cairo Trilogy follows the family of al-Sayyid Ahmad Abd al-Jawad, strict at home and carefree outside, as a revolution grows in the streets.',
    'descriptionAr':
        'الجزء الأول من الثلاثية يتبع عائلة السيد أحمد عبد الجواد، الصارم في بيته والمرح خارجه، بينما تكبر الثورة في الشوارع.',
    'author': 'a1',
    'cover': 'cover://4-5',
    'pulbishedDate': '1956-01-01',
    'copies': 4,
    'price': 60000,
    'priceForBorrow': 8000,
    'eBookPrice': 20000,
    'ebook': false,
  },
  {
    '_id': 'b3',
    'title': 'The Harafish',
    'titleAr': 'ملحمة الحرافيش',
    'description':
        'Ten tales, one alley and many generations of the al-Nagi family, rising and falling between justice and power.',
    'descriptionAr':
        'عشر حكايات في حارة واحدة وأجيال متعاقبة من آل الناجي، تصعد وتهبط بين العدل والسلطة.',
    'author': 'a1',
    'cover': 'cover://7-0',
    'pulbishedDate': '1977-01-01',
    'copies': 3,
    'price': 55000,
    'priceForBorrow': 7000,
    'eBookPrice': 18000,
    'ebook': false,
  },
  {
    '_id': 'b4',
    'title': 'Men in the Sun',
    'titleAr': 'رجال في الشمس',
    'description':
        'Three men from three generations try to cross the desert into Kuwait hidden in the empty tank of a water truck.',
    'descriptionAr':
        'ثلاثة رجال من ثلاثة أجيال يحاولون عبور الصحراء إلى الكويت مختبئين في خزان شاحنة ماء فارغ.',
    'author': 'a2',
    'cover': 'cover://3-2',
    'pulbishedDate': '1963-01-01',
    'copies': 5,
    'price': 30000,
    'priceForBorrow': 4000,
    'eBookPrice': 10000,
    'ebook': false,
  },
  {
    '_id': 'b5',
    'title': 'Returning to Haifa',
    'titleAr': 'عائد إلى حيفا',
    'description':
        'Twenty years after leaving, a couple returns to their old house in Haifa to look for the son they lost on the day they fled.',
    'descriptionAr':
        'بعد عشرين عاماً يعود زوجان إلى بيتهما القديم في حيفا بحثاً عن الابن الذي فقداه يوم الرحيل.',
    'author': 'a2',
    'cover': 'cover://8-3',
    'pulbishedDate': '1969-01-01',
    'copies': 2,
    'price': 28000,
    'priceForBorrow': 4000,
    'eBookPrice': 9000,
    'ebook': false,
  },
  {
    '_id': 'b6',
    'title': 'The Prophet',
    'titleAr': 'النبي',
    'description':
        'Before boarding the ship home, the prophet Almustafa answers the questions of the people of Orphalese about love, work, children, freedom and death.',
    'descriptionAr':
        'قبل أن يركب السفينة عائداً، يجيب المصطفى أهل أورفليس عن أسئلتهم في الحب والعمل والأبناء والحرية والموت.',
    'author': 'a3',
    'cover': 'cover://1-4',
    'pulbishedDate': '1923-09-23',
    'copies': 9,
    'price': 25000,
    'priceForBorrow': 3000,
    'eBookPrice': 8000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/the_quiet_reading_room.pdf',
  },
  {
    '_id': 'b7',
    'title': 'Broken Wings',
    'titleAr': 'الأجنحة المتكسرة',
    'description':
        'A young man in Beirut falls in love with Selma Karamy, whose future has already been decided by the wealth and power of others.',
    'descriptionAr':
        'شاب في بيروت يحب سلمى كرامة، التي قرر مالُ الآخرين ونفوذهم مستقبلها مسبقاً.',
    'author': 'a3',
    'cover': 'cover://5-1',
    'pulbishedDate': '1912-01-01',
    'copies': 7,
    'price': 22000,
    'priceForBorrow': 3000,
    'eBookPrice': 7000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/letters_to_a_young_reader.pdf',
  },
  {
    '_id': 'b8',
    'title': 'Utopia',
    'titleAr': 'يوتوبيا',
    'description':
        'In 2023 the rich live behind the walls of a gated city on the coast. One bored young man decides to go hunting among the poor outside.',
    'descriptionAr':
        'في عام 2023 يعيش الأثرياء خلف أسوار مدينة مغلقة على الساحل، ويقرر شاب ضجر أن يخرج للصيد بين الفقراء.',
    'author': 'a4',
    'cover': 'cover://2-7',
    'pulbishedDate': '2008-01-01',
    'copies': 8,
    'price': 35000,
    'priceForBorrow': 5000,
    'eBookPrice': 12000,
    'ebook': false,
  },
  {
    '_id': 'b9',
    'title': 'Beyond Nature',
    'titleAr': 'ما وراء الطبيعة',
    'description':
        'Dr. Refaat Ismail, an elderly and sceptical haematologist, keeps running into the things he does not believe in.',
    'descriptionAr':
        'الدكتور رفعت إسماعيل، طبيب الدم العجوز المتشكك، يصطدم مراراً بأشياء لا يؤمن بوجودها.',
    'author': 'a4',
    'cover': 'cover://9-2',
    'pulbishedDate': '1993-01-01',
    'copies': 10,
    'price': 15000,
    'priceForBorrow': 2000,
    'eBookPrice': 5000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/the_quiet_reading_room.pdf',
  },
  {
    '_id': 'b10',
    'title': 'Crime and Punishment',
    'titleAr': 'الجريمة والعقاب',
    'description':
        'A poor former student in St Petersburg commits a murder to prove a theory, and then has to live with what he has done.',
    'descriptionAr':
        'طالب سابق فقير في سانت بطرسبرغ يرتكب جريمة ليثبت نظرية، ثم عليه أن يعيش مع ما فعله.',
    'author': 'a5',
    'cover': 'cover://6-3',
    'pulbishedDate': '1866-01-01',
    'copies': 4,
    'price': 70000,
    'priceForBorrow': 9000,
    'eBookPrice': 22000,
    'ebook': false,
  },
  {
    '_id': 'b11',
    'title': 'The Brothers Karamazov',
    'titleAr': 'الإخوة كارامازوف',
    'description':
        'Three brothers and their father in a small Russian town: a murder, a trial and the oldest questions about God and freedom.',
    'descriptionAr':
        'ثلاثة إخوة وأبوهم في بلدة روسية صغيرة: جريمة ومحاكمة وأقدم الأسئلة عن الله والحرية.',
    'author': 'a5',
    'cover': 'cover://0-0',
    'pulbishedDate': '1880-01-01',
    'copies': 3,
    'price': 90000,
    'priceForBorrow': 11000,
    'eBookPrice': 25000,
    'ebook': false,
  },
  {
    '_id': 'b12',
    'title': 'White Nights',
    'titleAr': 'الليالي البيضاء',
    'description':
        'Over four summer nights a lonely dreamer meets a young woman on a bridge in St Petersburg.',
    'descriptionAr':
        'خلال أربع ليالٍ صيفية يلتقي حالم وحيد بفتاة شابة على جسر في سانت بطرسبرغ.',
    'author': 'a5',
    'cover': 'cover://1-2',
    'pulbishedDate': '1848-01-01',
    'copies': 12,
    'price': 18000,
    'priceForBorrow': 2500,
    'eBookPrice': 6000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/letters_to_a_young_reader.pdf',
  },
  {
    '_id': 'b13',
    'title': 'Pride and Prejudice',
    'titleAr': 'كبرياء وتحامل',
    'description':
        'Elizabeth Bennet and the proud Mr Darcy misjudge each other again and again before they learn to see clearly.',
    'descriptionAr':
        'إليزابيث بينيت والسيد دارسي المتكبر يسيئان الحكم على بعضهما مرة بعد مرة قبل أن يتعلما الرؤية بوضوح.',
    'author': 'a6',
    'cover': 'cover://4-1',
    'pulbishedDate': '1813-01-28',
    'copies': 6,
    'price': 40000,
    'priceForBorrow': 5000,
    'eBookPrice': 9000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/letters_to_a_young_reader.pdf',
  },
  {
    '_id': 'b14',
    'title': 'Emma',
    'titleAr': 'إيما',
    'description':
        'Clever, rich and sure of herself, Emma Woodhouse plays matchmaker for her friends with mixed results.',
    'descriptionAr':
        'إيما وودهاوس الذكية والثرية والواثقة بنفسها تلعب دور الخاطبة لصديقاتها بنتائج متفاوتة.',
    'author': 'a6',
    'cover': 'cover://9-6',
    'pulbishedDate': '1815-12-23',
    'copies': 3,
    'price': 38000,
    'priceForBorrow': 5000,
    'eBookPrice': 9000,
    'ebook': false,
  },
  {
    '_id': 'b15',
    'title': 'The Days',
    'titleAr': 'الأيام',
    'description':
        'Taha Hussein tells his own childhood in a village of Upper Egypt, losing his sight and finding his way to al-Azhar.',
    'descriptionAr':
        'يروي طه حسين طفولته في قرية من صعيد مصر، وفقدان بصره، وطريقه إلى الأزهر.',
    'author': 'a7',
    'cover': 'cover://3-5',
    'pulbishedDate': '1929-01-01',
    'copies': 5,
    'price': 32000,
    'priceForBorrow': 4000,
    'eBookPrice': 10000,
    'ebook': false,
  },
  {
    '_id': 'b16',
    'title': 'Nineteen Eighty-Four',
    'titleAr': 'ألف وتسعمئة وأربعة وثمانون',
    'description':
        'Winston Smith works at the Ministry of Truth rewriting the past, until he begins to keep a secret diary.',
    'descriptionAr':
        'يعمل وينستون سميث في وزارة الحقيقة على إعادة كتابة الماضي، إلى أن يبدأ بكتابة يوميات سرية.',
    'author': 'a8',
    'cover': 'cover://7-4',
    'pulbishedDate': '1949-06-08',
    'copies': 7,
    'price': 42000,
    'priceForBorrow': 5500,
    'eBookPrice': 12000,
    'ebook': false,
  },
  {
    '_id': 'b17',
    'title': 'Animal Farm',
    'titleAr': 'مزرعة الحيوان',
    'description':
        'The animals of Manor Farm rise up against their farmer, and soon find out that some animals are more equal than others.',
    'descriptionAr':
        'تثور حيوانات مزرعة مانور على صاحبها، وسرعان ما تكتشف أن بعض الحيوانات أكثر مساواة من غيرها.',
    'author': 'a8',
    'cover': 'cover://2-3',
    'pulbishedDate': '1945-08-17',
    'copies': 11,
    'price': 20000,
    'priceForBorrow': 2500,
    'eBookPrice': 6000,
    'ebook': true,
    'pdfLink': 'asset://assets/books/the_quiet_reading_room.pdf',
  },
  {
    '_id': 'b18',
    'title': 'Sugar Street',
    'titleAr': 'السكرية',
    'description':
        'The last part of the Cairo Trilogy: the grandchildren of the family choose between faith, communism and the quiet life.',
    'descriptionAr':
        'الجزء الأخير من الثلاثية: أحفاد العائلة يختارون بين الإيمان والشيوعية والحياة الهادئة.',
    'author': 'a1',
    'cover': 'cover://5-7',
    'pulbishedDate': '1957-01-01',
    'copies': 2,
    'price': 60000,
    'priceForBorrow': 8000,
    'eBookPrice': 20000,
    'ebook': false,
  },
];

/// Libraries with the books they hold. A book may be in several libraries,
/// each with its own price.
const List<Map<String, dynamic>> seedLibraries = [
  {
    '_id': 'l1',
    'name': 'Al-Shahba Library',
    'nameAr': 'مكتبة الشهباء',
    'description':
        'A quiet two-floor library near the old city of Aleppo, with a reading garden and a large Arabic novels section.',
    'descriptionAr':
        'مكتبة هادئة من طابقين قرب مدينة حلب القديمة، فيها حديقة للقراءة وقسم كبير للرواية العربية.',
    'lat': 36.2021,
    'lng': 37.1343,
    'books': {
      'b1': 1.0,
      'b2': 1.0,
      'b3': 1.0,
      'b4': 1.0,
      'b6': 1.0,
      'b8': 1.0,
      'b15': 1.0,
      'b16': 1.0,
      'b18': 1.0,
    },
  },
  {
    '_id': 'l2',
    'name': 'Bab al-Faraj Library',
    'nameAr': 'مكتبة باب الفرج',
    'description':
        'Next to the clock tower of Bab al-Faraj. Known for its translated world classics and student discounts.',
    'descriptionAr':
        'بجانب ساعة باب الفرج. معروفة بالكلاسيكيات العالمية المترجمة وحسومات الطلاب.',
    'lat': 36.2051,
    'lng': 37.1562,
    'books': {
      'b10': 1.0,
      'b11': 0.95,
      'b12': 1.0,
      'b13': 1.0,
      'b14': 1.0,
      'b16': 0.9,
      'b17': 1.0,
      'b1': 1.1,
    },
  },
  {
    '_id': 'l3',
    'name': 'Jasmine Library',
    'nameAr': 'مكتبة الياسمين',
    'description':
        'A family bookshop in old Damascus, between jasmine trees and stone arches, open late every evening.',
    'descriptionAr':
        'مكتبة عائلية في دمشق القديمة بين أشجار الياسمين والأقواس الحجرية، تفتح حتى وقت متأخر كل مساء.',
    'lat': 33.5112,
    'lng': 36.3065,
    'books': {
      'b5': 1.0,
      'b6': 0.9,
      'b7': 1.0,
      'b9': 1.0,
      'b12': 1.1,
      'b15': 1.0,
      'b4': 0.95,
    },
  },
  {
    '_id': 'l4',
    'name': 'Dar Al-Qalam',
    'nameAr': 'دار القلم',
    'description':
        'A modern library on Abu Rummaneh street with a café, a kids corner and weekly book clubs.',
    'descriptionAr':
        'مكتبة حديثة في شارع أبو رمانة فيها مقهى وركن للأطفال ونوادٍ أسبوعية للقراءة.',
    'lat': 33.5166,
    'lng': 36.2828,
    'books': {
      'b8': 0.95,
      'b9': 1.0,
      'b10': 1.05,
      'b13': 0.9,
      'b16': 1.0,
      'b17': 0.9,
      'b2': 1.0,
      'b3': 1.1,
    },
  },
];

/// Accounts. Passwords are plain text because this is a demo server.
const List<Map<String, dynamic>> seedUsers = [
  {
    '_id': 'u1',
    'firstName': 'Sara',
    'lastName': 'Haddad',
    'age': 24,
    'email': 'demo@maktabty.app',
    'password': '12345678',
    'role': 'user',
    'image': 'avatar://11',
  },
  {
    '_id': 'u2',
    'firstName': 'Omar',
    'lastName': 'Saleh',
    'age': 38,
    'email': 'librarian@maktabty.app',
    'password': '12345678',
    'role': 'librarian',
    'image': 'avatar://12',
    'library': 'l1',
  },
  {
    '_id': 'u3',
    'firstName': 'Lina',
    'lastName': 'Khoury',
    'age': 29,
    'email': 'lina@maktabty.app',
    'password': '12345678',
    'role': 'user',
    'image': 'avatar://13',
  },
  {
    '_id': 'u4',
    'firstName': 'Yazan',
    'lastName': 'Darwish',
    'age': 21,
    'email': 'yazan@maktabty.app',
    'password': '12345678',
    'role': 'user',
    'image': 'avatar://14',
  },
  {
    '_id': 'u5',
    'firstName': 'Maya',
    'lastName': 'Nasser',
    'age': 33,
    'email': 'maya@maktabty.app',
    'password': '12345678',
    'role': 'user',
    'image': 'avatar://15',
  },
];

const List<Map<String, dynamic>> seedReviews = [
  {
    'id': 'r1',
    'book': 'b1',
    'user': 'u3',
    'rating': 5,
    'comment': 'كل شخصية في الزقاق تبقى معك بعد أن تغلق الكتاب.',
  },
  {
    'id': 'r2',
    'book': 'b1',
    'user': 'u4',
    'rating': 4,
    'comment': 'Slow at first, then impossible to put down.',
  },
  {
    'id': 'r3',
    'book': 'b6',
    'user': 'u5',
    'rating': 5,
    'comment': 'أعود إليه كل سنة وأجد فيه شيئاً جديداً.',
  },
  {
    'id': 'r4',
    'book': 'b6',
    'user': 'u3',
    'rating': 5,
    'comment': 'The chapter on work is my favourite page in any book.',
  },
  {
    'id': 'r5',
    'book': 'b4',
    'user': 'u4',
    'rating': 5,
    'comment': 'قصيرة وقاسية وجميلة. النهاية لا تُنسى.',
  },
  {
    'id': 'r6',
    'book': 'b8',
    'user': 'u5',
    'rating': 4,
    'comment': 'مخيفة لأنها تبدو قريبة جداً من الواقع.',
  },
  {
    'id': 'r7',
    'book': 'b10',
    'user': 'u3',
    'rating': 5,
    'comment': 'Heavy, long and worth every page.',
  },
  {
    'id': 'r8',
    'book': 'b12',
    'user': 'u5',
    'rating': 4,
    'comment': 'A tender little book for a rainy evening.',
  },
  {
    'id': 'r9',
    'book': 'b13',
    'user': 'u4',
    'rating': 5,
    'comment': 'Funnier than I expected. Elizabeth is wonderful.',
  },
  {
    'id': 'r10',
    'book': 'b16',
    'user': 'u3',
    'rating': 5,
    'comment': 'قرأتها مرتين ولا تزال تقلقني.',
  },
  {
    'id': 'r11',
    'book': 'b17',
    'user': 'u4',
    'rating': 4,
    'comment': 'Simple on the surface, sharp underneath.',
  },
  {
    'id': 'r12',
    'book': 'b15',
    'user': 'u5',
    'rating': 5,
    'comment': 'لغة طه حسين وحدها سبب كافٍ لقراءتها.',
  },
  {
    'id': 'r13',
    'book': 'b2',
    'user': 'u3',
    'rating': 4,
    'comment': 'بداية رائعة للثلاثية.',
  },
  {
    'id': 'r14',
    'book': 'b9',
    'user': 'u4',
    'rating': 4,
    'comment': 'رفعت إسماعيل أصدق بطل خائف قرأت عنه.',
  },
  {
    'id': 'r15',
    'book': 'b7',
    'user': 'u5',
    'rating': 4,
    'comment': 'حزين وشاعري.',
  },
  {
    'id': 'r16',
    'book': 'b11',
    'user': 'u3',
    'rating': 5,
    'comment': 'The Grand Inquisitor chapter alone is worth it.',
  },
];

/// What the demo reader already owns, so the bookshelf is not empty.
const List<Map<String, dynamic>> seedBookings = [
  {
    '_id': 'k1',
    'user': 'u1',
    'book': 'b6',
    'type': 'buy',
    'price': 8000,
    'createdAt': '2026-12-01T10:00:00.000Z',
  },
  {
    '_id': 'k2',
    'user': 'u1',
    'book': 'b1',
    'type': 'buy',
    'price': 45000,
    'createdAt': '2026-12-05T10:00:00.000Z',
  },
  {
    '_id': 'k3',
    'user': 'u1',
    'book': 'b16',
    'type': 'borrow',
    'price': 5500,
    'createdAt': '2026-12-12T10:00:00.000Z',
  },
  {
    '_id': 'k4',
    'user': 'u1',
    'book': 'b12',
    'type': 'buy',
    'price': 6000,
    'createdAt': '2026-12-18T10:00:00.000Z',
  },
  {
    '_id': 'k5',
    'user': 'u3',
    'book': 'b1',
    'type': 'borrow',
    'price': 6000,
    'createdAt': '2026-12-20T10:00:00.000Z',
  },
  {
    '_id': 'k6',
    'user': 'u4',
    'book': 'b3',
    'type': 'buy',
    'price': 55000,
    'createdAt': '2026-12-21T10:00:00.000Z',
  },
  {
    '_id': 'k7',
    'user': 'u5',
    'book': 'b2',
    'type': 'borrow',
    'price': 8000,
    'createdAt': '2026-12-22T10:00:00.000Z',
  },
  {
    '_id': 'k8',
    'user': 'u3',
    'book': 'b16',
    'type': 'buy',
    'price': 42000,
    'createdAt': '2026-12-23T10:00:00.000Z',
  },
];
