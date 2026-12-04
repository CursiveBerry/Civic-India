enum IssueStatus { submitted, acknowledged, inProgress, resolved, rejected }

enum Severity { low, medium, high, critical }

enum UserRole { citizen, authority, admin }

T enumFrom<T extends Enum>(List<T> values, String? name, T fallback) =>
    values.firstWhere((e) => e.name == name, orElse: () => fallback);
