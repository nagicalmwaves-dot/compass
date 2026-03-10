# iOS向けビルド設定とApp Store配信準備ガイド

このドキュメントは、Flutterで開発された「Compass Direction Navigation App」をiOSデバイスでビルドし、Apple App Storeに配信するための主要な手順と設定をまとめたものです。

## 1. Google Maps APIキーの設定

`google_maps_flutter`パッケージを使用するためには、Google Cloud PlatformでAPIキーを取得し、iOSプロジェクトに設定する必要があります。

1.  **Google Cloud PlatformでのAPIキー取得**:
    *   Google Cloud Platformにアクセスし、新しいプロジェクトを作成するか、既存のプロジェクトを選択します。
    *   「APIとサービス」>「ライブラリ」に移動し、「Maps SDK for iOS」を有効にします。
    *   「APIとサービス」>「認証情報」に移動し、「認証情報を作成」>「APIキー」を選択して新しいAPIキーを生成します。
    *   セキュリティのため、このAPIキーにはiOSアプリケーションからのリクエストのみを許可する制限を設定することを強く推奨します（バンドルIDによる制限）。

2.  **XcodeプロジェクトへのAPIキー設定**:
    *   `compass_nav_app/ios/Runner/Info.plist`ファイルを開きます。
    *   以下のキーと値のペアを`<dict>`タグ内に追加し、`YOUR_GOOGLE_MAPS_API_KEY_HERE`を上記で取得した実際のAPIキーに置き換えます。

    ```xml
    <key>GMSApiKey</key>
    <string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>
    ```

## 2. 位置情報とモーションセンサーのパーミッション設定

アプリがユーザーの位置情報とデバイスの向き（コンパス）にアクセスするためには、`Info.plist`に適切なプライバシー記述を追加する必要があります。

`compass_nav_app/ios/Runner/Info.plist`ファイルに以下のキーと値のペアが含まれていることを確認してください。

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>このアプリは、現在地を表示し、目的地までの距離を計算するために、使用中の位置情報へのアクセスが必要です。</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>このアプリは、継続的なナビゲーションガイダンスを提供するために、バックグラウンドでの位置情報へのアクセスが必要です。</string>
<key>NSMotionUsageDescription</key>
<string>このアプリは、デバイスの向きを判断し、ナビゲーション矢印を正しく表示するために、モーションセンサーへのアクセスが必要です。</string>
```

## 3. Xcodeでのプロジェクト設定

1.  **Xcodeでプロジェクトを開く**:
    *   `compass_nav_app/ios/Runner.xcworkspace`をXcodeで開きます。

2.  **バンドル識別子と署名**:
    *   Xcodeのプロジェクトナビゲーターで「Runner」プロジェクトを選択し、「Signing & Capabilities」タブに移動します。
    *   「Bundle Identifier」をユニークなものに設定します（例: `com.yourcompany.compassnavapp`）。
    *   「Team」を選択して、開発チームとプロビジョニングプロファイルを関連付けます。自動署名（Automatically manage signing）を有効にすると、Xcodeが適切な証明書とプロビジョニングプロファイルを管理してくれます。

3.  **App Store Connectでのアプリ登録**:
    *   [App Store Connect](https://appstoreconnect.apple.com/)にログインし、「マイApp」から新しいAppを登録します。
    *   バンドル識別子をXcodeで設定したものと一致させます。

## 4. ビルドとアーカイブ

1.  **リリースビルドの準備**:
    *   `pubspec.yaml`のバージョン番号とビルド番号が適切に設定されていることを確認します。
    *   ターミナルでFlutterプロジェクトのルートディレクトリに移動し、以下のコマンドを実行して依存関係を取得し、iOSのリリースビルドを準備します。

    ```bash
    flutter clean
    flutter pub get
    flutter build ios --release
    ```

2.  **Xcodeでのアーカイブ**:
    *   Xcodeでプロジェクトを開き、ターゲットデバイスを「Any iOS Device (arm64)」に設定します。
    *   「Product」>「Archive」を選択します。これにより、アプリのアーカイブが作成されます。

## 5. App Store Connectへのアップロード

1.  **アーカイブの検証と配布**:
    *   アーカイブが完了すると、XcodeのOrganizerウィンドウが表示されます。
    *   作成されたアーカイブを選択し、「Distribute App」をクリックします。
    *   「App Store Connect」>「Upload」を選択し、画面の指示に従ってアプリをApp Store Connectにアップロードします。

2.  **App Store Connectでの提出**:
    *   App Store Connectに戻り、アップロードされたビルドが「TestFlight」タブに表示されるのを確認します。
    *   必要なメタデータ（スクリーンショット、説明、プライバシーポリシーなど）を入力し、審査のためにアプリを提出します。

## 6. 注意事項

*   **Google Maps APIキーのセキュリティ**: APIキーは公開リポジトリにコミットしないように注意してください。環境変数やビルド設定を通じて安全に管理することを検討してください。
*   **プライバシーポリシー**: 位置情報やモーションセンサーを使用するアプリは、ユーザーにデータ収集の目的を明確に伝えるプライバシーポリシーを提供する必要があります。
*   **テスト**: 配信前にTestFlightを通じて十分にテストを行い、すべての機能が意図通りに動作することを確認してください。

---

**著者**: Manus AI
**日付**: 2026年3月10日
