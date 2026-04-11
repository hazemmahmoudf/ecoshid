    import 'package:json_annotation/json_annotation.dart';
    import 'plan_data.dart';

    part 'all_plans_response.g.dart';

    @JsonSerializable(explicitToJson: true)
    class AllPlansResponse {
      final String status;
      final String msg;
      final int plansCount;
      final List<PlanData> data;

      AllPlansResponse({
        required this.status,
        required this.msg,
        required this.plansCount,
        required this.data,
      });   

      factory AllPlansResponse.fromJson(Map<String, dynamic> json) =>
          _$AllPlansResponseFromJson(json);

      Map<String, dynamic> toJson() => _$AllPlansResponseToJson(this);
    }