/****************************************************************************
** Meta object code from reading C++ file 'qmlbridge.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.9.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../src/bridge/qmlbridge.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'qmlbridge.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.9.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN9QmlBridgeE_t {};
} // unnamed namespace

template <> constexpr inline auto QmlBridge::qt_create_metaobjectdata<qt_meta_tag_ZN9QmlBridgeE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "QmlBridge",
        "usersChanged",
        "",
        "historyLogsChanged",
        "wifiConnectedChanged",
        "systemMetricsChanged",
        "cameraAvailableChanged",
        "faceRecognized",
        "userId",
        "userName",
        "faceRecognitionFailed",
        "cameraError",
        "error",
        "databaseError",
        "initializeDatabase",
        "getUsers",
        "QVariantList",
        "getUserById",
        "QVariantMap",
        "getUserByName",
        "name",
        "addUser",
        "department",
        "faceEncoding",
        "updateUser",
        "deleteUser",
        "getHistoryLogs",
        "getHistoryLogsByUser",
        "limit",
        "addHistoryLog",
        "actionType",
        "status",
        "saveSetting",
        "key",
        "value",
        "getSetting",
        "defaultValue",
        "startCamera",
        "stopCamera",
        "captureImage",
        "getCameraAvailable",
        "recognizeFace",
        "imageData",
        "registerFace",
        "extractFaceEncoding",
        "getSystemMetrics",
        "startSystemMonitoring",
        "stopSystemMonitoring",
        "getWifiConnected",
        "setWifiConnected",
        "connected",
        "getAvailableNetworks",
        "connectToNetwork",
        "ssid",
        "password",
        "disconnectFromNetwork",
        "getCurrentDateTime",
        "refreshData",
        "users",
        "historyLogs",
        "wifiConnected",
        "systemMetrics",
        "cameraAvailable"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'usersChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'historyLogsChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'wifiConnectedChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'systemMetricsChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'cameraAvailableChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'faceRecognized'
        QtMocHelpers::SignalData<void(int, const QString &)>(7, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 8 }, { QMetaType::QString, 9 },
        }}),
        // Signal 'faceRecognitionFailed'
        QtMocHelpers::SignalData<void()>(10, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'cameraError'
        QtMocHelpers::SignalData<void(const QString &)>(11, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 12 },
        }}),
        // Signal 'databaseError'
        QtMocHelpers::SignalData<void(const QString &)>(13, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 12 },
        }}),
        // Method 'initializeDatabase'
        QtMocHelpers::MethodData<bool()>(14, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'getUsers'
        QtMocHelpers::MethodData<QVariantList()>(15, 2, QMC::AccessPublic, 0x80000000 | 16),
        // Method 'getUserById'
        QtMocHelpers::MethodData<QVariantMap(int)>(17, 2, QMC::AccessPublic, 0x80000000 | 18, {{
            { QMetaType::Int, 8 },
        }}),
        // Method 'getUserByName'
        QtMocHelpers::MethodData<QVariantMap(const QString &)>(19, 2, QMC::AccessPublic, 0x80000000 | 18, {{
            { QMetaType::QString, 20 },
        }}),
        // Method 'addUser'
        QtMocHelpers::MethodData<bool(const QString &, const QString &, const QByteArray &)>(21, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 20 }, { QMetaType::QString, 22 }, { QMetaType::QByteArray, 23 },
        }}),
        // Method 'updateUser'
        QtMocHelpers::MethodData<bool(int, const QString &, const QString &)>(24, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 8 }, { QMetaType::QString, 20 }, { QMetaType::QString, 22 },
        }}),
        // Method 'deleteUser'
        QtMocHelpers::MethodData<bool(int)>(25, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 8 },
        }}),
        // Method 'getHistoryLogs'
        QtMocHelpers::MethodData<QVariantList()>(26, 2, QMC::AccessPublic, 0x80000000 | 16),
        // Method 'getHistoryLogsByUser'
        QtMocHelpers::MethodData<QVariantList(int, int)>(27, 2, QMC::AccessPublic, 0x80000000 | 16, {{
            { QMetaType::Int, 8 }, { QMetaType::Int, 28 },
        }}),
        // Method 'getHistoryLogsByUser'
        QtMocHelpers::MethodData<QVariantList(int)>(27, 2, QMC::AccessPublic | QMC::MethodCloned, 0x80000000 | 16, {{
            { QMetaType::Int, 8 },
        }}),
        // Method 'addHistoryLog'
        QtMocHelpers::MethodData<bool(int, const QString &, const QString &)>(29, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::Int, 8 }, { QMetaType::QString, 30 }, { QMetaType::QString, 31 },
        }}),
        // Method 'saveSetting'
        QtMocHelpers::MethodData<bool(const QString &, const QString &)>(32, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 33 }, { QMetaType::QString, 34 },
        }}),
        // Method 'getSetting'
        QtMocHelpers::MethodData<QString(const QString &, const QString &)>(35, 2, QMC::AccessPublic, QMetaType::QString, {{
            { QMetaType::QString, 33 }, { QMetaType::QString, 36 },
        }}),
        // Method 'getSetting'
        QtMocHelpers::MethodData<QString(const QString &)>(35, 2, QMC::AccessPublic | QMC::MethodCloned, QMetaType::QString, {{
            { QMetaType::QString, 33 },
        }}),
        // Method 'startCamera'
        QtMocHelpers::MethodData<bool()>(37, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'stopCamera'
        QtMocHelpers::MethodData<void()>(38, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'captureImage'
        QtMocHelpers::MethodData<QByteArray()>(39, 2, QMC::AccessPublic, QMetaType::QByteArray),
        // Method 'getCameraAvailable'
        QtMocHelpers::MethodData<bool()>(40, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'recognizeFace'
        QtMocHelpers::MethodData<QVariantMap(const QByteArray &)>(41, 2, QMC::AccessPublic, 0x80000000 | 18, {{
            { QMetaType::QByteArray, 42 },
        }}),
        // Method 'registerFace'
        QtMocHelpers::MethodData<bool(const QByteArray &, int)>(43, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QByteArray, 42 }, { QMetaType::Int, 8 },
        }}),
        // Method 'extractFaceEncoding'
        QtMocHelpers::MethodData<QByteArray(const QByteArray &)>(44, 2, QMC::AccessPublic, QMetaType::QByteArray, {{
            { QMetaType::QByteArray, 42 },
        }}),
        // Method 'getSystemMetrics'
        QtMocHelpers::MethodData<QVariantMap()>(45, 2, QMC::AccessPublic, 0x80000000 | 18),
        // Method 'startSystemMonitoring'
        QtMocHelpers::MethodData<void()>(46, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'stopSystemMonitoring'
        QtMocHelpers::MethodData<void()>(47, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'getWifiConnected'
        QtMocHelpers::MethodData<bool()>(48, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'setWifiConnected'
        QtMocHelpers::MethodData<void(bool)>(49, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Bool, 50 },
        }}),
        // Method 'getAvailableNetworks'
        QtMocHelpers::MethodData<QVariantList()>(51, 2, QMC::AccessPublic, 0x80000000 | 16),
        // Method 'connectToNetwork'
        QtMocHelpers::MethodData<bool(const QString &, const QString &)>(52, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 53 }, { QMetaType::QString, 54 },
        }}),
        // Method 'disconnectFromNetwork'
        QtMocHelpers::MethodData<bool()>(55, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'getCurrentDateTime'
        QtMocHelpers::MethodData<QString()>(56, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'refreshData'
        QtMocHelpers::MethodData<void()>(57, 2, QMC::AccessPublic, QMetaType::Void),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'users'
        QtMocHelpers::PropertyData<QVariantList>(58, 0x80000000 | 16, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 0),
        // property 'historyLogs'
        QtMocHelpers::PropertyData<QVariantList>(59, 0x80000000 | 16, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 1),
        // property 'wifiConnected'
        QtMocHelpers::PropertyData<bool>(60, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 2),
        // property 'systemMetrics'
        QtMocHelpers::PropertyData<QVariantMap>(61, 0x80000000 | 18, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 3),
        // property 'cameraAvailable'
        QtMocHelpers::PropertyData<bool>(62, QMetaType::Bool, QMC::DefaultPropertyFlags, 4),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<QmlBridge, qt_meta_tag_ZN9QmlBridgeE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject QmlBridge::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9QmlBridgeE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9QmlBridgeE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN9QmlBridgeE_t>.metaTypes,
    nullptr
} };

void QmlBridge::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<QmlBridge *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->usersChanged(); break;
        case 1: _t->historyLogsChanged(); break;
        case 2: _t->wifiConnectedChanged(); break;
        case 3: _t->systemMetricsChanged(); break;
        case 4: _t->cameraAvailableChanged(); break;
        case 5: _t->faceRecognized((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 6: _t->faceRecognitionFailed(); break;
        case 7: _t->cameraError((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 8: _t->databaseError((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 9: { bool _r = _t->initializeDatabase();
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 10: { QVariantList _r = _t->getUsers();
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 11: { QVariantMap _r = _t->getUserById((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 12: { QVariantMap _r = _t->getUserByName((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 13: { bool _r = _t->addUser((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QByteArray>>(_a[3])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 14: { bool _r = _t->updateUser((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[3])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 15: { bool _r = _t->deleteUser((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 16: { QVariantList _r = _t->getHistoryLogs();
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 17: { QVariantList _r = _t->getHistoryLogsByUser((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2])));
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 18: { QVariantList _r = _t->getHistoryLogsByUser((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 19: { bool _r = _t->addHistoryLog((*reinterpret_cast< std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[3])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 20: { bool _r = _t->saveSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 21: { QString _r = _t->getSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< QString*>(_a[0]) = std::move(_r); }  break;
        case 22: { QString _r = _t->getSetting((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QString*>(_a[0]) = std::move(_r); }  break;
        case 23: { bool _r = _t->startCamera();
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 24: _t->stopCamera(); break;
        case 25: { QByteArray _r = _t->captureImage();
            if (_a[0]) *reinterpret_cast< QByteArray*>(_a[0]) = std::move(_r); }  break;
        case 26: { bool _r = _t->getCameraAvailable();
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 27: { QVariantMap _r = _t->recognizeFace((*reinterpret_cast< std::add_pointer_t<QByteArray>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 28: { bool _r = _t->registerFace((*reinterpret_cast< std::add_pointer_t<QByteArray>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[2])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 29: { QByteArray _r = _t->extractFaceEncoding((*reinterpret_cast< std::add_pointer_t<QByteArray>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QByteArray*>(_a[0]) = std::move(_r); }  break;
        case 30: { QVariantMap _r = _t->getSystemMetrics();
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 31: _t->startSystemMonitoring(); break;
        case 32: _t->stopSystemMonitoring(); break;
        case 33: { bool _r = _t->getWifiConnected();
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 34: _t->setWifiConnected((*reinterpret_cast< std::add_pointer_t<bool>>(_a[1]))); break;
        case 35: { QVariantList _r = _t->getAvailableNetworks();
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 36: { bool _r = _t->connectToNetwork((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 37: { bool _r = _t->disconnectFromNetwork();
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 38: { QString _r = _t->getCurrentDateTime();
            if (_a[0]) *reinterpret_cast< QString*>(_a[0]) = std::move(_r); }  break;
        case 39: _t->refreshData(); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::usersChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::historyLogsChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::wifiConnectedChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::systemMetricsChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::cameraAvailableChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)(int , const QString & )>(_a, &QmlBridge::faceRecognized, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)()>(_a, &QmlBridge::faceRecognitionFailed, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)(const QString & )>(_a, &QmlBridge::cameraError, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (QmlBridge::*)(const QString & )>(_a, &QmlBridge::databaseError, 8))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QVariantList*>(_v) = _t->getUsers(); break;
        case 1: *reinterpret_cast<QVariantList*>(_v) = _t->getHistoryLogs(); break;
        case 2: *reinterpret_cast<bool*>(_v) = _t->getWifiConnected(); break;
        case 3: *reinterpret_cast<QVariantMap*>(_v) = _t->getSystemMetrics(); break;
        case 4: *reinterpret_cast<bool*>(_v) = _t->getCameraAvailable(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 2: _t->setWifiConnected(*reinterpret_cast<bool*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *QmlBridge::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *QmlBridge::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN9QmlBridgeE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int QmlBridge::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 40)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 40;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 40)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 40;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 5;
    }
    return _id;
}

// SIGNAL 0
void QmlBridge::usersChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void QmlBridge::historyLogsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void QmlBridge::wifiConnectedChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void QmlBridge::systemMetricsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void QmlBridge::cameraAvailableChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void QmlBridge::faceRecognized(int _t1, const QString & _t2)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 5, nullptr, _t1, _t2);
}

// SIGNAL 6
void QmlBridge::faceRecognitionFailed()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void QmlBridge::cameraError(const QString & _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 7, nullptr, _t1);
}

// SIGNAL 8
void QmlBridge::databaseError(const QString & _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 8, nullptr, _t1);
}
QT_WARNING_POP
