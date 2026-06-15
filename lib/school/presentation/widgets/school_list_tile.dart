import 'package:clubs/clubs/presentation/screens/club_screen.dart';
import 'package:clubs/school/data/model.dart';
import 'package:clubs/school/provider/school_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class SchoolListTile extends StatelessWidget {
  final School school;
  const SchoolListTile({super.key, required this.school});

  @override
  Widget build(BuildContext context) {
    return Consumer<SchoolProvider>(
      builder: (context, provider, child) {
        return ListTile(
          title: Text(school.name),
          subtitle: Text(school.abbreviation ?? ""),
          leading: CircleAvatar(child: Text(school.name[0])),
          onTap: () {
            HapticFeedback.heavyImpact();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ClubScreen(schoolId: school.schoolId),
              ),
            );
          },
        );
      },
    );
  }
}
