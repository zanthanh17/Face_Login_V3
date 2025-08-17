#ifndef NETWORKMANAGER_H
#define NETWORKMANAGER_H

#include <QObject>
#include <QVariantList>
#include <QString>

class NetworkManager : public QObject
{
    Q_OBJECT

public:
    explicit NetworkManager(QObject *parent = nullptr);
    ~NetworkManager();

    // Network operations
    QVariantList getAvailableNetworks();
    bool connectToNetwork(const QString &ssid, const QString &password);
    bool disconnectFromNetwork();
    bool isConnected() const;
    QString getCurrentNetwork() const;

signals:
    void networkConnected(const QString &ssid);
    void networkDisconnected();
    void connectionFailed(const QString &error);

private:
    bool m_isConnected;
    QString m_currentNetwork;
};

#endif // NETWORKMANAGER_H
