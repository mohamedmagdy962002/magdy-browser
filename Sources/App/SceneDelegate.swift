import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = Theme.canvas
        let root = RootViewController()
        root.prepareForLaunch()
        window.rootViewController = root
        self.window = window
        window.makeKeyAndVisible()

        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        appDelegate.attachWindow(window)
        for context in connectionOptions.urlContexts {
            appDelegate.handleOpenURL(
                context.url,
                sourceApplication: context.options.sourceApplication
            )
        }
    }

    func sceneWillResignActive(_ scene: UIScene) {
        (UIApplication.shared.delegate as? AppDelegate)?.sceneWillResignActive()
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        (UIApplication.shared.delegate as? AppDelegate)?.sceneWillEnterForeground()
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        (UIApplication.shared.delegate as? AppDelegate)?.sceneDidBecomeActive()
    }

    func scene(_ scene: UIScene, openURLContexts: Set<UIOpenURLContext>) {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        for context in openURLContexts {
            appDelegate.handleOpenURL(
                context.url,
                sourceApplication: context.options.sourceApplication
            )
        }
    }
}
