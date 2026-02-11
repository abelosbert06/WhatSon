#ifndef IMESSAGESERVICE_H
#define IMESSAGESERVICE_H

#include <QString>
#include <QObject>

/**
 * @brief The IMessageService class defines the "Contract" for our messenger.
 * Person A will write the code to send messages, and Person B will use this
 * to display them in the UI.
 */
class IMessageService : public QObject {
    Q_OBJECT
public:
    virtual ~IMessageService() = default;

    // A function to send a message
    virtual void sendMessage(const QString &text) = 0;

signals:
    // A signal that fires whenever a new message arrives
    void messageReceived(const QString &sender, const QString &text);
};

#endif // IMESSAGESERVICE_H
