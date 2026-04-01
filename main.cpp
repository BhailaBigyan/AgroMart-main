#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "InventoryManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // 1. Create the instance of your backend
    InventoryManager inventory;

    QQmlApplicationEngine engine;

    // 2. This line is CRITICAL: It allows QML to use the "inventoryManager"
    // to access vegetableList, salesHistory, and processSale().
    engine.rootContext()->setContextProperty("inventoryManager", &inventory);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("rough_ui", "Main");

    return app.exec();
}
