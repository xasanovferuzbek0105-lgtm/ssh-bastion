# Himoyalangan SSH bastion (Docker lab)

Ichki serverga faqat bitta bastion (jump host) orqali kiriladi.

## Sxema

Mijoz (Windows) -> 127.0.0.1:2222 -> bastion -> server:22 (ichki tarmoq)

## Himoya choralari

* Faqat kalit bilan kirish, parol va root o'chirilgan
* AllowUsers: bastionda jump, serverda admin
* Bastionda tunnel faqat server:22 ga (PermitOpen)
* Server porti tashqariga ochilmagan (internal tarmoq)
* OpenSSH 10 PerSourcePenalties (brute-force himoyasi)

## Sinovlar

|Sinov|Natija|
|-|-|
|Root bilan kirish|Rad etildi|
|Kalitsiz kirish|Rad etildi|
|localhost:22 ga tunnel|administratively prohibited|
|server:22 ga tunnel|Ishladi|
|Noto'g'ri kalit, 10 urinish|4 tadan keyin 20 soniya blok|

## Topilma

Docker'da barcha ulanishlar bastionga bitta IP'dan ko'ringan. Shu sababli
blok paytida to'g'ri kalit ham o'tmadi: hujumchi bilan bir IP ortidagi
foydalanuvchi vaqtincha kira olmay qolishi mumkin.
Blok yechilgach, kirish tiklandi.


Qo'shimcha sinov: serverdan internetga ping - Network unreachable (ichki tarmoq izolyatsiyasi ishlaydi).
