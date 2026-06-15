import 'package:clubs/institution/data/model.dart';
import 'package:clubs/school/presentation/screens/school_screen.dart';
import 'package:clubs/school/provider/school_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class InstitutionListTile extends StatelessWidget {
  final Institution institution;
  const InstitutionListTile({super.key, required this.institution});

  @override
  Widget build(BuildContext context) {
    return Consumer<SchoolProvider>(
      builder: (context, provider, child) {
        return ListTile(
          title: Text(institution.name),
          subtitle: Text(institution.email),
          leading: CircleAvatar(child: Text(institution.name[0])),
          onTap: () {
            HapticFeedback.heavyImpact();
            provider.getSchoolsFromInstitution(institution.institutionId);
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => SchoolScreen()));
          },
        );
      },
    );
  }
}
