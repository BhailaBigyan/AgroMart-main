/****************************************************************************
** Meta object code from reading C++ file 'InventoryManager.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.10.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../InventoryManager.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'InventoryManager.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.10.2. It"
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
struct qt_meta_tag_ZN16InventoryManagerE_t {};
} // unnamed namespace

template <> constexpr inline auto InventoryManager::qt_create_metaobjectdata<qt_meta_tag_ZN16InventoryManagerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "InventoryManager",
        "inventoryChanged",
        "",
        "historyChanged",
        "usersChanged",
        "customersChanged",
        "loginUser",
        "username",
        "password",
        "addUser",
        "role",
        "removeUser",
        "index",
        "resetUserPassword",
        "newPass",
        "addVegetable",
        "name",
        "price",
        "stock",
        "unit",
        "category",
        "removeVegetable",
        "updateStock",
        "newStock",
        "updateProduct",
        "decrementStock",
        "itemName",
        "quantity",
        "processSale",
        "items",
        "total",
        "clearHistory",
        "getTopSellingProduct",
        "addCustomer",
        "phone",
        "removeCustomer",
        "editCustomerName",
        "newName",
        "resetCustomerPassword",
        "vegetableList",
        "QVariantList",
        "salesHistory",
        "userList",
        "customerList",
        "totalRevenue"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'inventoryChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'historyChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'usersChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'customersChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'loginUser'
        QtMocHelpers::MethodData<QString(QString, QString)>(6, 2, QMC::AccessPublic, QMetaType::QString, {{
            { QMetaType::QString, 7 }, { QMetaType::QString, 8 },
        }}),
        // Method 'addUser'
        QtMocHelpers::MethodData<void(QString, QString, QString)>(9, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 7 }, { QMetaType::QString, 8 }, { QMetaType::QString, 10 },
        }}),
        // Method 'removeUser'
        QtMocHelpers::MethodData<void(int)>(11, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 },
        }}),
        // Method 'resetUserPassword'
        QtMocHelpers::MethodData<void(int, QString)>(13, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::QString, 14 },
        }}),
        // Method 'addVegetable'
        QtMocHelpers::MethodData<void(QString, double, int, QString, QString)>(15, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 16 }, { QMetaType::Double, 17 }, { QMetaType::Int, 18 }, { QMetaType::QString, 19 },
            { QMetaType::QString, 20 },
        }}),
        // Method 'addVegetable'
        QtMocHelpers::MethodData<void(QString, double, int, QString)>(15, 2, QMC::AccessPublic | QMC::MethodCloned, QMetaType::Void, {{
            { QMetaType::QString, 16 }, { QMetaType::Double, 17 }, { QMetaType::Int, 18 }, { QMetaType::QString, 19 },
        }}),
        // Method 'addVegetable'
        QtMocHelpers::MethodData<void(QString, double, int)>(15, 2, QMC::AccessPublic | QMC::MethodCloned, QMetaType::Void, {{
            { QMetaType::QString, 16 }, { QMetaType::Double, 17 }, { QMetaType::Int, 18 },
        }}),
        // Method 'removeVegetable'
        QtMocHelpers::MethodData<void(int)>(21, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 },
        }}),
        // Method 'updateStock'
        QtMocHelpers::MethodData<void(int, int)>(22, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::Int, 23 },
        }}),
        // Method 'updateProduct'
        QtMocHelpers::MethodData<void(int, QString, double, int, QString, QString)>(24, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::QString, 16 }, { QMetaType::Double, 17 }, { QMetaType::Int, 18 },
            { QMetaType::QString, 19 }, { QMetaType::QString, 20 },
        }}),
        // Method 'decrementStock'
        QtMocHelpers::MethodData<void(QString, int)>(25, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 26 }, { QMetaType::Int, 27 },
        }}),
        // Method 'processSale'
        QtMocHelpers::MethodData<void(QString, double)>(28, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 29 }, { QMetaType::Double, 30 },
        }}),
        // Method 'clearHistory'
        QtMocHelpers::MethodData<void()>(31, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'getTopSellingProduct'
        QtMocHelpers::MethodData<QString()>(32, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'addCustomer'
        QtMocHelpers::MethodData<void(QString, QString)>(33, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 16 }, { QMetaType::QString, 34 },
        }}),
        // Method 'removeCustomer'
        QtMocHelpers::MethodData<void(int)>(35, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 },
        }}),
        // Method 'editCustomerName'
        QtMocHelpers::MethodData<void(int, QString)>(36, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::QString, 37 },
        }}),
        // Method 'resetCustomerPassword'
        QtMocHelpers::MethodData<void(int, QString)>(38, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::QString, 14 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'vegetableList'
        QtMocHelpers::PropertyData<QVariantList>(39, 0x80000000 | 40, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 0),
        // property 'salesHistory'
        QtMocHelpers::PropertyData<QVariantList>(41, 0x80000000 | 40, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 1),
        // property 'userList'
        QtMocHelpers::PropertyData<QVariantList>(42, 0x80000000 | 40, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 2),
        // property 'customerList'
        QtMocHelpers::PropertyData<QVariantList>(43, 0x80000000 | 40, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 3),
        // property 'totalRevenue'
        QtMocHelpers::PropertyData<double>(44, QMetaType::Double, QMC::DefaultPropertyFlags, 1),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<InventoryManager, qt_meta_tag_ZN16InventoryManagerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject InventoryManager::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16InventoryManagerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16InventoryManagerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN16InventoryManagerE_t>.metaTypes,
    nullptr
} };

void InventoryManager::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<InventoryManager *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->inventoryChanged(); break;
        case 1: _t->historyChanged(); break;
        case 2: _t->usersChanged(); break;
        case 3: _t->customersChanged(); break;
        case 4: { QString _r = _t->loginUser((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 5: _t->addUser((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[3]))); break;
        case 6: _t->removeUser((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 7: _t->resetUserPassword((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 8: _t->addVegetable((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[3])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[4])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[5]))); break;
        case 9: _t->addVegetable((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[3])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[4]))); break;
        case 10: _t->addVegetable((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[3]))); break;
        case 11: _t->removeVegetable((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 12: _t->updateStock((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2]))); break;
        case 13: _t->updateProduct((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[3])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[4])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[5])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[6]))); break;
        case 14: _t->decrementStock((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<int>>(_a[2]))); break;
        case 15: _t->processSale((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<double>>(_a[2]))); break;
        case 16: _t->clearHistory(); break;
        case 17: { QString _r = _t->getTopSellingProduct();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 18: _t->addCustomer((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 19: _t->removeCustomer((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 20: _t->editCustomerName((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 21: _t->resetCustomerPassword((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (InventoryManager::*)()>(_a, &InventoryManager::inventoryChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (InventoryManager::*)()>(_a, &InventoryManager::historyChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (InventoryManager::*)()>(_a, &InventoryManager::usersChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (InventoryManager::*)()>(_a, &InventoryManager::customersChanged, 3))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QVariantList*>(_v) = _t->vegetableList(); break;
        case 1: *reinterpret_cast<QVariantList*>(_v) = _t->salesHistory(); break;
        case 2: *reinterpret_cast<QVariantList*>(_v) = _t->userList(); break;
        case 3: *reinterpret_cast<QVariantList*>(_v) = _t->customerList(); break;
        case 4: *reinterpret_cast<double*>(_v) = _t->totalRevenue(); break;
        default: break;
        }
    }
}

const QMetaObject *InventoryManager::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *InventoryManager::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN16InventoryManagerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int InventoryManager::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 22)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 22;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 22)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 22;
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
void InventoryManager::inventoryChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void InventoryManager::historyChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void InventoryManager::usersChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void InventoryManager::customersChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}
QT_WARNING_POP
