#include "InventoryManager.h"
#include <QFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QDateTime>
#include <QStandardPaths>
#include <utility>

InventoryManager::InventoryManager(QObject *parent) : QObject(parent) {
    loadFromFile();
    loadHistory();
    loadUsers();
    loadCustomers();
    seedDefaultUsers();
}

// ─── Auth ────────────────────────────────────────────────────────────────────

void InventoryManager::seedDefaultUsers() {
    // Only seed if no users exist yet
    if (!m_users.isEmpty()) return;
    QVariantMap admin;
    admin["username"] = "admin";
    admin["password"] = "1234";
    admin["role"]     = "Admin";
    m_users.append(admin);

    QVariantMap staff;
    staff["username"] = "cashier";
    staff["password"] = "1234";
    staff["role"]     = "Staff";
    m_users.append(staff);

    saveUsers();
    emit usersChanged();
}

QString InventoryManager::loginUser(QString username, QString password) {
    for (const QVariant &v : std::as_const(m_users)) {
        QVariantMap u = v.toMap();
        if (u["username"].toString() == username &&
            u["password"].toString() == password) {
            return u["role"].toString();   // "Admin" or "Staff"
        }
    }
    return "";  // empty = login failed
}

void InventoryManager::addUser(QString username, QString password, QString role) {
    if (username.isEmpty()) return;
    // Prevent duplicate usernames
    for (const QVariant &v : std::as_const(m_users)) {
        if (v.toMap()["username"].toString() == username) return;
    }
    QVariantMap u;
    u["username"] = username;
    u["password"] = password.isEmpty() ? "1234" : password;
    u["role"]     = role;
    m_users.append(u);
    saveUsers();
    emit usersChanged();
}

void InventoryManager::removeUser(int index) {
    if (index >= 0 && index < m_users.size()) {
        m_users.removeAt(index);
        saveUsers();
        emit usersChanged();
    }
}

void InventoryManager::resetUserPassword(int index, QString newPass) {
    if (index >= 0 && index < m_users.size()) {
        QVariantMap u = m_users[index].toMap();
        u["password"] = newPass.isEmpty() ? "1234" : newPass;
        m_users[index] = u;
        saveUsers();
        emit usersChanged();
    }
}

// ─── Revenue ─────────────────────────────────────────────────────────────────

double InventoryManager::totalRevenue() const {
    double total = 0;
    for (const QVariant &v : m_salesHistory)
        total += v.toMap()["total"].toDouble();
    return total;
}

// ─── Customer Management ──────────────────────────────────────────────────────

void InventoryManager::addCustomer(QString name, QString phone) {
    if (name.isEmpty() || phone.isEmpty()) return;
    QVariantMap c;
    c["name"]     = name;
    c["phone"]    = phone;
    c["password"] = "1234";
    m_customers.append(c);
    saveCustomers();
    emit customersChanged();
}

void InventoryManager::removeCustomer(int index) {
    if (index >= 0 && index < m_customers.size()) {
        m_customers.removeAt(index);
        saveCustomers();
        emit customersChanged();
    }
}

void InventoryManager::editCustomerName(int index, QString newName) {
    if (index >= 0 && index < m_customers.size() && !newName.isEmpty()) {
        QVariantMap c = m_customers[index].toMap();
        c["name"] = newName;
        m_customers[index] = c;
        saveCustomers();
        emit customersChanged();
    }
}

void InventoryManager::resetCustomerPassword(int index, QString newPass) {
    if (index >= 0 && index < m_customers.size()) {
        QVariantMap c = m_customers[index].toMap();
        c["password"] = newPass.isEmpty() ? "1234" : newPass;
        m_customers[index] = c;
        saveCustomers();
        emit customersChanged();
    }
}

// ─── Inventory Management ────────────────────────────────────────────────────

void InventoryManager::addVegetable(QString name, double price, int stock,
                                    QString unit, QString category) {
    if (name.isEmpty()) return;
    QVariantMap v;
    v["name"]     = name;
    v["price"]    = price;
    v["stock"]    = stock;
    v["unit"]     = unit.isEmpty()     ? "pcs"     : unit;
    v["category"] = category.isEmpty() ? "General" : category;
    m_inventory.append(v);
    saveToFile();
    emit inventoryChanged();
}

void InventoryManager::removeVegetable(int index) {
    if (index >= 0 && index < m_inventory.size()) {
        m_inventory.removeAt(index);
        saveToFile();
        emit inventoryChanged();
    }
}

