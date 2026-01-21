/*
* Copyright © 2026  Kynetics, Inc.
*
* SPDX-License-Identifier: GPL-2.0-or-later
*/
#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.rootContext()->setContextProperty("buildTimeRotation", APP_ROTATION);
    engine.loadFromModule("qmltermapp", "Main");

    return app.exec();
}
