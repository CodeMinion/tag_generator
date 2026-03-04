import 'package:another_brother/label_info.dart';
import 'package:another_brother/printer_info.dart' as abPi;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:tab_generator/model/tab_label_data.dart';

import 'model/tab_specification.dart';
import 'observable/tab_label_notifier.dart';
import 'observable/tab_specifications_notifier.dart';

import 'dart:ui' as ui;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (BuildContext context) {
              return TabLabelNotifier(labelData: TabLabelData(fontSize: 60));
            },
          ),
          ChangeNotifierProvider(
            create: (BuildContext context) {
              return TabSpecificationsNotifier(
                //tabSpecs: TabSpecification(width: 51, height: 13),
                tabSpecs: TabSpecification(width: 50.8, height: 13),
              );
            },
          ),
        ],
        builder: (BuildContext context, Widget? child) {
          return LabelEntryPage();
        },
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme
                  .of(context)
                  .textTheme
                  .headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class LabelEntryPage extends StatelessWidget {
  const LabelEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text("Tab Generator"),
      ),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(8.0), child: TabEntryForm()),
          PrintPreview(),
        ],
      ),
    );
  }
}

// TODO Add Entry form to allow the user to enter the text and customize the tab fronts.
class TabEntryForm extends StatefulWidget {
  const TabEntryForm({super.key});

  @override
  State<TabEntryForm> createState() => _TabEntryFormState();
}

class _TabEntryFormState extends State<TabEntryForm> {
  late TextEditingController _labelTextController;
  late TextEditingController _labelFontController;

  @override
  void initState() {
    super.initState();
    _labelFontController = TextEditingController();
    _labelTextController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _labelTextController.dispose();
    _labelFontController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TabLabelNotifier tabLabelNotifier = context.read();
    _labelTextController.text = tabLabelNotifier.labelData.labelText;
    _labelFontController.text = tabLabelNotifier.labelData.labelFontSize
        .toString();

    return Form(
      child: Column(
        children: [
          TextFormField(
            controller: _labelTextController,
            keyboardType: TextInputType.text,
            onChanged: (String? value) {
              tabLabelNotifier.labelData = tabLabelNotifier.labelData.copyWith(
                labelText: value,
              );
            },
            decoration: InputDecoration(labelText: "Tab Text"),
          ),
          TextFormField(
            controller: _labelFontController,
            onChanged: (String? value) {
              tabLabelNotifier.labelData = tabLabelNotifier.labelData.copyWith(
                fontSize: double.tryParse(value ?? ""),
              );
            },
            decoration: InputDecoration(labelText: "Font Size"),
          ),
        ],
      ),
    );
  }
}

class PrintPreview extends StatelessWidget {
  const PrintPreview({super.key});

  final double printerDpi = 300;
  // Convert from millimeters to inches
  final double millimeterToInchConstant = 0.0393701;

