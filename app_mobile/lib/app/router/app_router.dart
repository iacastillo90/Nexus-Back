import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/time_format.dart';
import '../../core/widgets/state_views.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/challenges/presentation/screens/challenges_screen.dart';
import '../../features/chat/data/models/mentor.dart';
import '../../features/chat/presentation/screens/chat_list_screen.dart';
import '../../features/chat/presentation/screens/chat_room_screen.dart';
import '../../features/chat/presentation/screens/mentor_chat_screen.dart';
import '../../features/content/presentation/screens/create_post_screen.dart';
import '../../features/content/presentation/screens/voice_cloning_screen.dart';
import '../../features/dreams/presentation/screens/create_dream_screen.dart';
import '../../features/dreams/presentation/screens/dream_room_screen.dart';
import '../../features/dreams/presentation/screens/dreams_list_screen.dart';
import '../../features/feed/presentation/screens/feed_screen.dart';
import '../../features/feed/presentation/screens/post_detail_screen.dart';
import '../../features/home/presentation/screens/explore_screen.dart';
import '../../features/home/presentation/screens/main_screen.dart';
import '../../features/legal/terms_update_screen.dart';
import '../../features/moderation/admin_reports_screen.dart';
import '../../features/moderation/blocked_users_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/karma_hub_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/reality_layers/presentation/screens/ar_view_screen.dart';
import '../../features/reality_layers/presentation/screens/nearby_screen.dart';
import '../../features/feed/presentation/screens/post_list_screen.dart';
import '../../features/ai/presentation/social_graph_screen.dart';
import '../../features/challenges/presentation/screens/create_challenge_screen.dart';
import '../../features/profile/presentation/screens/follow_list_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/settings/presentation/screens/account_security_screen.dart';
import '../../features/monetization/presentation/premium_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/verify/domain/entities/verification_result_entity.dart';
import '../../features/verify/presentation/screens/digital_certificate_screen.dart';
import '../../features/verify/presentation/screens/verify_content_screen.dart';
import '../../features/vibes/presentation/screens/vibes_dashboard_screen.dart';

/// Rutas que se pueden abrir sin sesión.
const _publicPaths = {'/splash', '/onboarding', '/auth/login', '/auth/register'};

