import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/core/bloc/common_state.dart';
import 'package:flutter_clean_template/core/utils/snackbar_message.dart';

class BlocListenerWrapper<B extends StateStreamable<CommonState>>
    extends StatefulWidget {
  final Widget child;
  final BlocWidgetListener<CommonState> listener;
  final bool overrideLoading;
  final bool overrideError;
  const BlocListenerWrapper({
    super.key,
    required this.child,
    required this.listener,
    this.overrideError = false,
    this.overrideLoading = false,
  });

  @override
  State<BlocListenerWrapper> createState() => _BlocListenerWrapperState<B>();
}

class _BlocListenerWrapperState<B extends StateStreamable<CommonState>>
    extends State<BlocListenerWrapper<B>> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<B, CommonState>(
      listener: (context, state) {
        if (state is CommonLoadingState &&
            !widget.overrideLoading &&
            isLoading == false) {
          isLoading = true;
          // showLoadingDialog(context);
        } else if (state is! CommonLoadingState &&
            !widget.overrideLoading &&
            isLoading) {
          isLoading = false;
          Navigator.pop(context);
        }

        if (state is CommonErrorState && !widget.overrideError) {
          SnackBarMessage.error(context, message: state.message);
        }

        widget.listener(context, state);
      },
      child: widget.child,
    );
  }
}
