
import 'package:expence_manager_application/model/cardmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State createState() => HomepageState();
}

class HomepageState extends State {
  TextEditingController dateController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  List<Cardmodel> cardlist = [
    Cardmodel(
        category: "medicine",
        description: "asdfghj",
        date: "13 june",
        amount: "300"),
    Cardmodel(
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
                  "assets/logo.png",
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
                      width: 90,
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
                        SizedBox(
                          height: 20,
                          width: 20,
                          child: Image.asset("assets/Subtract.png"),
                        ),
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

  void showbottomsheet() {
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (context) {
          return Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  top: 15,
                  right: 15,
                  left: 15),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Date",
                      style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: 375,
                      height: 40,
                      child: TextField(
                        controller: dateController,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(191, 189, 189, 1)))),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Amount",
                      style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: 375,
                      height: 40,
                      child: TextField(
                        controller: amountController,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(191, 189, 189, 1)))),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Category",
                      style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: 375,
                      height: 40,
                      child: TextField(
                        controller: categoryController,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(191, 189, 189, 1)))),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Description",
                      style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: 375,
                      height: 40,
                      child: TextField(
                        controller: descriptionController,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Color.fromRGBO(191, 189, 189, 1)))),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: ElevatedButton(
                          onPressed: () {
                            if (dateController.text.trim().isNotEmpty &&
                                descriptionController.text.trim().isNotEmpty &&
                                amountController.text.trim().isNotEmpty &&
                                categoryController.text.trim().isNotEmpty) {
                              cardlist.add(Cardmodel(
                                  category: categoryController.text,
                                  description: descriptionController.text,
                                  date: dateController.text,
                                  amount: amountController.text));
                            }
                            Navigator.of(context).pop();
                            categoryController.clear();
                            descriptionController.clear();
                            dateController.clear();
                            amountController.clear();
                          },
                          style: const ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                  Color.fromRGBO(14, 161, 125, 1))),
                          child: Text(
                            "ADD",
                            style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                          )),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ]));
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          ListView.builder(
              shrinkWrap: true,
              itemCount: cardlist.length,
              itemBuilder: (BuildContext context, int index) {
                return card(index);
              }),
          const Spacer(),
          GestureDetector(
            onTap: () {
              showbottomsheet();
            },
            child: Container(
              width: 200,
              height: 50,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  boxShadow: [BoxShadow(offset: Offset(0, 4), blurRadius: 4)],
                  color: Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/add_icon.png"),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Add Transaction",
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w500),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 40,
          )
        ],
      ),
    );
  }
}
