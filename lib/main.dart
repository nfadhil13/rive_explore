import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart' as rive;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Call init before using Rive.
  await rive.RiveNative.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class StartButton extends StatefulWidget {
  const StartButton({super.key});

  @override
  State<StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<StartButton> {
  late rive.File? _file;
  late rive.RiveWidgetController _controller;
  rive.ViewModelInstance? _dataVM;
  rive.ViewModelInstanceBoolean? _isStarted;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initRive();
  }

  void _initRive() async {
    final file = await rive.File.url(
      "https://public.rive.app/community/runtime-files/10031-19134-simple-button-animation.riv",
      riveFactory: rive.Factory.rive,
    );
    if (file == null) return;
    _file = file;
    _controller = rive.RiveWidgetController(file);
    _dataVM = _controller.dataBind(rive.DataBind.auto());
    _isStarted = _dataVM?.boolean("Boolean 1");
    setState(() => isInitialized = true);
  }

  @override
  void dispose() {
    _file?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isInitialized && _file != null
        ? rive.RiveWidget(controller: _controller)
        : const SizedBox();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late rive.File? _file;
  late rive.RiveWidgetController _controller;
  rive.ViewModelInstance? _dataVM;
  rive.ViewModelInstanceNumber? _progressValue;
  final textController = TextEditingController();
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initRive();
  }

  void _initRive() async {
    final file = await rive.File.url(
      "https://public.rive.app/community/runtime-files/24403-45963-glass-battery.riv",
      riveFactory: rive.Factory.rive,
    );
    if (file == null) return;
    _file = file;
    _controller = rive.RiveWidgetController(file);
    _dataVM = _controller.dataBind(rive.DataBind.byIndex(0));
    _progressValue = _dataVM?.number("progress");
    textController.text = _progressValue?.value.toString() ?? "";
    setState(() => isInitialized = true);
  }

  @override
  void dispose() {
    _file?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isInitialized && _file != null
          ? Column(
              children: [
                SizedBox(height: 90, child: StartButton()),
                SizedBox(
                  height: 200,
                  child: rive.RiveWidget(controller: _controller),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: TextField(
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    controller: textController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      final newValue = double.tryParse(value);
                      if (newValue == null) return;
                      _progressValue?.value = newValue;
                    },
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