/// Navegación de la app.
///
/// El router se crea una sola vez; los cambios de sesión solo vuelven a
/// evaluar [GoRouter.redirect] (así no se pierde la pila de pantallas).
final goRouterProvider = Provider<GoRouter>((ref) {
  final session = ValueNotifier<AsyncValue<Object?>>(
    ref.read(authControllerProvider),
  );
  ref.listen(authControllerProvider, (_, next) => session.value = next);
  ref.onDispose(session.dispose);

  final router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: session,
    redirect: (context, state) {
      final auth = session.value;
      final location = state.matchedLocation;
      // La pantalla de inicio decide a dónde ir cuando termina de cargar.
      if (auth.isLoading || location == '/splash') return null;

      final signedIn = auth.value != null;
      final isPublic = _publicPaths.contains(location);
      if (!signedIn && !isPublic) return '/auth/login';
      // Términos nuevos: hay que aceptarlos antes de seguir.
      final user = auth.value;
      if (user is UserEntity && !user.termsAccepted) {
        return location == '/legal/accept' ? null : '/legal/accept';
      }
      if (signedIn && (location.startsWith('/auth') || location == '/legal/accept')) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      GoRoute(path: '/auth/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/auth/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(path: '/legal/accept', builder: (_, _) => const TermsUpdateScreen()),

      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainScreen(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home',
              builder: (_, _) => const FeedScreen(),
              routes: [
                GoRoute(
                  path: 'create-post',
                  builder: (_, _) => const CreatePostScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/search', builder: (_, _) => const SearchScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/explore', builder: (_, _) => const ExploreScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/chats', builder: (_, _) => const ChatListScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/profile',
              builder: (_, _) => const ProfileScreen(),
              routes: [
                GoRoute(
                  path: 'edit',
                  builder: (_, _) => const EditProfileScreen(),
                ),
                GoRoute(
                  path: 'settings',
                  builder: (_, _) => const SettingsScreen(),
                  routes: [
                    GoRoute(
                      path: 'account',
                      builder: (_, _) => const AccountSecurityScreen(),
                    ),
                    GoRoute(
                      path: 'blocked',
                      builder: (_, _) => const BlockedUsersScreen(),
                    ),
                    GoRoute(
                      path: 'moderation',
                      builder: (_, _) => const AdminReportsScreen(),
                    ),
                  ],
                ),
              ],
            ),
          ]),
        ],
      ),

      // Pantallas que se abren encima de las pestañas.
      GoRoute(
        path: '/post/:postId',
        builder: (_, state) =>
            PostDetailScreen(postId: state.pathParameters['postId']!),
      ),
      GoRoute(
        path: '/u/:userId',
        builder: (_, state) =>
            ProfileScreen(userId: state.pathParameters['userId']),
        routes: [
          GoRoute(
            path: 'followers',
            builder: (_, state) => FollowListScreen(
              userId: state.pathParameters['userId']!,
              direction: FollowDirection.followers,
            ),
          ),
          GoRoute(
            path: 'following',
            builder: (_, state) => FollowListScreen(
              userId: state.pathParameters['userId']!,
              direction: FollowDirection.following,
            ),
          ),
        ],
      ),
      GoRoute(path: '/network', builder: (_, _) => const SocialGraphScreen()),
      GoRoute(
        path: '/saved',
        builder: (_, _) => const PostListScreen(source: PostListSource.saved),
      ),
      GoRoute(
        path: '/for-you',
        builder: (_, _) => const PostListScreen(source: PostListSource.forYou),
      ),
      GoRoute(
        path: '/karma/:userId',
        builder: (_, state) =>
            KarmaScreen(userId: state.pathParameters['userId']!),
      ),
      GoRoute(
        path: '/chat/:userId',
        builder: (_, state) =>
            ChatRoomScreen(userId: state.pathParameters['userId']!),
      ),
      GoRoute(
        path: '/mentor/:mentorId',
        builder: (_, state) => MentorChatScreen(
          mentorId: state.pathParameters['mentorId']!,
          mentor: state.extra is Mentor ? state.extra as Mentor : null,
        ),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: '/premium', builder: (_, _) => const PremiumScreen()),
      GoRoute(
        path: '/layers',
        builder: (_, _) => const NearbyScreen(),
        routes: [
          GoRoute(path: 'ar', builder: (_, _) => const ARViewScreen()),
        ],
      ),
      GoRoute(path: '/vibes', builder: (_, _) => const VibesDashboardScreen()),
      GoRoute(
        path: '/challenges',
        builder: (_, _) => const ChallengesScreen(),
        routes: [
          GoRoute(path: 'new', builder: (_, _) => const CreateChallengeScreen()),
        ],
      ),
      GoRoute(
        path: '/dreams',
        builder: (_, _) => const DreamsListScreen(),
        routes: [
          GoRoute(path: 'new', builder: (_, _) => const CreateDreamScreen()),
          GoRoute(
            path: ':dreamId',
            builder: (_, state) =>
                DreamRoomScreen(dreamId: state.pathParameters['dreamId']!),
          ),
        ],
      ),
      GoRoute(
        path: '/verify',
        builder: (_, _) => const VerifyContentScreen(),
        routes: [
          GoRoute(
            path: 'certificate',
            builder: (_, state) => _certificate(state.extra),
          ),
        ],
      ),
      GoRoute(
        path: '/voice-cloning',
        builder: (_, _) => const VoiceCloningScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: EmptyView(
        icon: Icons.link_off,
        title: 'No encontramos esta página',
        message: 'Puede que el enlace esté mal o que ya no exista.',
        action: FilledButton(
          onPressed: () => context.go('/home'),
          child: const Text('Ir al inicio'),
        ),
      ),
    ),
  );
  ref.onDispose(router.dispose);
  return router;
});

/// El certificado se abre desde una verificación o desde una publicación.
Widget _certificate(Object? extra) {
  if (extra is VerificationResultEntity) {
    return DigitalCertificateScreen(
      contentDNA: extra.contentDNA,
      authorUsername: extra.originalAuthor ?? '',
      timestamp: shortDate(extra.originalDate ?? extra.verifiedAt),
    );
  }
  if (extra is Map) {
    return DigitalCertificateScreen(
      contentDNA: '${extra['contentDNA'] ?? ''}',
      authorUsername: '${extra['authorUsername'] ?? ''}',
      timestamp: '${extra['timestamp'] ?? ''}',
    );
  }
  return const Scaffold(
    body: EmptyView(
      icon: Icons.verified_outlined,
      title: 'No hay certificado para mostrar',
    ),
  );
}
