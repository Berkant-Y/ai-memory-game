import '../models/card_model.dart';

class ThemeData {
  static const Map<CardTheme, List<Map<String, dynamic>>> themeCards = {
    CardTheme.animals: [
      {
        'name': 'Aslan',
        'imagePath': '🦁',
        'details': {
          'Yaşadığı Yer': 'Afrika savanları',
          'Kilosu': '150-250 kg',
          'Hikaye': 'Ormanların kralı aslan, güçlü ve cesur bir hayvandır. '
              'Ailesini korumak için her şeyi yapar.',
          'Özellik': 'Güçlü avlama yetenegi'
        }
      },
      {
        'name': 'Fil',
        'imagePath': '🐘',
        'details': {
          'Yaşadığı Yer': 'Afrika ve Asya',
          'Kilosu': '4000-7000 kg',
          'Hikaye': 'Dünyanın en büyük kara hayvanı olan fil, akıllı ve sosyal bir canlıdır.',
          'Özellik': 'Mükemmel hafıza'
        }
      },
      {
        'name': 'Kaplan',
        'imagePath': '🐅',
        'details': {
          'Yaşadığı Yer': 'Asya ormanları',
          'Kilosu': '140-300 kg',
          'Hikaye': 'Çizgili desenli kürke sahip kaplan, gece avlanan güçlü bir avcıdır.',
          'Özellik': 'Yalnız yaşar'
        }
      },
      {
        'name': 'Panda',
        'imagePath': '🐼',
        'details': {
          'Yaşadığı Yer': 'Çin bambu ormanları',
          'Kilosu': '80-120 kg',
          'Hikaye': 'Sevimli görünümüyle ünlü panda, bambu yemeyi çok sever.',
          'Özellik': 'Günde 12-16 saat uyur'
        }
      },
      {
        'name': 'Zürafa',
        'imagePath': '🦒',
        'details': {
          'Yaşadığı Yer': 'Afrika savanları',
          'Kilosu': '800-1200 kg',
          'Hikaye': 'Dünyanın en uzun hayvanı olan zürafa, '
              'yüksek ağaçların yapraklarını yiyebilir.',
          'Özellik': '6 metre boyuna ulaşabilir'
        }
      },
      {
        'name': 'Köpek',
        'imagePath': '🐕',
        'details': {
          'Yaşadığı Yer': 'İnsanlarla birlikte',
          'Kilosu': '5-90 kg (cinsine göre)',
          'Hikaye': 'İnsanın en sadık dostu olan köpek, binlerce yıldır insanlarla yaşar.',
          'Özellik': 'Çok sadık ve akıllı'
        }
      },
      {
        'name': 'Kedi',
        'imagePath': '🐱',
        'details': {
          'Yaşadığı Yer': 'İnsanlarla birlikte',
          'Kilosu': '3-7 kg',
          'Hikaye': 'Sevimli ve bağımsız yapısıyla bilinen kedi, temizliğine çok önem verir.',
          'Özellik': 'Çok temiz ve çevik'
        }
      },
      {
        'name': 'Balık',
        'imagePath': '🐟',
        'details': {
          'Yaşadığı Yer': 'Denizler, göller, nehirler',
          'Kilosu': 'Çeşitli (gram-ton arası)',
          'Hikaye': 'Suda yaşayan balıklar, solungaçlarıyla nefes alır ve '
              'yüzgeçleriyle hareket eder.',
          'Özellik': 'Suda yaşar'
        }
      }
    ],
    
    CardTheme.fruits: [
      {
        'name': 'Elma',
        'imagePath': '🍎',
        'details': {
          'Yetiştiği Bölge': 'Ilıman iklim bölgeleri',
          'Faydası': 'C vitamini açısından zengin',
          'Hikaye': 'Günde bir elma, doktoru uzak tutar. Elma, sağlıklı yaşamın sembolüdür.',
          'Özellik': 'Lif açısından zengin'
        }
      },
      {
        'name': 'Muz',
        'imagePath': '🍌',
        'details': {
          'Yetiştiği Bölge': 'Tropik bölgeler',
          'Faydası': 'Potasyum ve enerji sağlar',
          'Hikaye': 'Sporcu dostu muz, hızlı enerji verir ve kas kramplarını önler.',
          'Özellik': 'Doğal şeker içerir'
        }
      },
      {
        'name': 'Portakal',
        'imagePath': '🍊',
        'details': {
          'Yetiştiği Bölge': 'Akdeniz iklimi',
          'Faydası': 'C vitamini deposu',
          'Hikaye': 'Portakal, bağışıklık sistemini güçlendirir ve soğuk algınlığından korur.',
          'Özellik': 'Antioksidan içerir'
        }
      },
      {
        'name': 'Üzüm',
        'imagePath': '🍇',
        'details': {
          'Yetiştiği Bölge': 'Akdeniz ve Ege bölgeleri',
          'Faydası': 'Antioksidan ve resveratrol',
          'Hikaye': 'Üzüm, binlerce yıldır insanlık tarafından yetiştirilen değerli bir meyvedir.',
          'Özellik': 'Kalp sağlığına iyi'
        }
      },
      {
        'name': 'Çilek',
        'imagePath': '🍓',
        'details': {
          'Yetiştiği Bölge': 'Serin ve nemli bölgeler',
          'Faydası': 'C vitamini ve folat',
          'Hikaye': 'Kırmızı rengi ve tatlı kokusuyla çilek, bahçelerin prensesidir.',
          'Özellik': 'Düşük kalorili'
        }
      },
      {
        'name': 'Şeftali',
        'imagePath': '🍑',
        'details': {
          'Yetiştiği Bölge': 'Ilıman iklim bölgeleri',
          'Faydası': 'A vitamini ve lif',
          'Hikaye': 'Kadifemsi kabuğuyla şeftali, yazın en sevilen meyvelerinden biridir.',
          'Özellik': 'Cilt sağlığına iyi'
        }
      },
      {
        'name': 'Ananas',
        'imagePath': '🍍',
        'details': {
          'Yetiştiği Bölge': 'Tropik bölgeler',
          'Faydası': 'Bromelain enzimi',
          'Hikaye': 'Ananas, sindirime yardımcı enzimlerle dolu tropik bir meyvedir.',
          'Özellik': 'Sindirim dostu'
        }
      },
      {
        'name': 'Kiraz',
        'imagePath': '🍒',
        'details': {
          'Yetiştiği Bölge': 'Serin iklim bölgeleri',
          'Faydası': 'Antioksidan ve melatonin',
          'Hikaye': 'Kiraz, uykuya yardımcı doğal melatonin içeren nadir meyvelerdendir.',
          'Özellik': 'Uyku kalitesini artırır'
        }
      }
    ],
    
    CardTheme.countries: [
      {
        'name': 'Türkiye',
        'imagePath': '🇹🇷',
        'details': {
          'Başkent': 'Ankara',
          'Nüfus': '84 milyon',
          'Kıta': 'Avrupa ve Asya',
          'Hikaye': 'Türkiye, iki kıtayı birleştiren köprü ülkesidir. '
              'Zengin tarihi ve kültürüyle ünlüdür.',
          'Özellik': 'Boğazlarla çevrili'
        }
      },
      {
        'name': 'Almanya',
        'imagePath': '🇩🇪',
        'details': {
          'Başkent': 'Berlin',
          'Nüfus': '83 milyon',
          'Kıta': 'Avrupa',
          'Hikaye': 'Almanya, Avrupa\'nın ekonomik lideri ve teknoloji merkezi olarak bilinir.',
          'Özellik': 'Güçlü endüstri'
        }
      },
      {
        'name': 'Japonya',
        'imagePath': '🇯🇵',
        'details': {
          'Başkent': 'Tokyo',
          'Nüfus': '125 milyon',
          'Kıta': 'Asya',
          'Hikaye': 'Japonya, teknoloji ve geleneklerin mükemmel uyumunu yaşatan ada ülkesidir.',
          'Özellik': 'Teknoloji lideri'
        }
      },
      {
        'name': 'Brezilya',
        'imagePath': '🇧🇷',
        'details': {
          'Başkent': 'Brasília',
          'Nüfus': '215 milyon',
          'Kıta': 'Güney Amerika',
          'Hikaye': 'Brezilya, Amazon ormanları ve karnavalleriyle ünlü renkli bir ülkedir.',
          'Özellik': 'Amazon ormanları'
        }
      },
      {
        'name': 'Fransa',
        'imagePath': '🇫🇷',
        'details': {
          'Başkent': 'Paris',
          'Nüfus': '68 milyon',
          'Kıta': 'Avrupa',
          'Hikaye': 'Fransa, sanat, moda ve gastronomi konularında dünya lideridir.',
          'Özellik': 'Kültür merkezi'
        }
      },
      {
        'name': 'İngiltere',
        'imagePath': '🇬🇧',
        'details': {
          'Başkent': 'Londra',
          'Nüfus': '67 milyon',
          'Kıta': 'Avrupa',
          'Hikaye': 'İngiltere, kraliyet geleneği ve tarihi şehirleriyle ünlü ada ülkesidir.',
          'Özellik': 'Kraliyet geleneği'
        }
      },
      {
        'name': 'Kanada',
        'imagePath': '🇨🇦',
        'details': {
          'Başkent': 'Ottawa',
          'Nüfus': '38 milyon',
          'Kıta': 'Kuzey Amerika',
          'Hikaye': 'Kanada, geniş doğal alanları ve çok kültürlü yapısıyla bilinir.',
          'Özellik': 'Doğal güzellikler'
        }
      },
      {
        'name': 'Avustralya',
        'imagePath': '🇦🇺',
        'details': {
          'Başkent': 'Canberra',
          'Nüfus': '26 milyon',
          'Kıta': 'Okyanusya',
          'Hikaye': 'Avustralya, benzersiz vahşi yaşamı ve kıta büyüklüğündeki ada ülkesidir.',
          'Özellik': 'Benzersiz fauna'
        }
      }
    ],
    
    CardTheme.colors: [
      {
        'name': 'Kırmızı',
        'imagePath': '🔴',
        'details': null
      },
      {
        'name': 'Mavi',
        'imagePath': '🔵',
        'details': null
      },
      {
        'name': 'Yeşil',
        'imagePath': '🟢',
        'details': null
      },
      {
        'name': 'Sarı',
        'imagePath': '🟡',
        'details': null
      },
      {
        'name': 'Mor',
        'imagePath': '🟣',
        'details': null
      },
      {
        'name': 'Turuncu',
        'imagePath': '🟠',
        'details': null
      },
      {
        'name': 'Beyaz',
        'imagePath': '🤍',
        'details': null
      },
      {
        'name': 'Siyah',
        'imagePath': '🖤',
        'details': null
      }
    ]
  };

  static List<CardModel> getCardsForTheme(CardTheme theme) {
    final themeData = themeCards[theme] ?? [];
    final List<CardModel> cards = [];
    
    // Her karttan iki tane oluştur (eşleştirme için)
    for (int i = 0; i < themeData.length; i++) {
      final cardData = themeData[i];
      
      // İlk kart
      cards.add(CardModel(
        id: '${theme.name}_${i}_1',
        name: cardData['name'],
        imagePath: cardData['imagePath'],
        theme: theme,
        details: cardData['details'],
      ));
      
      // İkinci kart (eşi)
      cards.add(CardModel(
        id: '${theme.name}_${i}_2',
        name: cardData['name'],
        imagePath: cardData['imagePath'],
        theme: theme,
        details: cardData['details'],
      ));
    }
    
    // Kartları karıştır
    cards.shuffle();
    return cards;
  }
}
