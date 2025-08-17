#ifndef CAMERAMANAGER_H
#define CAMERAMANAGER_H

#include <QObject>
#include <QByteArray>
#include <QString>

class CameraManager : public QObject
{
    Q_OBJECT

public:
    explicit CameraManager(QObject *parent = nullptr);
    ~CameraManager();

    // Camera operations
    bool startCamera();
    void stopCamera();
    QByteArray captureImage();
    bool isCameraAvailable() const;

signals:
    void cameraStarted();
    void cameraStopped();
    void cameraError(const QString &error);

private:
    bool m_cameraAvailable;
    bool m_cameraRunning;
};

#endif // CAMERAMANAGER_H
