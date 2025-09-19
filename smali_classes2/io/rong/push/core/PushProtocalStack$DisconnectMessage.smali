.class public Lio/rong/push/core/PushProtocalStack$DisconnectMessage;
.super Lio/rong/push/core/PushProtocalStack$Message;
.source "PushProtocalStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DisconnectMessage"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;
    }
.end annotation


# static fields
.field public static final MESSAGE_LENGTH:I = 0x2


# instance fields
.field private status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 414
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->DISCONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    return-void
.end method

.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;)V
    .locals 1

    .line 406
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->DISCONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    if-eqz p1, :cond_0

    .line 410
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    return-void

    .line 408
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The status of ConnAskMessage can\'t be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    invoke-direct {p0, p1}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    return-void
.end method


# virtual methods
.method public getStatus()Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;
    .locals 1

    .line 463
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    return-object v0
.end method

.method protected messageLength()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected readMessage(Ljava/io/InputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    .line 426
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    .line 438
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsupported DisconnectMessage status: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PushProtocol"

    invoke-static {p2, p1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 435
    :cond_0
    sget-object p1, Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;->CLOSURE:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    goto :goto_0

    .line 432
    :cond_1
    sget-object p1, Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;->OTHER_DEVICE_LOGIN:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    goto :goto_0

    .line 429
    :cond_2
    sget-object p1, Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;->RECONNECT:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    :goto_0
    return-void
.end method

.method public setDup(Z)V
    .locals 1

    .line 468
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "DISCONNECT message does not support the DUP flag"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setQos(Lio/rong/push/core/PushProtocalStack$QoS;)V
    .locals 1

    .line 473
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "DISCONNECT message does not support the QoS flag"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRetained(Z)V
    .locals 1

    .line 478
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "DISCONNECT message does not support the RETAIN flag"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected writeMessage(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 445
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 446
    sget-object v1, Lio/rong/push/core/PushProtocalStack$1;->$SwitchMap$io$rong$push$core$PushProtocalStack$DisconnectMessage$DisconnectionStatus:[I

    iget-object v2, p0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;->status:Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;

    invoke-virtual {v2}, Lio/rong/push/core/PushProtocalStack$DisconnectMessage$DisconnectionStatus;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v0, 0x2

    if-eq v1, v0, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    const-string p1, "PushProtocol"

    const-string v0, "Unsupported DisconnectMessage code."

    .line 457
    invoke-static {p1, v0}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 454
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    .line 451
    :cond_1
    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    .line 448
    :cond_2
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    :goto_0
    return-void
.end method
