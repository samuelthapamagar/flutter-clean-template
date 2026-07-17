// ─────────────────────────────────────────────
// THEME
// ─────────────────────────────────────────────
export 'package:auto_route/auto_route.dart';
export 'package:flutter/material.dart';
export 'package:flutter_screenutil/flutter_screenutil.dart';

// // ─────────────────────────────────────────────
// FEATURES — Dashboard
// ─────────────────────────────────────────────
export '../../features/dashboard/presentation/cubits/app_bar_title_cubit.dart';
export '../../features/dashboard/presentation/cubits/nav_bar_cubit.dart';
// ─────────────────────────────────────────────
// INJECTABLE
// ─────────────────────────────────────────────
export '../../injectable/injectable.dart';
// ─────────────────────────────────────────────
// API HELPERS
// ─────────────────────────────────────────────
export '../api_helpers/api_constants.dart';
export '../api_helpers/api_helper.dart';
export '../api_helpers/app_exception.dart';
// ─────────────────────────────────────────────
// BLoC / STATE
// ─────────────────────────────────────────────
export '../bloc/common_state.dart';
export '../bloc/multiple_bloc_provider.dart';
// ─────────────────────────────────────────────
// CONSTANTS
// ─────────────────────────────────────────────
export '../constants/app_constants.dart';
export '../constants/app_icons.dart';
export '../constants/app_images.dart';
export '../constants/locale.dart';
export '../constants/locale_keys.dart';
// ─────────────────────────────────────────────
// DATABASE
// ─────────────────────────────────────────────
export '../database/database_constants.dart';
export '../database/database_service.dart';
export '../interface/use_case.dart';
// ─────────────────────────────────────────────
// SERVICES
// ─────────────────────────────────────────────
// export 'core/services/user_services.dart';

// ─────────────────────────────────────────────
// ROUTER
// ─────────────────────────────────────────────
export '../router/app_router.dart';
export '../theme/app_colors.dart';
export '../theme/app_themes.dart';
// ─────────────────────────────────────────────
// WIDGETS — General
// ─────────────────────────────────────────────
export '../widgets/app_tab_bar.dart';
// ─────────────────────────────────────────────
// WIDGETS — Buttons
// ─────────────────────────────────────────────
export '../widgets/button/primary_button.dart';
export '../widgets/button/rounded_button.dart';
export '../widgets/calendar_picker_dialog.dart';
export '../widgets/circular_image_widget.dart';
export '../widgets/custom_pop_up_menu_widget.dart';
export '../widgets/button/refresh_button.dart';
// ─────────────────────────────────────────────
// WIDGETS — Dialogs
// ─────────────────────────────────────────────
export '../widgets/extensions.dart';
export '../widgets/flag_widget.dart';
// ─────────────────────────────────────────────
// WIDGETS — Placeholders & Layout
// ─────────────────────────────────────────────
export '../widgets/placeholder/app_bars.dart';
export '../widgets/placeholder/app_scaffold.dart';
export '../widgets/placeholder/bordered_container.dart';
export '../widgets/placeholder/common_error_widget.dart';
export '../widgets/placeholder/common_loading_widget.dart';
export '../widgets/placeholder/drag_handle_widget.dart';
export '../widgets/placeholder/no_data_available.dart';
export '../widgets/placeholder/shadow_container.dart';
// ─────────────────────────────────────────────
// WIDGETS — Text Fields
// ─────────────────────────────────────────────
export '../widgets/text_fields/app_otp_input_field.dart';
export '../widgets/text_fields/app_text_field.dart';
export '../widgets/text_fields/secondary_text_field.dart';
// ─────────────────────────────────────────────
// WRAPPERS
// ─────────────────────────────────────────────
export '../wrapper/bloc_builder_wrapper.dart';
export '../wrapper/bloc_listener_wrapper.dart';
export '../wrapper/localization_wrapper.dart';
// ─────────────────────────────────────────────
// UTILITIES
// ─────────────────────────────────────────────
export 'enums/app_environment.dart';
export 'color_utils.dart';
export 'form_validator.dart';
export 'log_util.dart';
export 'snackbar_message.dart';
export 'text_utils.dart';
// // FEATURES — Auth (8+ imports each)
// // ─────────────────────────────────────────────
// export 'features/auth/domain/entities/user.dart';
// export 'features/auth/domain/entities/param/login_param.dart';
// export 'features/auth/domain/repositories/auth_repository.dart';
// export 'features/auth/presentation/cubit/login_cubit.dart';
// export 'features/auth/presentation/widgets/auth_app_bar.dart';
//

//
// // ─────────────────────────────────────────────
// // FEATURES — Splash
// // ─────────────────────────────────────────────
// export 'features/splash/domain/entities/start_up_data.dart';
//
// // ─────────────────────────────────────────────
// // FEATURES — Stocks
// // ─────────────────────────────────────────────
// export 'features/stocks/data/models/holding_stock_model/holding_stock_model.dart';
// export 'features/stocks/data/models/stock_model/stock_model.dart';
//
// // ─────────────────────────────────────────────
// // FEATURES — Statements
// // ─────────────────────────────────────────────
// export 'features/statements/data/models/statement_item_model.dart';
// export 'features/statements/presentation/widgets/range_selector_widget.dart';
//
// // ─────────────────────────────────────────────
// // FEATURES — Profile
// // ─────────────────────────────────────────────
// export 'features/profile/data/models/holding_history_model.dart';
//
// // ─────────────────────────────────────────────
// // FEATURES — CGT
// // ─────────────────────────────────────────────
// export 'features/cgt/data/models/cgt_model.dart';
//
// // ─────────────────────────────────────────────
// // FEATURES — Watchlist
// // ─────────────────────────────────────────────
// export 'features/watchlist/presentation/widgets/create_watchlist_sheet.dart';
