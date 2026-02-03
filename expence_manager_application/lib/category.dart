
import 'package:expence_manager_application/model/categorymodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<StatefulWidget> createState() => CategoryState();
}

class CategoryState extends State {
  TextEditingController categoryController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  List<Categorymodel> categorylist = [
    Categorymodel(category: "Medicine", imageURL: "assets/medicine.png"),
    Categorymodel(category: "Food", imageURL: "assets/food.png")
  ];

  Widget categoryCard(int index) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  alignment: Alignment.center,
                  title: Text(
                    "Delete Category",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  content: Text(
                    "Are you sure you want to delete selected category??",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w400),
                  ),
                  actionsAlignment: MainAxisAlignment.spaceEvenly,
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        categorylist.removeAt(index);
                        Navigator.pop(context);
                        setState(() {});
                      },
                      style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                              Color.fromRGBO(14, 161, 125, 1))),
                      child: Text(
                        "Delete",
                        style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Colors.white),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                              Color.fromRGBO(140, 128, 128, 0.2))),
                      child: Text(
                        "Cancel",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                );
              });
        },
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            boxShadow: [BoxShadow(offset: Offset(1, 2), blurRadius: 8)],
            color: Colors.white,
          ),
          child: Column(children: [
            SizedBox(
              height: 120,
              width: 120,
              child: Image.asset(
                categorylist[index].imageURL,
                fit: BoxFit.scaleDown,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              categorylist[index].category,
              style: GoogleFonts.poppins(
                  fontSize: 18, fontWeight: FontWeight.w500),
            )
          ]),
        ),
      ),
    );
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
                    Center(
                      child: Column(
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color.fromRGBO(140, 128, 128, 0.2)),
                            child: const Icon(Icons.image_outlined),
                          ),
                          Text(
                            "ADD",
                            style: GoogleFonts.poppins(
                                fontSize: 15, fontWeight: FontWeight.w400),
                          )
                        ],
                      ),
                    ),
                    Text(
                      "Image URL",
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
                    Center(
                      child: ElevatedButton(
                          onPressed: () {
                            if (categoryController.text.trim().isNotEmpty) {
                              categorylist.add(Categorymodel(
                                  category: categoryController.text,
                                  imageURL: imageController.text));
                            }
                            Navigator.of(context).pop();
                            categoryController.clear();
                            imageController.clear();
                            setState(() {});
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
          const SizedBox(
            height: 30,
          ),
          GridView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(left: 10, right: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2),
              itemCount: categorylist.length,
              itemBuilder: (BuildContext context, index) {
                return categoryCard(index);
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
                    "Add Category",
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
