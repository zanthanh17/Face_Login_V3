#ifndef FACERECOGNITIONSERVICE_H
#define FACERECOGNITIONSERVICE_H

#include <QObject>
#include <QVariantMap>
#include <QByteArray>
#include <QString>

class DatabaseManager;

class FaceRecognitionService : public QObject
{
    Q_OBJECT

public:
    explicit FaceRecognitionService(QObject *parent = nullptr);
    ~FaceRecognitionService();

    // Face recognition operations
    QVariantMap recognizeFace(const QByteArray &imageData);
    bool registerFace(const QByteArray &imageData, int userId);
    QByteArray extractFaceEncoding(const QByteArray &imageData);

    // Set database manager
    void setDatabaseManager(DatabaseManager *dbManager);

signals:
    void faceDetected();
    void faceRecognized(int userId, const QString &userName);
    void faceRecognitionFailed();
    void faceRegistrationSuccess(int userId);
    void faceRegistrationFailed(const QString &error);

private:
    DatabaseManager *m_databaseManager;
    
    // Face recognition helper methods
    bool detectFace(const QByteArray &imageData);
    QByteArray encodeFace(const QByteArray &imageData);
    double compareFaces(const QByteArray &encoding1, const QByteArray &encoding2);
};

#endif // FACERECOGNITIONSERVICE_H
