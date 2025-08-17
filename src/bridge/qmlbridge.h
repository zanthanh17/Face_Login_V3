#ifndef QMLBRIDGE_H
#define QMLBRIDGE_H

#include <QObject>
#include <QVariant>
#include <QVariantList>
#include <QVariantMap>
#include <QString>
#include <QByteArray>

// Forward declarations
class DatabaseManager;
class UserManager;
class CameraManager;
class SystemMonitor;
class NetworkManager;
class FaceRecognitionService;

class QmlBridge : public QObject
{
    Q_OBJECT

    // Properties exposed to QML
    Q_PROPERTY(QVariantList users READ getUsers NOTIFY usersChanged)
    Q_PROPERTY(QVariantList historyLogs READ getHistoryLogs NOTIFY historyLogsChanged)
    Q_PROPERTY(bool wifiConnected READ getWifiConnected WRITE setWifiConnected NOTIFY wifiConnectedChanged)
    Q_PROPERTY(QVariantMap systemMetrics READ getSystemMetrics NOTIFY systemMetricsChanged)
    Q_PROPERTY(bool cameraAvailable READ getCameraAvailable NOTIFY cameraAvailableChanged)

public:
    explicit QmlBridge(QObject *parent = nullptr);
    ~QmlBridge();

    // Database operations
    Q_INVOKABLE bool initializeDatabase();
    Q_INVOKABLE QVariantList getUsers();
    Q_INVOKABLE QVariantMap getUserById(int userId);
    Q_INVOKABLE QVariantMap getUserByName(const QString &name);
    Q_INVOKABLE bool addUser(const QString &name, const QString &department, const QByteArray &faceEncoding);
    Q_INVOKABLE bool updateUser(int userId, const QString &name, const QString &department);
    Q_INVOKABLE bool deleteUser(int userId);

    // History operations
    Q_INVOKABLE QVariantList getHistoryLogs();
    Q_INVOKABLE QVariantList getHistoryLogsByUser(int userId, int limit = 50);
    Q_INVOKABLE bool addHistoryLog(int userId, const QString &actionType, const QString &status);

    // Settings operations
    Q_INVOKABLE bool saveSetting(const QString &key, const QString &value);
    Q_INVOKABLE QString getSetting(const QString &key, const QString &defaultValue = "");

    // Camera operations
    Q_INVOKABLE bool startCamera();
    Q_INVOKABLE void stopCamera();
    Q_INVOKABLE QByteArray captureImage();
    Q_INVOKABLE bool getCameraAvailable();

    // Face recognition operations
    Q_INVOKABLE QVariantMap recognizeFace(const QByteArray &imageData);
    Q_INVOKABLE bool registerFace(const QByteArray &imageData, int userId);
    Q_INVOKABLE QByteArray extractFaceEncoding(const QByteArray &imageData);

    // System monitoring
    Q_INVOKABLE QVariantMap getSystemMetrics();
    Q_INVOKABLE void startSystemMonitoring();
    Q_INVOKABLE void stopSystemMonitoring();

    // Network operations
    Q_INVOKABLE bool getWifiConnected();
    Q_INVOKABLE void setWifiConnected(bool connected);
    Q_INVOKABLE QVariantList getAvailableNetworks();
    Q_INVOKABLE bool connectToNetwork(const QString &ssid, const QString &password);
    Q_INVOKABLE bool disconnectFromNetwork();

    // Utility functions
    Q_INVOKABLE QString getCurrentDateTime();
    Q_INVOKABLE void refreshData();

signals:
    void usersChanged();
    void historyLogsChanged();
    void wifiConnectedChanged();
    void systemMetricsChanged();
    void cameraAvailableChanged();
    void faceRecognized(int userId, const QString &userName);
    void faceRecognitionFailed();
    void cameraError(const QString &error);
    void databaseError(const QString &error);

private:
    DatabaseManager *m_databaseManager;
    UserManager *m_userManager;
    CameraManager *m_cameraManager;
    SystemMonitor *m_systemMonitor;
    NetworkManager *m_networkManager;
    FaceRecognitionService *m_faceRecognitionService;

    QVariantList m_users;
    QVariantList m_historyLogs;
    QVariantMap m_systemMetrics;
    bool m_wifiConnected;
    bool m_cameraAvailable;

    void loadUsers();
    void loadHistoryLogs();
    void updateSystemMetrics();
};

#endif // QMLBRIDGE_H
