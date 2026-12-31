import '../models/action_plan_item.dart';
import '../models/risk_assessment.dart';

/// Builds a prioritized, personalized action plan from a [RiskEvaluation].
class ActionPlanService {
  List<ActionPlanItem> buildFromEvaluation(RiskEvaluation? evaluation) {
    if (evaluation == null) {
      return const [
        ActionPlanItem(
          id: 'plan-default-1',
          title: 'Complete the Risk Assessment first',
          description:
              'Answer 6 quick questions so BREACHLY can prioritize your personal security actions.',
          category: 'Assessment',
          priority: ActionPriority.high,
          riskPoints: 0,
        ),
        ActionPlanItem(
          id: 'plan-default-2',
          title: 'Enable app-based 2FA on your primary email',
          description:
              'Protect your inbox so stolen passwords cannot reset your other accounts.',
          category: 'Authentication',
          priority: ActionPriority.urgent,
          riskPoints: 3,
        ),
        ActionPlanItem(
          id: 'plan-default-3',
          title: 'Check your email for past breach exposure',
          description:
              'Run a quick lookup in BREACHLY and update any reused passwords.',
          category: 'Exposure',
          priority: ActionPriority.routine,
          riskPoints: 1,
        ),
      ];
    }

    final items = <ActionPlanItem>[];
    for (final entry in evaluation.breakdown) {
      final pts = entry.selectedOption.points;
      if (pts <= 0) continue;

      final ActionPriority priority;
      if (pts >= 3) {
        priority = ActionPriority.urgent;
      } else if (pts == 2) {
        priority = ActionPriority.high;
      } else {
        priority = ActionPriority.routine;
      }

      items.add(
        ActionPlanItem(
          id: 'plan-${entry.question.id}',
          title: _shortTitleForCategory(entry.question.category),
          description: entry.recommendation,
          category: entry.question.category,
          priority: priority,
          riskPoints: pts,
        ),
      );
    }

    items.sort((a, b) => a.priority.index.compareTo(b.priority.index));

    if (items.isEmpty) {
      items.add(
        const ActionPlanItem(
          id: 'plan-maintain',
          title: 'Keep up your strong security habits',
          description:
              'Re-run your risk assessment and email breach check every few months.',
          category: 'Maintenance',
          priority: ActionPriority.routine,
          riskPoints: 0,
        ),
      );
    }

    return items;
  }

  String _shortTitleForCategory(String category) {
    switch (category) {
      case 'Passwords':
        return 'Replace reused or weak passwords';
      case 'Authentication':
        return 'Enable app-based 2FA or passkeys';
      case 'Phishing':
        return 'Verify urgent links in official apps';
      case 'Device Security':
        return 'Turn on automatic security updates';
      case 'Exposure':
        return 'Resolve exposed account alerts';
      case 'Privacy':
        return 'Stop sharing OTPs & secure ID copies';
      default:
        return 'Improve $category protection';
    }
  }
}