  @override
  Widget build(BuildContext context) {
    return Consumer2<TabLabelNotifier, TabSpecificationsNotifier>(
      builder:
          (BuildContext context,
          TabLabelNotifier labelNotifier,
          TabSpecificationsNotifier tabNotifier,
          Widget? child,) {
        return FutureBuilder(future: generateTabLabel(
            labelData: labelNotifier.labelData,
            tabSpecification: tabNotifier.tabSpecs), builder: (BuildContext context, AsyncSnapshot<ui.Image> snapshot) {

          Widget widget;
          if (snapshot.hasError) {
            widget = Text(snapshot.error?.toString() ?? "Error");
          }
          else if (snapshot.hasData) {
            widget = GestureDetector(
              onLongPress: (){

                // Print image
                printTab(context: context, tabImage: snapshot.data!);

                if (!context.mounted) {
                  return;
                }
                // Show a message if no printers are found.
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Printing Started."),
                  ),
                ));

              },
              child: AspectRatio(
                aspectRatio: tabNotifier.tabSpecs.width / tabNotifier.tabSpecs.height,
                child: RawImage(
                  image: snapshot.data!,
                ),
              ),
            );
          }
          else {
            widget = CircularProgressIndicator();
          }

          return AnimatedSwitcher(duration: Durations.short3, child: widget,);
        });
      },
    );
  }

  Future<ui.Image> generateTabLabel({
    required TabLabelData labelData,
    required TabSpecification tabSpecification,
  }) async {

    //double printerDpi = 300;
    // Convert from millimeters to inches
    //double millimeterToInchConstant = 0.0393701;
    double widthInInches = tabSpecification.width * millimeterToInchConstant;
    double heightInInches = tabSpecification.height * millimeterToInchConstant;

    // Calculate canvas size in pixels
    double canvasWidth = widthInInches * printerDpi;
    double canvasHeight = heightInInches * printerDpi;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);

    ui.ParagraphBuilder paragraphBuilder = ui.ParagraphBuilder(
      ui.ParagraphStyle(textAlign: TextAlign.center),
    );

    paragraphBuilder.pushStyle(
      ui.TextStyle(
          fontFamily: GoogleFonts
              .openSans()
              .fontFamily,
          fontSize: labelData.labelFontSize,
          fontWeight: FontWeight.bold,
          color: Colors.black),
    );

    paragraphBuilder.addText(labelData.labelText);
    paragraphBuilder.pop();

    ui.Paragraph labelPara = paragraphBuilder.build();
    labelPara.layout(ui.ParagraphConstraints(width: canvasWidth));

    Paint paint = Paint();
    paint.color = Colors.white;
    Rect labelBounds = Rect.fromLTWH(0, 0, canvasWidth, canvasHeight);

    canvas.save();
    canvas.drawRect(labelBounds, paint);

    Offset labelVerticalOffset = Offset(
        0, (canvasHeight - labelPara.height) / 2.0);
    canvas.drawParagraph(labelPara, labelVerticalOffset);

    ui.Image outImage = await recorder.endRecording().toImage(
        canvasWidth.toInt(), canvasHeight.toInt());
    return outImage;
  }

  Future<void> printTab({required BuildContext context, required ui.Image tabImage}) async {

    // Note: The Continuous rolls have minimum heights and width.
    // Min Height: 24.5mm
    // Min Width: 12 mm
    // Max Height: 3m
    // Max Width: 62mm

    // If the minimum tab is smaller than the min dimensions create a new image to print.
    if (tabImage.height / printerDpi / millimeterToInchConstant < 24.5) {
      double canvasWidth = tabImage.width.toDouble();
      double canvasHeight = 24.5 * millimeterToInchConstant * printerDpi;

      ui.PictureRecorder recorder = ui.PictureRecorder();
      Canvas canvas = Canvas(recorder);

      Paint paint = Paint();
      paint.color = Colors.white;
      Rect labelBounds = Rect.fromLTWH(0, 0, canvasWidth, canvasHeight);

      canvas.save();
      canvas.drawRect(labelBounds, paint);

      canvas.drawImage(tabImage, Offset.zero, paint);

      tabImage = await recorder.endRecording().toImage(
          canvasWidth.toInt(), canvasHeight.toInt());
    }

    var printer = abPi.Printer();
    var printInfo = abPi.PrinterInfo();
    printInfo.printerModel = abPi.Model.QL_1110NWB;
    printInfo.printMode = abPi.PrintMode.ORIGINAL;
    printInfo.orientation = abPi.Orientation.PORTRAIT;
    printInfo.isAutoCut = true;
    printInfo.port = abPi.Port.BLUETOOTH;
    // Set the label type.
    //printInfo.labelNameIndex = QL1100.ordinalFromID(QL1100.W29H90.getId());
    printInfo.labelNameIndex = QL1100.ordinalFromID(QL1100.W62.getId());

    // Set the printer info so we can use the SDK to get the printers.
    await printer.setPrinterInfo(printInfo);

    // Get a list of printers with my model available in the network.
    List<abPi.BluetoothPrinter> printers =
    await printer.getBluetoothPrinters([abPi.Model.QL_1110NWB.getName()]);

    if (printers.isEmpty) {
      if (!context.mounted) {
        return;
      }
      // Show a message if no printers are found.
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text("No paired printers found on your device."),
        ),
      ));
      return;
    }
    // Get the IP Address from the first printer found.
    printInfo.macAddress = printers.single.macAddress;
    printer.setPrinterInfo(printInfo);

    abPi.PrinterStatus status = await printer.printImage(tabImage);

    if (status.errorCode != abPi.ErrorCode.ERROR_NONE) {
      if (!context.mounted) {
        return;
      }
      // Show a message if no printers are found.
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text("Printing Failed! - ${status.errorCode.getName()}"),
        ),
      ));
    }
    else {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text("Printing complete!"),
        ),
      ));
    }
  }
}
