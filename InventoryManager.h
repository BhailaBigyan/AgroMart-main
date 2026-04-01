#ifndef INVENTORYMANAGER_H
#define INVENTORYMANAGER_H

#include <QObject>
#include <QVariantList>

class InventoryManager : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList vegetableList READ vegetableList NOTIFY inventoryChanged)
    Q_PROPERTY(QVariantList salesHistory  READ salesHistory  NOTIFY historyChanged)
    Q_PROPERTY(QVariantList userList      READ userList      NOTIFY usersChanged)
    Q_PROPERTY(QVariantList customerList  READ customerList  NOTIFY customersChanged)
    Q_PROPERTY(double totalRevenue        READ totalRevenue  NOTIFY historyChanged)

public:
    explicit InventoryManager(QObject *parent = nullptr);

    QVariantList vegetableList() const { return m_inventory; }
    QVariantList salesHistory()  const { return m_salesHistory; }
    QVariantList userList()      const { return m_users; }
    QVariantList customerList()  const { return m_customers; }
    double totalRevenue() const;

    // --- Auth ---
    Q_INVOKABLE QString loginUser(QString username, QString password);  // returns role or ""
    Q_INVOKABLE void addUser(QString username, QString password, QString role);
    Q_INVOKABLE void removeUser(int index);
    Q_INVOKABLE void resetUserPassword(int index, QString newPass);

    // --- Inventory ---
    Q_INVOKABLE void addVegetable(QString name, double price, int stock,
                                  QString unit = "pcs", QString category = "General");
    Q_INVOKABLE void removeVegetable(int index);
    Q_INVOKABLE void updateStock(int index, int newStock);
    Q_INVOKABLE void updateProduct(int index, QString name, double price,
                                   int stock, QString unit, QString category);
    Q_INVOKABLE void decrementStock(QString itemName, int quantity);

    // --- Sales ---
    Q_INVOKABLE void processSale(QString items, double total);
    Q_INVOKABLE void clearHistory();
    Q_INVOKABLE QString getTopSellingProduct();

    // --- Customers ---
    Q_INVOKABLE void addCustomer(QString name, QString phone);
    Q_INVOKABLE void removeCustomer(int index);
    Q_INVOKABLE void editCustomerName(int index, QString newName);
    Q_INVOKABLE void resetCustomerPassword(int index, QString newPass);

signals:
    void inventoryChanged();
    void historyChanged();
    void usersChanged();
    void customersChanged();

private:
    QVariantList m_inventory;
    QVariantList m_salesHistory;
    QVariantList m_users;
    QVariantList m_customers;

    void saveToFile();    void loadFromFile();
    void saveHistory();   void loadHistory();
    void saveUsers();     void loadUsers();
    void saveCustomers(); void loadCustomers();
    void seedDefaultUsers();
};

#endif
