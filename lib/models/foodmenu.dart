enum FoodType {
  thai('อาหารไทย'),
  chinese('อาหารจีน'),
  japanese('อาหารญี่ปุ่น'),
  korean('อาหารเกาหลี'),
  western('อาหารฝรั่ง'),
  dessert('ของหวาน');

  const FoodType(this.type);
  final String type;
}

// Enum สำหรับอิโมจิอาหาร
enum FoodPic {
  menu1('ผัดไทย', '🍜'),
  menu2('ต้มยำกุ้ง', '🍲'),
  menu3('ส้มตำ', '🥗'),
  menu4('สเต็กหมู', '🥩'),
  menu5('ข้าวผัด', '🍛'),
  menu6('ก๋วยเตี๋ยว', '🍜'),
  menu7('ข้าวเหนียวมะม่วง', '🍮'),
  menu8('พิซซ่า', '🍕');

  const FoodPic(this.namefood, this.image);
  final String namefood;
  final String image;
}

// Class สำหรับ Data Model ของเมนูอาหาร
class FoodMenu {
  String name;
  String type;
  String component;
  double price;
  String img; // URL รูปภาพ
  FoodPic? foodpic; // อิโมจิที่เลือก

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.img,
    this.foodpic,
  });
}

// List ข้อมูลเมนูอาหาร
List<FoodMenu> emp = [
  FoodMenu(
    name: 'ผัดไทย',
    type: 'อาหารไทย',
    component: 'เส้นจันท์ กุ้ง ไข่ ถั่วงอก',
    price: 55.0,
    img: 'https://images.deliveryhero.io/image/foodpanda/recipes/pad-thai.jpg',
    foodpic: FoodPic.menu1,
  ),
  FoodMenu(
    name: 'ต้มยำกุ้ง',
    type: 'อาหารไทย',
    component: 'กุ้ง เห็ด พริก มะนาว',
    price: 100.0,
    img: 'https://d3h1lg3ksw6i6b.cloudfront.net/media/image/2023/04/24/5608757681874e1ea5df1aa41d5b2e3d_How_To_Make_Tom_Yam_Kung_The_Epitome_Of_Delicious_And_Nutritious_Thai_Cuisine3.jpg',
    foodpic: FoodPic.menu2,
  ),
  FoodMenu(
    name: 'ส้มตำ',
    type: 'อาหารไทย',
    component: 'มะละกอ มะเขือเทศ ถั่วฝักยาว',
    price: 45.0,
    img: 'https://cms.dmpcdn.com/travel/2020/04/08/74e0a420-795d-11ea-b4e9-0984d8e8648f_original.jpg',
    foodpic: FoodPic.menu3,
  ),
  FoodMenu(
    name: 'สเต็กหมู',
    type: 'อาหารฝรั่ง',
    component: 'เนื้อหมู ซอส มันฝรั่ง',
    price: 119.0,
    img: 'https://www.unileverfoodsolutions.co.th/dam/global-ufs/mcos/sea/thailand/website/themes/tasty-thursday/own-thai-taste/ep9/tasty-thursday-ep9-1260-709.png',
    foodpic: FoodPic.menu4,
  ),
  FoodMenu(
    name: 'ข้าวผัด',
    type: 'อาหารไทย',
    component: 'ข้าว ไข่ หมู ผักกาด',
    price: 40.0,
    img: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=300',
    foodpic: FoodPic.menu5,
  ),
  FoodMenu(
    name: 'ก๋วยเตี๋ยว',
    type: 'อาหารไทย',
    component: 'เส้นก๋วยเตี๋ยว หมู ตับ ลูกชิ้น',
    price: 50.0,
    img: 'https://kindeeyunuea.com/wp-content/uploads/2023/08/TomYumKaiwan_55.jpg',
    foodpic: FoodPic.menu6,
  ),
  FoodMenu(
    name: 'ข้าวเหนียวมะม่วง',
    type: 'ของหวาน',
    component: 'ข้าวเหนียว มะม่วง กะทิ',
    price: 50.0,
    img: 'https://static.thairath.co.th/media/dFQROr7oWzulq5Fa5BgnmwjtvXKFcXLLYhDRT99eZSKMrXSp3ZeA6oM0aHrIV0RZaSc.jpg',
    foodpic: FoodPic.menu7,
  ),
];

// alias สำหรับใช้กับ item.dart เดิม
List<FoodMenu> foodMenus = emp;