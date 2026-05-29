import 'package:ecoshid/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/month_usage_response.dart';

part 'month_usage_state.freezed.dart';

@freezed
class MonthUsageState with _$MonthUsageState {
  const factory MonthUsageState.initial() = _Initial;
  const factory MonthUsageState.loading() = _Loading;
  const factory MonthUsageState.success(MonthUsageResponse response) = _Success;
  const factory MonthUsageState.error(ApiErrorModel error) = _Error;
}
