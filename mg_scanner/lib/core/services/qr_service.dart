enum QRType {
  url,
  upi,
  whatsapp,
  instagram,
  phone,
  email,
  text
}

class QRParserService {
  QRType detectType(String data) {
    if (data.startsWith("upi://")) return QRType.upi;
    if (data.contains("wa.me") || data.contains("whatsapp")) {
      return QRType.whatsapp;
    }
    if (data.contains("instagram.com")) return QRType.instagram;
    if (data.startsWith("http")) return QRType.url;
    if (data.startsWith("tel:")) return QRType.phone;
    if (data.startsWith("mailto:")) return QRType.email;

    return QRType.text;
  }
}