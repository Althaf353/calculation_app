import 'package:calculators/presentation/screen/calculator_screen.dart';
import 'package:calculators/presentation/screen/circle_screen.dart';
import 'package:calculators/presentation/screen/parallelogram_screen.dart';
import 'package:calculators/presentation/screen/rectangle_screen.dart';
import 'package:calculators/presentation/screen/rhombus_screen.dart';
import 'package:calculators/presentation/screen/square_screen.dart';
import 'package:calculators/presentation/screen/trapeze_screen.dart';
import 'package:calculators/presentation/screen/triangle_screen.dart';
import 'package:calculators/presentation/utils/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        centerTitle: true,
        title: Text(
          "Calculator",
          style: const TextStyle(
            fontFamily: "PoppinsSemiBold",
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),
      // MENGGUNAKAN STACK UNTUK LATAR BELAKANG PENUH DAN KONTEN YANG BISA DI-SCROLL
      body: Stack(
        children: [
          // 1. Background Image (Tetap sebagai Container penuh)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration( // Ditambahkan const
              image: DecorationImage(
                image: AssetImage("assets/images/background.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. Konten Menu (Dibungkus dengan SingleChildScrollView agar bisa di-scroll)
          SingleChildScrollView( // <-- WIDGET KUNCI UNTUK SCROLLING
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50,), // Dikonversi ke const
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CalculatorScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Calculator ...
                            Image(
                              image: AssetImage("assets/images/ic_calculator.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Calculator",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Gap(40), // Dikonversi ke const

                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SquareScreen()), // Diubah ke SquareScreen untuk konsistensi
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Square ...
                            Image(
                              image: AssetImage("assets/images/ic_square.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Square", // Diperbaiki: Squere -> Square
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                // --- Row 2 ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenRectangle()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Rectangle ...
                            Image(
                              image: AssetImage("assets/images/ic_rectangle.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Rectangle",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Gap(40), // Dikonversi ke const

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenTriangle()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Triangle ...
                            Image(
                              image: AssetImage("assets/images/ic_triangle.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Triangle",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                // --- Row 3 ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenRhombus()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Rhombus ...
                            Image(
                              image: AssetImage("assets/images/ic_rhombus.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Rhombus",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Gap(40), // Dikonversi ke const

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenParallelogram()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Parallelogram ...
                            Image(
                              image: AssetImage("assets/images/ic_parallelogram.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Parallelogram",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                // --- Row 4 ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenCircle()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Circle ...
                            Image(
                              image: AssetImage("assets/images/ic_circle.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Circle",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Gap(40), // Dikonversi ke const

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ScreenTrapeze()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column( // Dikonversi ke const
                          children: [
                            // ... Konten Trapeze ...
                            Image(
                              image: AssetImage("assets/images/ic_trapeze.png"),
                              width: 120,
                              height: 120,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Trapeze",
                              style:
                              TextStyle(
                                fontFamily: "PoppinsMedium",
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Tambahkan padding ekstra di bawah agar konten terakhir tidak terpotong
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}