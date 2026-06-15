import 'package:clubs/clubs/data/model.dart';
import 'package:clubs/clubs/provider/club_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class ClubListTile extends StatelessWidget {
  final Club club;
  const ClubListTile({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    return Consumer<ClubProvider>(
      builder: (context, provider, child) {
        return ListTile(
          title: Text(club.name),
          subtitle: Text(club.abbreviation ?? ""),
          leading: CircleAvatar(child: Text(club.name[0])),
          onTap: () {
            HapticFeedback.heavyImpact();
        
          },
        );
      },
    );
  }
}
