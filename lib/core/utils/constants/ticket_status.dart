class TicketStatus {
  static const int allTickets = 0;
  static const int cancelled = 5;
  static const int unAssigned = 1;
  static const int assigned = 2;
  static const int completed = 4;

  static List<int> all = [unAssigned, assigned, completed];

  static Map<String, List<int>> allowedActionsForRole = {
    "Admin": [cancelled, assigned, completed],
    "Staff": [completed]
  };

  static String getLabel(int status) {
    Map<int, String> labels = {
      allTickets: "All",
      cancelled: "Cancelled",
      unAssigned: "New / Unassigned",
      assigned: "In Process",
      completed: "Completed",
    };

    return labels[status] ?? "";
  }

  static int getNextAction(int currentStatus) {
    if (currentStatus == unAssigned) {
      return assigned;
    }
    if (currentStatus == assigned) {
      return completed;
    }
    return -1;
  }

  static String getActionName(int status) {
    if (status == assigned) {
      return "Assign";
    }
    if (status == completed) {
      return "Complete";
    }
    return "";
  }

  static bool canCancelTicket(int currentStatus) {
    if ([unAssigned, assigned].contains(currentStatus)) {
      return true;
    }
    return false;
  }
}