void InventoryManager::updateStock(int index, int newStock) {
    if (index >= 0 && index < m_inventory.size()) {
        QVariantMap v = m_inventory[index].toMap();
        v["stock"] = qMax(0, newStock);
        m_inventory[index] = v;
        saveToFile();
        emit inventoryChanged();
    }
}

void InventoryManager::updateProduct(int index, QString name, double price,
                                     int stock, QString unit, QString category) {
    if (index >= 0 && index < m_inventory.size() && !name.isEmpty()) {
        QVariantMap v = m_inventory[index].toMap();
        v["name"]     = name;
        v["price"]    = price;
        v["stock"]    = qMax(0, stock);
        v["unit"]     = unit.isEmpty()     ? "pcs"     : unit;
        v["category"] = category.isEmpty() ? "General" : category;
        m_inventory[index] = v;
        saveToFile();
        emit inventoryChanged();
    }
}

void InventoryManager::decrementStock(QString itemName, int quantity) {
    for (int i = 0; i < m_inventory.size(); ++i) {
        QVariantMap item = m_inventory[i].toMap();
        if (item["name"].toString() == itemName) {
            updateStock(i, item["stock"].toInt() - quantity);
            break;
        }
    }
}

// ─── Sales & History ─────────────────────────────────────────────────────────

void InventoryManager::processSale(QString items, double total) {
    QVariantMap entry;
    entry["date"]  = QDateTime::currentDateTime().toString("yyyy-MM-dd HH:mm");
    entry["items"] = items;
    entry["total"] = total;
    m_salesHistory.prepend(entry);
    saveHistory();
    emit historyChanged();
}

void InventoryManager::clearHistory() {
    m_salesHistory.clear();
    saveHistory();
    emit historyChanged();
}

QString InventoryManager::getTopSellingProduct() {
    if (m_salesHistory.isEmpty()) return "None";
    QString items = m_salesHistory.first().toMap()["items"].toString();
    return items.split(" ").size() > 1 ? items.split(" ")[1] : "None";
}

// ─── Storage ─────────────────────────────────────────────────────────────────

void InventoryManager::saveToFile() {
    QJsonArray a;
    for (const QVariant &v : std::as_const(m_inventory)) a.append(QJsonObject::fromVariantMap(v.toMap()));
    QFile f("inventory.json");
    if (f.open(QIODevice::WriteOnly)) f.write(QJsonDocument(a).toJson());
}

void InventoryManager::loadFromFile() {
    QFile f("inventory.json");
    if (f.open(QIODevice::ReadOnly))
        m_inventory = QJsonDocument::fromJson(f.readAll()).array().toVariantList();
}

void InventoryManager::saveHistory() {
    QJsonArray a;
    for (const QVariant &v : std::as_const(m_salesHistory)) a.append(QJsonObject::fromVariantMap(v.toMap()));
    QFile f("history.json");
    if (f.open(QIODevice::WriteOnly)) f.write(QJsonDocument(a).toJson());
}

void InventoryManager::loadHistory() {
    QFile f("history.json");
    if (f.open(QIODevice::ReadOnly))
        m_salesHistory = QJsonDocument::fromJson(f.readAll()).array().toVariantList();
}

void InventoryManager::saveUsers() {
    QJsonArray a;
    for (const QVariant &v : std::as_const(m_users)) a.append(QJsonObject::fromVariantMap(v.toMap()));
    QFile f("users.json");
    if (f.open(QIODevice::WriteOnly)) f.write(QJsonDocument(a).toJson());
}

void InventoryManager::loadUsers() {
    QFile f("users.json");
    if (f.open(QIODevice::ReadOnly))
        m_users = QJsonDocument::fromJson(f.readAll()).array().toVariantList();
}

void InventoryManager::saveCustomers() {
    QJsonArray a;
    for (const QVariant &v : std::as_const(m_customers)) a.append(QJsonObject::fromVariantMap(v.toMap()));
    QFile f("customers.json");
    if (f.open(QIODevice::WriteOnly)) f.write(QJsonDocument(a).toJson());
}

void InventoryManager::loadCustomers() {
    QFile f("customers.json");
    if (f.open(QIODevice::ReadOnly))
        m_customers = QJsonDocument::fromJson(f.readAll()).array().toVariantList();
}
