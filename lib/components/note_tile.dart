import 'package:flutter/material.dart';
import 'package:notes_app/components/note_setting.dart';
import 'package:popover/popover.dart';

class NoteTile extends StatelessWidget {
  String text;
  void Function() onEditPressed;
  void Function() onDeletePressed;

  NoteTile({
    super.key,
    required this.text,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(left: 25, right: 25, top: 10),

      child: ListTile(
        title: Text(text),

        trailing: Builder(
          builder: (context) => IconButton(
            onPressed: () => showPopover(
              backgroundColor: Theme.of(context).colorScheme.surface,
              height: 120,
              width: 100,
              context: context,
              bodyBuilder: (context) => NoteSetting(
                onEditTap: onEditPressed,
                onDeleteTap: onDeletePressed,
              ),
            ),
            icon: Icon(Icons.more_vert),
          ),
        ),
      ),
    );
  }
}
