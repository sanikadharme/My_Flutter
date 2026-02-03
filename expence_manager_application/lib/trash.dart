
import 'package:expence_manager_application/model/trashcardmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Trash extends StatefulWidget {
  const Trash({super.key});

  @override
  State<StatefulWidget> createState() => TrashState();
}

class TrashState extends State {
  List<Trashcardmodel> cardlist = [
    Trashcardmodel(
        category: "medicine",
        description: "asdfghj",
        date: "13 june",
        amount: "300"),
    Trashcardmodel(
        category: "food",
        description: "asdfghj",
        date: "18 june",
        amount: "500")
  ];

  Widget card(int index) {
    return Container(
        decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(width: 1, color: Colors.grey))),
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            SizedBox(
                height: 70,
                width: 70,
                child: Image.asset(
                  "assets/trash_subtract.png",
                  fit: BoxFit.scaleDown,
                )),
            const SizedBox(
              width: 15,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 100,
                      child: Text(
                        cardlist[index].category,
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w400),
                      ),
                    ),
                    const SizedBox(
                      width: 150,
                    ),
                    Row(
                      children: [
                        Text(
                          cardlist[index].amount,
                          style: GoogleFonts.poppins(
                              fontSize: 18, fontWeight: FontWeight.w400),
                        )
                      ],
                    )
                  ],
                ),
                Text(
                  cardlist[index].description,
                  style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromRGBO(0, 0, 0, 0.8)),
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    const SizedBox(
                      width: 250,
                    ),
                    Text(
                      cardlist[index].date,
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(0, 0, 0, 0.6)),
                    )
                  ],
                )
              ],
            )
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        body: Column(children: [
          ListView.builder(
              shrinkWrap: true,
              itemCount: cardlist.length,
              itemBuilder: (BuildContext context, int index) {
                return card(index);
              }),
        ]));
  }
}
