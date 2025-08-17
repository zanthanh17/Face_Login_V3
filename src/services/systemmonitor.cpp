#include "systemmonitor.h"
#include <QDebug>
#include <QDateTime>
#include <QRandomGenerator>

SystemMonitor::SystemMonitor(QObject *parent)
    : QObject(parent)
    , m_updateTimer(nullptr)
{
    m_updateTimer = new QTimer(this);
    connect(m_updateTimer, &QTimer::timeout, this, &SystemMonitor::updateMetrics);
}

SystemMonitor::~SystemMonitor()
{
    stopMonitoring();
}

void SystemMonitor::startMonitoring()
{
    if (m_updateTimer->isActive()) {
        return;
    }

    // Update metrics every 2 seconds
    m_updateTimer->start(2000);
    updateMetrics(); // Initial update
    qDebug() << "System monitoring started";
}

void SystemMonitor::stopMonitoring()
{
    if (m_updateTimer->isActive()) {
        m_updateTimer->stop();
        qDebug() << "System monitoring stopped";
    }
}

QVariantMap SystemMonitor::getSystemMetrics()
{
    return m_currentMetrics;
}

void SystemMonitor::updateMetrics()
{
    m_currentMetrics.clear();
    
    // Get current metrics
    m_currentMetrics["cpu"] = getCpuUsage();
    m_currentMetrics["temperature"] = getTemperature();
    m_currentMetrics["memory"] = getMemoryUsage();
    m_currentMetrics["storage"] = getStorageUsage();
    m_currentMetrics["network"] = getNetworkUsage();
    m_currentMetrics["timestamp"] = QDateTime::currentDateTime().toString("hh:mm:ss");

    emit metricsUpdated(m_currentMetrics);
}

double SystemMonitor::getCpuUsage()
{
    // TODO: Implement real CPU usage monitoring
    // For now, return simulated data
    static double cpuUsage = 25.0;
    cpuUsage += (QRandomGenerator::global()->bounded(-5, 5));
    cpuUsage = qBound(0.0, cpuUsage, 100.0);
    return cpuUsage;
}

double SystemMonitor::getTemperature()
{
    // TODO: Implement real temperature monitoring
    // For now, return simulated data
    static double temperature = 45.0;
    temperature += (QRandomGenerator::global()->bounded(-2, 2));
    temperature = qBound(30.0, temperature, 80.0);
    return temperature;
}

double SystemMonitor::getMemoryUsage()
{
    // TODO: Implement real memory usage monitoring
    // For now, return simulated data
    static double memoryUsage = 60.0;
    memoryUsage += (QRandomGenerator::global()->bounded(-3, 3));
    memoryUsage = qBound(20.0, memoryUsage, 95.0);
    return memoryUsage;
}

double SystemMonitor::getStorageUsage()
{
    // TODO: Implement real storage usage monitoring
    // For now, return simulated data
    static double storageUsage = 40.0;
    storageUsage += (QRandomGenerator::global()->bounded(-1, 1));
    storageUsage = qBound(10.0, storageUsage, 90.0);
    return storageUsage;
}

double SystemMonitor::getNetworkUsage()
{
    // TODO: Implement real network usage monitoring
    // For now, return simulated data
    static double networkUsage = 15.0;
    networkUsage += (QRandomGenerator::global()->bounded(-10, 10));
    networkUsage = qBound(0.0, networkUsage, 100.0);
    return networkUsage;
}
