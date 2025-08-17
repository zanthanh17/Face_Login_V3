#include "qmlbridge.h"
#include "../database/databasemanager.h"
#include "../services/usermanager.h"
#include "../services/cameramanager.h"
#include "../services/systemmonitor.h"
#include "../services/networkmanager.h"
#include "../services/facerecognitionservice.h"
#include <QDateTime>
#include <QDebug>

QmlBridge::QmlBridge(QObject *parent)
    : QObject(parent)
    , m_databaseManager(nullptr)
    , m_userManager(nullptr)
    , m_cameraManager(nullptr)
    , m_systemMonitor(nullptr)
    , m_networkManager(nullptr)
    , m_faceRecognitionService(nullptr)
    , m_wifiConnected(false)
    , m_cameraAvailable(false)
{
    // Initialize services
    m_databaseManager = new DatabaseManager(this);
    m_userManager = new UserManager(this);
    m_cameraManager = new CameraManager(this);
    m_systemMonitor = new SystemMonitor(this);
    m_networkManager = new NetworkManager(this);
    m_faceRecognitionService = new FaceRecognitionService(this);
    
    // Set database manager for services that need it
    m_userManager->setDatabaseManager(m_databaseManager);
    m_faceRecognitionService->setDatabaseManager(m_databaseManager);

    // Initialize database
    if (initializeDatabase()) {
        loadUsers();
        loadHistoryLogs();
    }

    // Start system monitoring
    startSystemMonitoring();
}

QmlBridge::~QmlBridge()
{
    stopSystemMonitoring();
    stopCamera();
}

bool QmlBridge::initializeDatabase()
{
    if (m_databaseManager->initializeDatabase()) {
        qDebug() << "Database initialized successfully";
        return true;
    } else {
        qDebug() << "Failed to initialize database";
        emit databaseError("Failed to initialize database");
        return false;
    }
}

QVariantList QmlBridge::getUsers()
{
    return m_users;
}

QVariantMap QmlBridge::getUserById(int userId)
{
    return m_databaseManager->getUserById(userId);
}

QVariantMap QmlBridge::getUserByName(const QString &name)
{
    return m_databaseManager->getUserByName(name);
}

bool QmlBridge::addUser(const QString &name, const QString &department, const QByteArray &faceEncoding)
{
    if (m_databaseManager->addUser(name, department, faceEncoding)) {
        loadUsers(); // Refresh the users list
        return true;
    }
    return false;
}

bool QmlBridge::updateUser(int userId, const QString &name, const QString &department)
{
    if (m_databaseManager->updateUser(userId, name, department)) {
        loadUsers(); // Refresh the users list
        return true;
    }
    return false;
}

bool QmlBridge::deleteUser(int userId)
{
    if (m_databaseManager->deleteUser(userId)) {
        loadUsers(); // Refresh the users list
        return true;
    }
    return false;
}

QVariantList QmlBridge::getHistoryLogs()
{
    return m_historyLogs;
}

QVariantList QmlBridge::getHistoryLogsByUser(int userId, int limit)
{
    return m_databaseManager->getHistoryLogsByUser(userId, limit);
}

bool QmlBridge::addHistoryLog(int userId, const QString &actionType, const QString &status)
{
    if (m_databaseManager->addHistoryLog(userId, actionType, status)) {
        loadHistoryLogs(); // Refresh the history list
        return true;
    }
    return false;
}

bool QmlBridge::saveSetting(const QString &key, const QString &value)
{
    return m_databaseManager->saveSetting(key, value);
}

QString QmlBridge::getSetting(const QString &key, const QString &defaultValue)
{
    return m_databaseManager->getSetting(key, defaultValue);
}

bool QmlBridge::startCamera()
{
    if (m_cameraManager->startCamera()) {
        m_cameraAvailable = true;
        emit cameraAvailableChanged();
        return true;
    } else {
        emit cameraError("Failed to start camera");
        return false;
    }
}

void QmlBridge::stopCamera()
{
    m_cameraManager->stopCamera();
    m_cameraAvailable = false;
    emit cameraAvailableChanged();
}

QByteArray QmlBridge::captureImage()
{
    return m_cameraManager->captureImage();
}

bool QmlBridge::getCameraAvailable()
{
    return m_cameraAvailable;
}

QVariantMap QmlBridge::recognizeFace(const QByteArray &imageData)
{
    QVariantMap result = m_faceRecognitionService->recognizeFace(imageData);
    
    if (result.contains("success") && result["success"].toBool()) {
        int userId = result["user_id"].toInt();
        QString userName = result["user_name"].toString();
        emit faceRecognized(userId, userName);
    } else {
        emit faceRecognitionFailed();
    }
    
    return result;
}

bool QmlBridge::registerFace(const QByteArray &imageData, int userId)
{
    return m_faceRecognitionService->registerFace(imageData, userId);
}

QByteArray QmlBridge::extractFaceEncoding(const QByteArray &imageData)
{
    return m_faceRecognitionService->extractFaceEncoding(imageData);
}

QVariantMap QmlBridge::getSystemMetrics()
{
    return m_systemMetrics;
}

void QmlBridge::startSystemMonitoring()
{
    m_systemMonitor->startMonitoring();
    updateSystemMetrics();
}

void QmlBridge::stopSystemMonitoring()
{
    m_systemMonitor->stopMonitoring();
}

bool QmlBridge::getWifiConnected()
{
    return m_wifiConnected;
}

void QmlBridge::setWifiConnected(bool connected)
{
    if (m_wifiConnected != connected) {
        m_wifiConnected = connected;
        emit wifiConnectedChanged();
    }
}

QVariantList QmlBridge::getAvailableNetworks()
{
    return m_networkManager->getAvailableNetworks();
}

bool QmlBridge::connectToNetwork(const QString &ssid, const QString &password)
{
    bool success = m_networkManager->connectToNetwork(ssid, password);
    if (success) {
        setWifiConnected(true);
    }
    return success;
}

bool QmlBridge::disconnectFromNetwork()
{
    bool success = m_networkManager->disconnectFromNetwork();
    if (success) {
        setWifiConnected(false);
    }
    return success;
}

QString QmlBridge::getCurrentDateTime()
{
    return QDateTime::currentDateTime().toString("yyyy-MM-dd hh:mm:ss");
}

void QmlBridge::refreshData()
{
    loadUsers();
    loadHistoryLogs();
    updateSystemMetrics();
}

void QmlBridge::loadUsers()
{
    m_users = m_databaseManager->getAllUsers();
    emit usersChanged();
}

void QmlBridge::loadHistoryLogs()
{
    m_historyLogs = m_databaseManager->getHistoryLogs();
    emit historyLogsChanged();
}

void QmlBridge::updateSystemMetrics()
{
    m_systemMetrics = m_systemMonitor->getSystemMetrics();
    emit systemMetricsChanged();
}
