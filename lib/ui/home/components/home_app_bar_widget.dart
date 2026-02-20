
import 'package:flutter/material.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_text_styles.dart';
import 'package:flutter_bloc_template/base/constants/ui/dimens.dart';
import 'package:flutter_bloc_template/base/shared_view/common_image_view.dart';
import 'package:flutter_bloc_template/di/di.dart';
import 'package:flutter_bloc_template/domain/entity/user/user_entity.dart';
import 'package:flutter_bloc_template/domain/use_case/user/listen_user_profile_stream_use_case.dart';
import 'package:flutter_bloc_template/resource/generated/assets.gen.dart';
import 'package:flutter_bloc_template/ui/home/components/exam_selector_widget.dart';
import 'package:gap/gap.dart';

class HomeAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBarWidget({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning 🌤️';
    if (hour < 17) return 'Good Afternoon ☀️';
    return 'Good Evening 🌙';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: double.infinity,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: Dimens.paddingHorizontalLarge),
        child: IntrinsicHeight(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: StreamBuilder<UserEntity>(
                  stream: SL.get<ListenUserProfileStreamUseCase>().invoke(),
                  builder: (_, snapshot) {
                    final user = snapshot.data ?? UserEntity.defaultValue();
                    return Row(
                      children: [
                        CommonImageView.circle(imageUrl: user.avatar, size: 48),
                        const Gap(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _greeting(),
                                style: AppTextStyles.h5Bold,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (user.email.isNotEmpty)
                                Text(
                                  user.email,
                                  style: AppTextStyles.bodySmallRegular,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const Gap(8),
              Row(
                children: [
                  const ExamSelectorWidget(),
                  const Gap(12),
                  CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: Assets.icons.notificationCurved.svg(),
                  ),
                  const Gap(16),
                  CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: Assets.icons.bookmarkCurved.svg(),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(88);
}
