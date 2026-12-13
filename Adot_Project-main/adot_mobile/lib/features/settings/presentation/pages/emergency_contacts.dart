import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/settings/domain/entities/emergency_contact.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/emergency_contact_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmergencyContacts extends StatelessWidget {
  const EmergencyContacts({super.key});
  @override
  Widget build(BuildContext context) {
    List<EmergencyContactEntity> emergencyContacts = [
      EmergencyContactEntity(
          title: {
            "English": "Saint Gabriel Hospital",
            "Amharic": "ቅዱስ ገብርኤል ሆስፒታል"
          },
          phone: "+251 911 677 777",
          map:
              "https://www.google.com/maps/place/Saint+Gabriel+General+Hospital/@9.0098227,38.7892123,15z/data=!4m6!3m5!1s0x164b853e2a76875f:0x1114d02c6849a016!8m2!3d9.0098227!4d38.7892123!16s%2Fg%2F11fn0d3r9y?entry=ttu"),
      EmergencyContactEntity(
          title: {
            "English": "Nexus Hospital",
            "Amharic": "ኔክሰስ ሆስፒታል",
          },
          phone: "+251 911 599 999",
          map:
              "https://www.google.com/maps/place/Nexus+Physiotherapy+and+Stroke+Rehabilitation+Specialized+Clinic/@9.0153125,38.8510625,15z/data=!4m6!3m5!1s0x164b9b84f44c4685:0x6d78fbe8ae60f90b!8m2!3d9.0153125!4d38.8510625!16s%2Fg%2F11fnp9wzb5?entry=ttu"),
      EmergencyContactEntity(
          title: {
            "English": "Tikur Anbessa Hospital",
            "Amharic": "ጥቁር አንበሳ ሆስፒታል",
          },
          phone: "+251 11 157 0011",
          map:
              "https://www.google.com/maps/place/Tikur+Anbessa+Teaching+Hospital/@8.987428,38.7558722,15z/data=!4m6!3m5!1s0x164b855159470533:0xb0100d2a8c290a8e!8m2!3d8.987428!4d38.7558722!16s%2Fg%2F11t04qhfnv?entry=ttu"),
      EmergencyContactEntity(
          title: {
            "English": "Menelik II Hospital",
            "Amharic": "ምኒልክ ሆስፒታል",
          },
          phone: "+251 11 155 0022",
          map:
              "https://www.google.com/maps/place/Menelik+II+Hospital,+Addis+Ababa/data=!4m2!3m1!1s0x164b8f790be3e4bb:0x7020dd3ca283f4b4?sa=X&ved=2ahUKEwiB8NSWlJ2CAxXFQ_EDHTzYDeoQ8gF6BAgMEAA&ved=2ahUKEwiB8NSWlJ2CAxXFQ_EDHTzYDeoQ8gF6BAgNEAI"),
      EmergencyContactEntity(
          title: {
            "English": "St. Paul's Hospital",
            "Amharic": "የቅዱስ ጳውሎስ ሆስፒታል",
          },
          phone: "+251 11 155 0033",
          map:
              "https://www.google.com/maps/place/St.Paulos+Hospital/@9.047605,38.7276472,15z/data=!4m6!3m5!1s0x164b88afe0282569:0xdc11a3fc3a34debf!8m2!3d9.047605!4d38.7276472!16s%2Fm%2F0h51q30?entry=ttu"),
      EmergencyContactEntity(title: {
        "English": "Addis Ababa City Ambulance Service",
        "Amharic": "የአዲስ አበባ ከተማ አምቡላንስ አገልግሎት",
      }, phone: "911", map: "https://maps.google.com/?cid=567585474042731221"),
      EmergencyContactEntity(title: {
        "English":
            "Tebita Ambulance and Pre-Hospital Emergency Medical Services",
        "Amharic": "ጠብታ አምቡላንስ እና ቅድመ-ሆስፒታል የድንገተኛ ህክምና አገልግሎት",
      }, phone: "8035", map: "https://maps.google.com/?cid=567585474042731221"),
      EmergencyContactEntity(
          title: {
            "English": "East Africa Emergency Services (EAES)",
            "Amharic": "የምስራቅ አፍሪካ የአደጋ ጊዜ አገልግሎት",
          },
          phone: "+251 11 896 4455",
          map: "https://maps.google.com/?cid=18092210101161748881"),
      EmergencyContactEntity(title: {
        "English": "Addis Ababa City Administration Emergency Services Office",
        "Amharic": "የአዲስ አበባ ከተማ አስተዳደር ድንገተኛ አገልግሎት ጽ/ቤት",
      }, phone: "+251 11 111 5348", map: ""),
    ];
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text("emergencyContacts".tr()),
        centerTitle: true,
      ),
      body: IntrinsicHeight(
        child: Container(
          // color: Colors.white,
          // margin: const EdgeInsets.only(top: 40),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          child: SingleChildScrollView(
            child: Column(
              children: emergencyContacts
                  .map((contact) => EmergencyContact(
                        title:
                            contact.title[UserSimplePrefernce.getLanguage()]!,
                        phoneNo: contact.phone,
                        map: contact.map,
                      ))
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}
