import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> showObsDialog({
  required BuildContext context,
  required String obs,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: _ObsDialog(obs: obs),
      );
    },
  );
}

class _ObsDialog extends StatefulWidget {
  final String obs;
  const _ObsDialog({required this.obs});

  @override
  State<_ObsDialog> createState() => _ObsDialogState();
}

class _ObsDialogState extends State<_ObsDialog> {
  TextEditingController obsController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      obsController.text = widget.obs;
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          SelectableText(
            obsController.text,
            style: TextStyle(fontSize: 14),
          ),
          // TextFormField(
          //   controller: obsController,
          //   maxLines: null,
          // ),
          ElevatedButton.icon(
            onPressed: () {
              copy();
            },
            icon: Icon(Icons.copy),
            label: Text("COPIAR"),
          ),
        ],
      ),
    );
  }

  void copy() async {
    await Clipboard.setData(ClipboardData(text: widget.obs));
    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copiado para a área de transferência')),
    );
  }
}
