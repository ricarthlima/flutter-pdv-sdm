import 'package:flutter/material.dart';

Future<void> showObsDialog({
  required BuildContext context,
  required String obs,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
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
          TextFormField(
            controller: obsController,
            maxLines: null,
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.copy),
            label: Text("COPIAR"),
          ),
        ],
      ),
    );
  }
}
